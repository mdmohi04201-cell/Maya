import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeDashboard extends StatefulWidget {
  final String userRole;
  const HomeDashboard({super.key, this.userRole = 'mom'});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HealthAndAIDoctorTab(),
      const LockedPeriodTab(),
      const CommunityAndMessageTab(),
      EmergencyMapAndPharmacyTab(userRole: widget.userRole),
      ProfileAndPartnerTab(userRole: widget.userRole),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        indicatorColor: const Color(0xFF008080).withOpacity(0.18),
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.medical_services_outlined), label: 'AI ডক্টর'),
          NavigationDestination(icon: Icon(Icons.lock_clock_outlined), label: 'মাসিক (লক)'),
          NavigationDestination(icon: Icon(Icons.forum_outlined), label: 'কমিউনিটি'),
          NavigationDestination(icon: Icon(Icons.local_pharmacy_outlined), label: 'ফার্মেসি ও ম্যাপ'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'অ্যাকাউন্ট'),
        ],
      ),
    );
  }
}
class HealthAndAIDoctorTab extends StatefulWidget {
  const HealthAndAIDoctorTab({super.key});

  @override
  State<HealthAndAIDoctorTab> createState() => _HealthAndAIDoctorTabState();
}

class _HealthAndAIDoctorTabState extends State<HealthAndAIDoctorTab> {
  final TextEditingController _msgController = TextEditingController();
  bool _hasAttachedImage = false;
  final List<Map<String, String>> _messages = [
    {
      'sender': 'ai',
      'text': 'আসসালামু আলাইকুম! আমি মায়া AI ডক্টর। আপনার সমস্যা লিখুন অথবা প্রেসক্রিপশন/রিপোর্টের ছবি আপলোড করে পরামর্শ নিন।'
    }
  ];

  void _sendMessage() {
    if (_msgController.text.trim().isEmpty && !_hasAttachedImage) return;
    String userText = _msgController.text.trim();
    if (_hasAttachedImage) userText = '📷 [ছবি যুক্ত হয়েছে] $userText';
    setState(() {
      _messages.add({'sender': 'user', 'text': userText});
      _messages.add({
        'sender': 'ai',
        'text': 'আপনার তথ্য ও ছবি বিশ্লেষণ করা হয়েছে। প্রাথমিক বিশ্রামের পাশাপাশি নিকটস্থ বিশেষজ্ঞ ডাক্তারের পরামর্শ নিন।'
      });
      _msgController.clear();
      _hasAttachedImage = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(title: const Text('মায়া হেলথ ও AI ডক্টর'), backgroundColor: const Color(0xFF008080), foregroundColor: Colors.white),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (ctx, i) {
                final isUser = _messages[i]['sender'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? const Color(0xFF008080) : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(_messages[i]['text']!, style: TextStyle(color: isUser ? Colors.white : Colors.black87)),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.add_a_photo_rounded, color: _hasAttachedImage ? Colors.green : const Color(0xFFFF758F)),
                  onPressed: () => setState(() => _hasAttachedImage = !_hasAttachedImage),
                ),
                Expanded(child: TextField(controller: _msgController, decoration: const InputDecoration(hintText: 'AI ডক্টরকে প্রশ্ন লিখুন...', border: InputBorder.none))),
                IconButton(icon: const Icon(Icons.send_rounded, color: Color(0xFF008080)), onPressed: _sendMessage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class LockedPeriodTab extends StatefulWidget {
  const LockedPeriodTab({super.key});

  @override
  State<LockedPeriodTab> createState() => _LockedPeriodTabState();
}

class _LockedPeriodTabState extends State<LockedPeriodTab> {
  bool _isUnlocked = false;
  final TextEditingController _pinCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    if (!_isUnlocked) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(title: const Text('গোপন পিরিয়ড লক'), backgroundColor: const Color(0xFF008080), foregroundColor: Colors.white),
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_person_rounded, size: 70, color: Color(0xFFFF758F)),
              const SizedBox(height: 16),
              const Text('ব্যক্তিগত সুরক্ষা লক (পিন: 1234)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                controller: _pinCtrl,
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 4,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(hintText: '৪ ডিজিটের পিন দিন', border: OutlineInputBorder()),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF008080), foregroundColor: Colors.white),
                onPressed: () {
                  if (_pinCtrl.text == '1234') setState(() => _isUnlocked = true);
                },
                child: const Text('আনলক করুন'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('মাসিক ও গর্ভধারণ পরামর্শ'),
        backgroundColor: const Color(0xFF008080),
        foregroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.lock), onPressed: () => setState(() => _isUnlocked = false))],
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('• মাসিক শুরু হওয়ার ১০ম থেকে ১৭তম দিন গর্ভধারণের উপযুক্ত সময়।\n• ডাক্তারের পরামর্শে ফলিক অ্যাসিড গ্রহণ করুন।', style: TextStyle(fontSize: 15)),
          ),
        ),
      ),
    );
  }
}
class CommunityAndMessageTab extends StatefulWidget {
  const CommunityAndMessageTab({super.key});

