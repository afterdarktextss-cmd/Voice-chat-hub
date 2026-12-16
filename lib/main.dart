import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:permission_handler/permission_handler.dart';

const appId = "00ed51f5286549ad84634f2a157ed8c7";

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voice Chat Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0716),
        primaryColor: const Color(0xFF8B5CF6),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("🎙️ Voice Chat Hub", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text("🪙 1,00,00,000", style: TextStyle(color: Color(0xFFFBBF24), fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFFEC4899)]),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Daily Check-in", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text("Get 1 Crore Coins Daily!", style: TextStyle(color: Color(0xFFFDE68A), fontSize: 12)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF7C3AED)),
                      child: const Text("Claim"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text("🔥 Live Rooms", style: TextStyle(color: Color(0xFFA78BFA), fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _roomCard(context, "Bollywood Beats", "SMALL • 9 seats"),
              _roomCard(context, "Love & Lofi", "MEDIUM • 13 seats"),
              _roomCard(context, "Grand Night Party", "LARGE • 14 seats"),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GameScreen())),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: const Color(0xFFEC4899),
                ),
                child: const Text("🎮 Open Game Carnival"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roomCard(BuildContext context, String name, String seats) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomScreen(roomName: name))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1230),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF2D2352)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(seats, style: const TextStyle(fontSize: 11, color: Color(0xFFC4B5FD))),
              ],
            ),
            const Icon(Icons.mic, color: Color(0xFF8B5CF6)),
          ],
        ),
      ),
    );
  }
}

class RoomScreen extends StatefulWidget {
  final String roomName;
  const RoomScreen({super.key, required this.roomName});
  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  RtcEngine? _engine;
  bool _muted = false;

  @override
  void initState() {
    super.initState();
    _initAgora();
  }

  Future<void> _initAgora() async {
    await [Permission.microphone].request();
    _engine = createAgoraRtcEngine();
    await _engine!.initialize(const RtcEngineContext(appId: appId));
    await _engine!.joinChannel(
      token: "",
      channelId: widget.roomName.replaceAll(' ', '_'),
      uid: 0,
      options: const ChannelMediaOptions(
        clientRoleType: ClientRoleType.clientRoleBroadcaster,
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ),
    );
  }

