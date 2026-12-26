import 'package:flutter/foundation.dart';
import '../models/athlete.dart';
import '../models/chat_message.dart';

class AppState extends ChangeNotifier {
  static final AppState instance = AppState._internal();

  AppState._internal() {
    _initData();
  }

  late Athlete currentUser;
  final List<Athlete> athletes = [];
  final Map<String, ChatThread> chats = {};

  final List<String> quickTemplates = const [
    'Bugün göğüs - ön kol girelim mi?',
    'Saat 19:00 gibi salonda mısın?',
    'Bench press için spotter lazım, müsait misin?',
    'Yarın sabah kardiyo + sırt yapalım mı?',
  ];

  void _initData() {
    currentUser = const Athlete(
      id: 'me',
      name: 'Berke Kerem Kayıkçı',
      age: 24,
      level: 'İleri',
      goal: 'Hipertrofi',
      preferredTime: 'Akşam',
      gymName: 'MAC/One',
      district: 'Sarıyer, İstanbul',
      bio: 'Haftada 5 gün PPL / Upper-Lower çalışıyorum. Ağır setlerde güvenilir spotter ve disiplinli antrenman partneri arıyorum.',
      avatarInitials: 'BK',
      avatarColorValue: 0xFFFF6B2C,
      isOnline: true,
      favoriteSplit: 'Push - Pull - Legs',
    );

    athletes.addAll(const [
      Athlete(
        id: 'u1',
        name: 'Emre Yılmaz',
        age: 25,
        level: 'İleri',
        goal: 'Hipertrofi',
        preferredTime: 'Akşam',
        gymName: 'MAC/One',
        district: 'Sarıyer, İstanbul',
        bio: 'Akşam 18:30 sonrası düzenli ağırlık antrenmanı yapıyorum. Göğüs ve sırt günlerinde beraber ağır girecek partner arıyorum.',
        avatarInitials: 'EY',
        avatarColorValue: 0xFF3B82F6,
        isOnline: true,
        favoriteSplit: 'Upper / Lower',
      ),
      Athlete(
        id: 'u2',
        name: 'Kaan Demir',
        age: 23,
        level: 'İleri',
        goal: 'Güç / Powerlifting',
        preferredTime: 'Akşam',
        gymName: 'MACFit Maslak',
        district: 'Maslak, İstanbul',
        bio: 'Squat, Bench ve Deadlift odaklı çalışıyorum. PR denemelerinde spotter desteği verecek ve alacak arkadaş arıyorum.',
        avatarInitials: 'KD',
        avatarColorValue: 0xFF10B981,
        isOnline: true,
        favoriteSplit: 'Powerlifting SBD',
      ),
      Athlete(
        id: 'u3',
        name: 'Mert Arslan',
        age: 22,
        level: 'Orta',
        goal: 'Hipertrofi',
        preferredTime: 'Öğle',
        gymName: 'Sportslab',
        district: 'Beşiktaş, İstanbul',
        bio: 'Üniversite dersleri arasında öğlen 13:00-15:00 arası salondayım. Motivasyonu yüksek antrenman arkadaşı arıyorum.',
        avatarInitials: 'MA',
        avatarColorValue: 0xFF8B5CF6,
        isOnline: false,
        favoriteSplit: 'Push - Pull - Legs',
      ),
      Athlete(
        id: 'u4',
        name: 'Selin Kaya',
        age: 24,
        level: 'Orta',
        goal: 'Kilo Verme',
        preferredTime: 'Sabah',
        gymName: 'MAC/One',
        district: 'Zekeriyaköy, İstanbul',
        bio: 'Sabah 07:30 kardiyo ve fonksiyonel antrenman yapıyorum. Erken kalkıp spor yapan disiplinli partnerler yazabilir.',
        avatarInitials: 'SK',
        avatarColorValue: 0xFFEC4899,
        isOnline: true,
        favoriteSplit: 'Full Body + Kardiyo',
      ),
      Athlete(
        id: 'u5',
        name: 'Burak Öztürk',
        age: 27,
        level: 'Başlangıç',
        goal: 'Genel Fitness',
        preferredTime: 'Akşam',
        gymName: 'FitLife Studio',
        district: 'Levent, İstanbul',
        bio: 'Spora yeni başladım, temel hareketlerin formunu öğrenirken beraber antrenman yapabileceğim bir partner arıyorum.',
        avatarInitials: 'BÖ',
        avatarColorValue: 0xFFF59E0B,
        isOnline: false,
        favoriteSplit: 'Full Body (3 Gün)',
      ),
      Athlete(
        id: 'u6',
        name: 'Arda Çelik',
        age: 26,
        level: 'İleri',
        goal: 'Güç / Powerlifting',
        preferredTime: 'Sabah',
        gymName: 'Iron House Gym',
        district: 'Şişli, İstanbul',
        bio: 'Hafta içi sabah 08:00 seanslarında ağır bileşik egzersizler çalışıyorum. Disiplinli spotter arıyorum.',
        avatarInitials: 'AÇ',
        avatarColorValue: 0xFF06B6D4,
        isOnline: true,
        favoriteSplit: 'Strength 5x5',
      ),
    ]);

    chats['u1'] = ChatThread(
      athleteId: 'u1',
      messages: [
        const ChatMessage(
          id: 'm1',
          senderId: 'u1',
          text: 'Selam Berke! Profilini gördüm, aynı salondaymışız.',
          timestamp: '18:10',
        ),
        const ChatMessage(
          id: 'm2',
          senderId: 'me',
          text: 'Selam Emre, harika! Bugün itiş (push) günü yapmayı planlıyorum.',
          timestamp: '18:12',
        ),
        const ChatMessage(
          id: 'm3',
          senderId: 'u1',
          text: 'Benim de göğüs günüm. 19:30 gibi bench kısmında buluşalım mı?',
          timestamp: '18:14',
        ),
      ],
    );

    chats['u2'] = ChatThread(
      athleteId: 'u2',
      messages: [
        const ChatMessage(
          id: 'm4',
          senderId: 'u2',
          text: 'Hafta sonu deadlift seansı yapacağız, katılmak ister misin?',
          timestamp: 'Dün',
        ),
      ],
    );
  }