  @override
  State<CommunityAndMessageTab> createState() => _CommunityAndMessageTabState();
}

class _CommunityAndMessageTabState extends State<CommunityAndMessageTab> {
  bool _isAnonymous = false;
  final TextEditingController _postCtrl = TextEditingController();
  final List<Map<String, dynamic>> _posts = [
    {'author': 'ডা. তাসনিম জাহান', 'verified': true, 'text': 'গর্ভাবস্থায় পর্যাপ্ত পানি পান করুন।', 'likes': 45, 'isLiked': false},
    {'author': 'গোপন সদস্য (Anonymous)', 'verified': false, 'text': '৫ মাসে রাতে পায়ে খিঁচুনি ধরলে কী করণীয়?', 'likes': 19, 'isLiked': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('মায়া কমিউনিটি'),
        backgroundColor: const Color(0xFF008080),
        foregroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.message), onPressed: () {})],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(controller: _postCtrl, decoration: const InputDecoration(hintText: 'অভিজ্ঞতা শেয়ার করুন...', border: OutlineInputBorder())),
                Row(
                  children: [
                    Switch(value: _isAnonymous, onChanged: (v) => setState(() => _isAnonymous = v)),
                    const Text('নাম গোপন'),
                    const Spacer(),
                    IconButton(icon: const Icon(Icons.photo), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.videocam), onPressed: () {}),
                    ElevatedButton(
                      onPressed: () {
                        if (_postCtrl.text.trim().isEmpty) return;
                        setState(() {
                          _posts.insert(0, {'author': _isAnonymous ? 'গোপন সদস্য' : 'মায়া সদস্য', 'verified': false, 'text': _postCtrl.text.trim(), 'likes': 1, 'isLiked': true});
                          _postCtrl.clear();
                        });
                      },
                      child: const Text('পোস্ট'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _posts.length,
              itemBuilder: (ctx, i) {
                final post = _posts[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Row(
                      children: [
                        Text(post['author'], style: const TextStyle(fontWeight: FontWeight.bold)),
                        if (post['verified']) const Icon(Icons.verified, color: Colors.blue, size: 16),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post['text']),
                        Row(
                          children: [
                            TextButton.icon(
                              icon: Icon(post['isLiked'] ? Icons.favorite : Icons.favorite_border, color: Colors.pink),
                              label: Text('${post['likes']}'),
                              onPressed: () => setState(() {
                                post['isLiked'] = !post['isLiked'];
                                post['likes'] += post['isLiked'] ? 1 : -1;
                              }),
                            ),
                            TextButton.icon(icon: const Icon(Icons.comment), label: const Text('কমেন্ট'), onPressed: () {}),
                            TextButton.icon(icon: const Icon(Icons.share), label: const Text('শেয়ার'), onPressed: () {}),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
class EmergencyMapAndPharmacyTab extends StatefulWidget {
  final String userRole;
  const EmergencyMapAndPharmacyTab({super.key, required this.userRole});

  @override
  State<EmergencyMapAndPharmacyTab> createState() => _EmergencyMapAndPharmacyTabState();
}

class _EmergencyMapAndPharmacyTabState extends State<EmergencyMapAndPharmacyTab> {
  String _selectedDistrict = 'ঢাকা';
  final List<String> _districts = ['ঢাকা', 'রাজশাহী', 'চট্টগ্রাম', 'সিলেট', 'খুলনা', 'বরিশাল', 'রংপুর', 'ময়মনসিংহ'];

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ডাক্তার, ফার্মেসি ও ম্যাপ'), backgroundColor: const Color(0xFF008080), foregroundColor: Colors.white),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white, padding: const EdgeInsets.all(14)),
            icon: const Icon(Icons.emergency),
            label: const Text('জরুরি অ্যাম্বুলেন্স কল (৯৯৯)'),
            onPressed: () => _openUrl('tel:999'),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.local_hospital),
                  label: const Text('হাসপাতাল ম্যাপ'),
                  onPressed: () => _openUrl('https://google.com'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.map),
                  label: const Text('ফার্মেসি ম্যাপ'),
                  onPressed: () => _openUrl('https://google.com'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _selectedDistrict,
            decoration: const InputDecoration(labelText: 'জেলা নির্বাচন করুন', border: OutlineInputBorder()),
            items: _districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
            onChanged: (val) => setState(() => _selectedDistrict = val!),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: const Text('মায়া কেয়ার ২৪/৭ ফার্মেসি', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('জেলা: $_selectedDistrict | ইমারজেন্সি ঔষধ: অক্সিজেন, ইনসুলিন'),
              trailing: Chip(label: const Text('খোলা (ON)', style: TextStyle(color: Colors.white)), backgroundColor: Colors.green),
              onTap: () => _openUrl('https://google.com'),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('ডা. ফারহানা ইসলাম (গাইনি ও শিশু)', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('জেলা: $_selectedDistrict | সিরিয়াল: 01700000000'),
              trailing: IconButton(icon: const Icon(Icons.call, color: Colors.green), onPressed: () => _openUrl('tel:01700000000')),
            ),
          ),
        ],
      ),
    );
  }
}
class ProfileAndPartnerTab extends StatefulWidget {
  final String userRole;
  const ProfileAndPartnerTab({super.key, required this.userRole});

  @override
  State<ProfileAndPartnerTab> createState() => _ProfileAndPartnerTabState();
}

class _ProfileAndPartnerTabState extends State<ProfileAndPartnerTab> {
  bool _shopIsOpen = true;
  bool _hasSubscription = false;
  final TextEditingController _medCtrl = TextEditingController();
  final List<String> _medicines = ['অক্সিজেন সিলিন্ডার', 'জরুরি প্রসূতি ইনজেকশন'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('পার্টনার ও সেটিংস'), backgroundColor: const Color(0xFF008080), foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ফার্মেসি ব্যবসায়ী কন্ট্রোল প্যানেল', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                SwitchListTile(
                  title: Text(_shopIsOpen ? 'দোকান খোলা (ON)' : 'দোকান বন্ধ (OFF)'),
                  value: _shopIsOpen,
                  activeColor: Colors.green,
                  onChanged: (v) => setState(() => _shopIsOpen = v),
                ),
                const Divider(),
                if (!_hasSubscription)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF758F), foregroundColor: Colors.white),
                    onPressed: () => setState(() => _hasSubscription = true),
                    child: const Text('মাসিক পেমেন্ট করে ইমারজেন্সি ঔষধ যুক্ত করুন'),
                  )
                else ...[
                  Row(
                    children: [
                      Expanded(child: TextField(controller: _medCtrl, decoration: const InputDecoration(hintText: 'ঔষধের নাম...'))),
                      ElevatedButton(
                        onPressed: () {
                          if (_medCtrl.text.isEmpty) return;
                          setState(() {
                            _medicines.add(_medCtrl.text);
                            _medCtrl.clear();
                          });
                        },
                        child: const Text('যুক্ত'),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 6,
                    children: _medicines.map((m) => Chip(label: Text(m), onDeleted: () => setState(() => _medicines.remove(m)))).toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