  @override
  void dispose() {
    _engine?.leaveChannel();
    _engine?.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A1C40), Color(0xFF160B28), Color(0xFF090514)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
                    Text(widget.roomName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Icon(Icons.power_settings_new, color: Colors.redAccent),
                  ],
                ),
                const SizedBox(height: 10),
                const CircleAvatar(radius: 40, backgroundColor: Color(0xFFF59E0B), child: Text("👤", style: TextStyle(fontSize: 34))),
                const SizedBox(height: 6),
                const Text("LUCKY 👑", style: TextStyle(color: Color(0xFFFDE68A), fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFDC2626), Color(0xFFF59E0B)]),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Text("Welcome LUCKY...", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)), Text("🏇")],
                  ),
                ),
                const SizedBox(height: 15),
                Expanded(
                  child: GridView.builder(
                    itemCount: 8,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 12, crossAxisSpacing: 10),
                    itemBuilder: (_, i) => Column(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white12,
                          child: Text(i == 0 ? "👤" : "🔇", style: const TextStyle(fontSize: 18)),
                        ),
                        const SizedBox(height: 4),
                        Text(i == 0 ? "Admin" : "${i}", style: const TextStyle(fontSize: 11, color: Colors.white60)),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(10), border: const Border(left: BorderSide(color: Color(0xFFF59E0B), width: 3))),
                  child: const Text("📋 Room Notice\nBe polite and respectful. Any vulgar content is strictly prohibited.", style: TextStyle(fontSize: 11)),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF9333EA), Color(0xFF3B82F6)]),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("➕ Invite friends to enter the room!", style: TextStyle(fontSize: 12)),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFB923C), foregroundColor: Colors.white, minimumSize: const Size(50, 30)),
                        child: const Text("GO"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(Icons.volume_up, size: 24),
                    IconButton(
                      icon: Icon(_muted ? Icons.mic_off : Icons.mic, color: _muted ? Colors.red : Colors.white),
                      onPressed: () {
                        setState(() => _muted = !_muted);
                        _engine?.muteLocalAudioStream(_muted);
                      },
                    ),
                    const Icon(Icons.emoji_emotions_outlined, size: 24),
                    const Icon(Icons.chat_bubble_outline, size: 24),
                    const CircleAvatar(backgroundColor: Color(0xFFEC4899), child: Text("🎁")),
                    IconButton(icon: const Icon(Icons.games), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GameScreen()))),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int _time = 8;
  int _selectedBet = 10;
  final _foods = ["🌮", "🍅", "🍢", "🥬", "🍖", "🍳", "🥩", "🥕"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4C1D95), Color(0xFF1E1048), Color(0xFF0D0620)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFFFDE68A), Color(0xFFF59E0B)]),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text("🎪 GAME CARNIVAL", style: TextStyle(color: Color(0xFF3B0A64), fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                    Row(
                      children: ["A", "B", "C"].map((e) => Container(
                        margin: const EdgeInsets.only(left: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFF16A34A), borderRadius: BorderRadius.circular(8)),
                        child: Text("$e\n0", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                      )).toList(),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(color: const Color(0xFF7C3AED), borderRadius: BorderRadius.circular(16)),
                      child: const Text("Round 2138 of today ❓", style: TextStyle(fontSize: 11)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(color: const Color(0xFFF59E0B), borderRadius: BorderRadius.circular(16)),
                      child: const Text("👑 Rank", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black)),
                    ),
                  ],
                ),
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(width: 240, height: 240, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFA855F7), width: 8), boxShadow: const [BoxShadow(color: Color(0xFFA855F7), blurRadius: 25)])),
                      Container(width: 150, height: 150, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFF472B6), width: 4))),
                      Container(
                        width: 100, height: 100,
                        decoration: BoxDecoration(shape: BoxShape.circle, gradient: const RadialGradient(colors: [Color(0xFFFEF08A), Color(0xFFF59E0B)]), border: Border.all(color: const Color(0xFFEC4899), width: 4)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Select time", style: TextStyle(fontSize: 9, color: Color(0xFF3B0A64), fontWeight: FontWeight.bold)),
                            Text("$_time", style: const TextStyle(fontSize: 32, color: Color(0xFF3B0A64), fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ),
                      ...List.generate(8, (i) {
                        return Positioned(
                          left: 160 + 115 * (i < 4 ? -1 : 1) * (i == 0 || i == 4 ? 0 : 1) - 36 + (i == 1 || i == 2 || i == 5 || i == 6 ? 55 : 0),
                          top: 130 + 105 * (i < 4 ? -1 : 1) - 36,
                          child: Container(
                            width: 72, height: 72,
                            decoration: BoxDecoration(shape: BoxShape.circle, gradient: const RadialGradient(colors: [Color(0xFFFFD6E8), Color(0xFFDB2777)]), border: Border.all(color: Colors.white, width: 2)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(_foods[i], style: const TextStyle(fontSize: 22)),
                                Text("get ${(i + 1) * 5}", style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Color(0xFF3B0A64))),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                Row(
                  children: [10, 50, 100, 1000].map((v) => Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedBet = v),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: _selectedBet == v ? const Color(0xFF8B5CF6) : const Color(0xFF2D1B4E),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: _selectedBet == v ? const Color(0xFFFDE68A) : const Color(0xFF4C1D95)),
                        ),
                        child: Column(
                          children: [const Text("💎", style: TextStyle(fontSize: 16)), Text("$v", style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))],
                        ),
                      ),
                    ),
                  )).toList(),
                ),
                const SizedBox(height: 8),
                const Text("Choose the amount > choose food", style: TextStyle(fontSize: 10, color: Color(0xFFC4B5FD))),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF1C0F35), borderRadius: BorderRadius.circular(12)), child: const Column(children: [Text("My Balance", style: TextStyle(fontSize: 10)), Text("💎 0", style: TextStyle(color: Color(0xFFFDE68A), fontWeight: FontWeight.bold))]))),
                    const SizedBox(width: 8),
                    Expanded(child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFF1C0F35), borderRadius: BorderRadius.circular(12)), child: const Column(children: [Text("Today's Rewards", style: TextStyle(fontSize: 10)), Text("💎 0", style: TextStyle(color: Color(0xFFFDE68A), fontWeight: FontWeight.bold))]))),
                    const SizedBox(width: 8),
                    ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF59E0B), foregroundColor: Colors.black), child: const Text("Choice\nRecord", textAlign: TextAlign.center, style: TextStyle(fontSize: 11))),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: const Color(0xFFEC4899),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text("🎯 SELECT & SPIN", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