  Athlete? getAthleteById(String id) {
    for (final a in athletes) {
      if (a.id == id) return a;
    }
    return null;
  }

  ChatThread getOrCreateThread(String athleteId) {
    if (!chats.containsKey(athleteId)) {
      chats[athleteId] = ChatThread(athleteId: athleteId, messages: []);
    }
    return chats[athleteId]!;
  }

  void sendMessage(String athleteId, String text, {bool isInvite = false}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final thread = getOrCreateThread(athleteId);
    final now = DateTime.now();
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    thread.messages.add(
      ChatMessage(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        senderId: 'me',
        text: trimmed,
        timestamp: timeStr,
        isInvite: isInvite,
      ),
    );
    notifyListeners();

    // Otomatik gerçekçi yanıt simülasyonu (Demo sunumu için)
    Future.delayed(const Duration(milliseconds: 1100), () {
      final replyTime = DateTime.now();
      final replyStr =
          '${replyTime.hour.toString().padLeft(2, '0')}:${replyTime.minute.toString().padLeft(2, '0')}';
      final replyText = isInvite
          ? 'Süper olur! Davetini kabul ediyorum, salonda görüşürüz.'
          : 'Tamamdır, bana uyar! Salonda haberleşelim.';

      thread.messages.add(
        ChatMessage(
          id: 'rep_${DateTime.now().millisecondsSinceEpoch}',
          senderId: athleteId,
          text: replyText,
          timestamp: replyStr,
        ),
      );
      notifyListeners();
    });
  }

  void updateCurrentUser(Athlete updated) {
    currentUser = updated;
    notifyListeners();
  }
}
