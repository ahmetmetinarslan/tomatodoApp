import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Ekran döndürme ayarları için
import 'dart:async';
import 'dart:convert';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:google_fonts/google_fonts.dart';

// --- RENK PALETİ VE TEMA SİSTEMİ ---
const Color kTomatoRed = Color(0xFFD9453A);
const Color kTomatoRotten = Color(0xFF8D6E63);
const Color kTomatoLight = Color(0xFFFFF0EF);
const Color kLeafGreen = Color(0xFF5F9E56);
const Color kLeafLight = Color(0xFFF0FFF4);
const Color kSoilDark = Color(0xFF2D3436);
const Color kSoilLight = Color(0xFF636E72);
const Color kGold = Color(0xFFFFC107);

// Satın Alınabilir Temalar
final Map<String, Map<String, Color>> kThemePackages = {
  'default': {
    'primary': kTomatoRed,
    'light': kTomatoLight,
    'secondary': kLeafGreen,
  },
  'ocean': {
    'primary': Color(0xFF00a8cc),
    'light': Color(0xFFe0f7fa),
    'secondary': Color(0xFF00838f),
  },
  'sunset': {
    'primary': Color(0xFFff6f00),
    'light': Color(0xFFfff3e0),
    'secondary': Color(0xFFe65100),
  },
  'lavender': {
    'primary': Color(0xFF7e57c2),
    'light': Color(0xFFede7f6),
    'secondary': Color(0xFF512da8),
  },
  'forest': {
    'primary': Color(0xFF2e7d32),
    'light': Color(0xFFe8f5e9),
    'secondary': Color(0xFF1b5e20),
  },
  'dark_mode': {
    'primary': Color(0xFF212121),
    'light': Color(0xFF424242),
    'secondary': Color(0xFF616161),
  },
};

// --- ÇOKLU DİL DESTEĞİ ---
class AppStrings {
  static const Map<String, Map<String, String>> _localizedValues = {
    'tr': {
      'app_name': 'Tomatodo',
      'work_mode': 'ÇALIŞMA',
      'break_mode': 'MOLA',
      'target_none': 'Hedefsiz',
      'target_prefix': 'Hedef: ',
      'rest_prefix': 'Dinlen: ',
      'min': 'dk',
      'harvest_time': 'Hasat Zamanı! 🧺',
      'break_over': 'Dinlenme Bitti! 🚜',
      'notification_harvest': 'Harika! Bir domates daha sepete eklendi.',
      'notification_break_over': 'Hadi tarlaya dönelim, yeni tohumlar seni bekliyor.',
      'dialog_break_title': 'Dinlenme Bitti! 🚜',
      'dialog_harvest_title': 'Hasat Zamanı! 🍅',
      'dialog_break_content': 'Tarlaya dönme vakti.',
      'dialog_harvest_content': 'Tebrikler! Domatesini sepete attın. Şimdi biraz dinlen.',
      'ok': 'Tamam',
      'garden_plan': 'Bahçe Planı 📝',
      'hint_add_task': 'Yeni bir hedef ekle...',
      'empty_garden': 'Tarlan boş.\nBir hedef ekleyerek toprağı canlandır!',
      'start': 'EKİM YAP 🌱',
      'start_break': 'DİNLEN ☕',
      'give_up_action': 'VAZGEÇ',
      'skip_break': 'MOLAYI ATLA ⏩',
      'give_up_confirm_title': 'Vazgeçiyor musun?',
      'give_up_confirm_body': 'Eğer şimdi durursan domatesin çürüyecek!',
      'give_up_btn_confirm': 'Evet, Çürüt',
      'cancel': 'İptal',
      'new_seed': 'Hemen Yeni Tohum Ek',
      'harvest_report': 'Hasat Raporu 🧺',
      'total_harvest': 'Taze Hasat',
      'rotten_harvest': 'Çürükler',
      'total_time': 'Emek Süresi',
      'your_basket': 'Sepetin',
      'basket_subtitle': 'Tamamlanan her döngü için bir domates!',
      'rotten_subtitle': 'Yarım bırakılan her iş bir çürük domates!',
      'empty_basket_stats': 'Henüz hasat yok.\nBahçene gidip ilk tohumunu ek!',
      'settings_title': 'Sera Ayarları 🌡️',
      'grow_time': 'Büyüme Süresi (dk)',
      'water_time': 'Sulama Süresi (dk)',
      'save_settings': 'AYARLARI KAYDET',
      'rank_current': 'Mevcut Rütben',
      'rank_next': 'Sonraki seviye için:',
      'rank_max': 'Zirvedesin! 🏆',
      'rank_1': 'Acemi Çiftçi 🌱',
      'rank_2': 'Hobi Bahçıvanı 🪴',
      'rank_3': 'Deneyimli Üretici 🚜',
      'rank_4': 'Sera Kralı 🏰',
      'rank_5': 'Domates İmparatoru 👑',
      'language': 'Dil / Language',
      'market_title': 'Pazar Yeri 🏪',
      'wallet': 'Cüzdan',
      'buy': 'SATIN AL',
      'equipped': 'KULLANILIYOR',
      'owned': 'SAHİPSİN',
      'price': 'Fiyat',
      'not_enough_money': 'Yetersiz Bakiye! Daha fazla domates yetiştir.',
      'theme_ocean': 'Okyanus Esintisi 🌊',
      'theme_sunset': 'Gün Batımı 🌅',
      'theme_lavender': 'Lavanta Bahçesi 💜',
      'theme_forest': 'Derin Orman 🌲',
      'theme_dark': 'Gece Modu 🌙',
      'theme_default': 'Klasik Domates 🍅',
      'delete_tooltip': 'Görevi Sil',
    },
    'en': {
      'app_name': 'Tomatodo',
      'work_mode': 'FOCUS',
      'break_mode': 'BREAK',
      'target_none': 'No Target',
      'target_prefix': 'Goal: ',
      'rest_prefix': 'Rest: ',
      'min': 'min',
      'harvest_time': 'Harvest Time! 🧺',
      'break_over': 'Break is Over! 🚜',
      'notification_harvest': 'Great! Added one tomato to your basket.',
      'notification_break_over': 'Let\'s go back to the field, new seeds await.',
      'dialog_break_title': 'Break is Over! 🚜',
      'dialog_harvest_title': 'Harvest Time! 🍅',
      'dialog_break_content': 'Time to get back to work.',
      'dialog_harvest_content': 'Congrats! You harvested a tomato. Now take a rest.',
      'ok': 'Okay',
      'garden_plan': 'Garden Plan 📝',
      'hint_add_task': 'Add a new goal...',
      'empty_garden': 'Your field is empty.\nAdd a goal to revitalize the soil!',
      'start': 'PLANT 🌱',
      'start_break': 'REST ☕',
      'give_up_action': 'GIVE UP',
      'skip_break': 'SKIP BREAK ⏩',
      'give_up_confirm_title': 'Are you sure?',
      'give_up_confirm_body': 'If you stop now, your tomato will rot!',
      'give_up_btn_confirm': 'Yes, Let it Rot',
      'cancel': 'Cancel',
      'new_seed': 'Plant New Seed Now',
      'harvest_report': 'Harvest Report 🧺',
      'total_harvest': 'Fresh Harvest',
      'rotten_harvest': 'Rotten',
      'total_time': 'Effort Time',
      'your_basket': 'Your Basket',
      'basket_subtitle': 'One tomato for every completed cycle!',
      'rotten_subtitle': 'Every quit adds a rotten tomato!',
      'empty_basket_stats': 'No harvest yet.\nGo to your garden and plant your first seed!',
      'settings_title': 'Greenhouse Settings 🌡️',
      'grow_time': 'Growth Time (min)',
      'water_time': 'Watering Time (min)',
      'save_settings': 'SAVE SETTINGS',
      'rank_current': 'Current Rank',
      'rank_next': 'For next level:',
      'rank_max': 'You are at the top! 🏆',
      'rank_1': 'Novice Farmer 🌱',
      'rank_2': 'Hobby Gardener 🪴',
      'rank_3': 'Expert Grower 🚜',
      'rank_4': 'Greenhouse King 🏰',
      'rank_5': 'Tomato Emperor 👑',
      'language': 'Language / Dil',
      'market_title': 'Marketplace 🏪',
      'wallet': 'Wallet',
      'buy': 'BUY',
      'equipped': 'EQUIPPED',
      'owned': 'OWNED',
      'price': 'Price',
      'not_enough_money': 'Not enough tomatoes! Grow more.',
      'theme_ocean': 'Ocean Breeze 🌊',
      'theme_sunset': 'Sunset Glow 🌅',
      'theme_lavender': 'Lavender Field 💜',
      'theme_forest': 'Deep Forest 🌲',
      'theme_dark': 'Night Mode 🌙',
      'theme_default': 'Classic Tomato 🍅',
      'delete_tooltip': 'Delete Task',
    },
  };

  static String get(String key, String languageCode) {
    return _localizedValues[languageCode]?[key] ?? key;
  }
}

// --- BİLDİRİM SERVİSİ ---
class NotificationService {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/launcher_icon');

    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future<void> showOngoingNotification(String title, String body, {int progress = 0, int maxProgress = 100}) async {
    final AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'ongoing_channel_id',
      'Tomatodo Status',
      channelDescription: 'Ongoing status',
      importance: Importance.low,
      priority: Priority.low,
      ongoing: true,
      onlyAlertOnce: true,
      color: kTomatoRed,
      showProgress: true,
      maxProgress: maxProgress,
      progress: progress,
      playSound: false,
      enableVibration: false,
      visibility: NotificationVisibility.public,
    );

    final NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
      1,
      title,
      body,
      platformChannelSpecifics,
      payload: 'ongoing_timer',
    );
  }

  Future<void> showFinalNotification(String title, String body) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'pomodoro_channel_id',
      'Harvest Alerts',
      channelDescription: 'Alerts when tomato is ready',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
      color: kTomatoRed,
      visibility: NotificationVisibility.public,
    );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      platformChannelSpecifics,
      payload: 'alarm_finished',
    );
  }

  Future<void> cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().initializeNotifications();

  // Ekranın hem dik hem yan dönmesine izin ver
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const TomatodoApp());
}

class TomatodoApp extends StatefulWidget {
  const TomatodoApp({super.key});

  @override
  State<TomatodoApp> createState() => _TomatodoAppState();

  static _TomatodoAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_TomatodoAppState>();
}

class _TomatodoAppState extends State<TomatodoApp> {
  String _languageCode = 'tr';
  String _currentThemeKey = 'default';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _languageCode = prefs.getString('language_code') ?? 'tr';
      _currentThemeKey = prefs.getString('current_theme') ?? 'default';
    });
  }

  void setLanguage(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', code);
    setState(() {
      _languageCode = code;
    });
  }

  void setTheme(String themeKey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_theme', themeKey);
    setState(() {
      _currentThemeKey = themeKey;
    });
  }

  String get languageCode => _languageCode;
  String get currentThemeKey => _currentThemeKey;

  // Aktif Tema Renklerini Getir
  Color get primaryColor => kThemePackages[_currentThemeKey]?['primary'] ?? kTomatoRed;
  Color get lightColor => kThemePackages[_currentThemeKey]?['light'] ?? kTomatoLight;
  Color get secondaryColor => kThemePackages[_currentThemeKey]?['secondary'] ?? kLeafGreen;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tomatodo',
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: Colors.white,
        // Ana Font Olarak "Fredoka" Ayarlandı
        textTheme: GoogleFonts.fredokaTextTheme(
          Theme.of(context).textTheme,
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: primaryColor),
        useMaterial3: true,
      ),
      home: TimerScreen(languageCode: _languageCode),
    );
  }
}

class Task {
  String name;
  bool isCompleted;

  final int goal;
  int harvests;

  Task({required this.name, this.isCompleted = false, this.goal = 1, this.harvests = 0});

  Map<String, dynamic> toJson() => {
    'name': name,
    'goal': goal,
    'harvests': harvests,
    'isCompleted': isCompleted,
  };

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      name: json['name'],
      goal: json['goal'] ?? 1,
      harvests: json['harvests'] ?? 0,
      isCompleted: json['isCompleted'],
    );
  }
}

class TimerScreen extends StatefulWidget {
  final String languageCode;
  const TimerScreen({super.key, required this.languageCode});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> with WidgetsBindingObserver {
  int workTimeInMinutes = 25;
  int breakTimeInMinutes = 5;
  late int _secondsRemaining;
  Timer? _timer;
  bool _isRunning = false;
  bool _isWorkMode = true;
  DateTime? _endTime;
  final AudioPlayer _audioPlayer = AudioPlayer();
  int _pomodoroCount = 0;
  int _walletBalance = 0;
  int _rottenTomatoCount = 0;
  int _totalWorkMinutes = 0;
  final NotificationService _notificationService = NotificationService();
  List<Task> _tasks = [];
  final TextEditingController _taskController = TextEditingController();
  int? _selectedTaskIndex;
  int _newTaskGoal = 1;

  String t(String key) => AppStrings.get(key, widget.languageCode);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _requestNotificationPermission();
    _secondsRemaining = workTimeInMinutes * 60;
    _loadData();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (_isRunning && _endTime != null) {
        final now = DateTime.now();
        if (now.isAfter(_endTime!)) {
          _timerTick();
        } else {
          setState(() {
            _secondsRemaining = _endTime!.difference(now).inSeconds;
          });
        }
      }
    }
  }

  void _requestNotificationPermission() async {
    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
    _notificationService.flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

    if (androidImplementation != null) {
      await androidImplementation.requestNotificationsPermission();
    }
  }

  void _quickSetTime(int minutes) {
    if (_isRunning) {
      _stopTimer();
    }
    setState(() {
      workTimeInMinutes = minutes;
      _isWorkMode = true;
      _secondsRemaining = workTimeInMinutes * 60;
      _endTime = null;
    });
    _saveData();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('workTime', workTimeInMinutes);
    await prefs.setInt('breakTime', breakTimeInMinutes);
    await prefs.setInt('pomodoroCount', _pomodoroCount);
    await prefs.setInt('walletBalance', _walletBalance);
    await prefs.setInt('rottenCount', _rottenTomatoCount);
    await prefs.setInt('totalWorkMinutes', _totalWorkMinutes);
    List<String> tasksJson = _tasks.map((task) => jsonEncode(task.toJson())).toList();
    await prefs.setStringList('tasks', tasksJson);
    if (_endTime != null) {
      await prefs.setString('endTime', _endTime!.toIso8601String());
      await prefs.setBool('isRunning', _isRunning);
      await prefs.setBool('isWorkMode', _isWorkMode);
    }
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      workTimeInMinutes = prefs.getInt('workTime') ?? 25;
      breakTimeInMinutes = prefs.getInt('breakTime') ?? 5;
      _pomodoroCount = prefs.getInt('pomodoroCount') ?? 0;

      _walletBalance = prefs.getInt('walletBalance') ?? _pomodoroCount;

      _rottenTomatoCount = prefs.getInt('rottenCount') ?? 0;
      _totalWorkMinutes = prefs.getInt('totalWorkMinutes') ?? 0;

      List<String>? tasksJson = prefs.getStringList('tasks');
      if (tasksJson != null) {
        _tasks = tasksJson.map((item) => Task.fromJson(jsonDecode(item))).toList();
      }

      String? savedEndTime = prefs.getString('endTime');
      bool? savedIsRunning = prefs.getBool('isRunning');
      bool? savedIsWorkMode = prefs.getBool('isWorkMode');

      if (savedEndTime != null && savedIsRunning == true) {
        _endTime = DateTime.parse(savedEndTime);
        _isWorkMode = savedIsWorkMode ?? true;

        final now = DateTime.now();
        if (_endTime!.isAfter(now)) {
          _secondsRemaining = _endTime!.difference(now).inSeconds;
          _startTimer(resume: true);
        } else {
          _secondsRemaining = 0;
          _isWorkMode = savedIsWorkMode ?? true;
          _resetTimer();
        }
      } else {
        if (!_isRunning) {
          _secondsRemaining = _isWorkMode ? (workTimeInMinutes * 60) : (breakTimeInMinutes * 60);
        }
      }
    });
  }

  void _startTimer({bool resume = false}) {
    if (_timer != null) return;
    if (!resume) {
      _endTime = DateTime.now().add(Duration(seconds: _secondsRemaining));
      _saveData();
    }
    _showOngoingIndicator();
    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _timerTick();
    });
  }

  void _timerTick() {
    if (_endTime == null) return;
    final now = DateTime.now();
    final remaining = _endTime!.difference(now).inSeconds;

    _showOngoingIndicator();

    setState(() {
      if (remaining > 0) {
        _secondsRemaining = remaining;
      } else {
        _secondsRemaining = 0;
        _stopTimer();
        _triggerNotification();
        _switchMode();
        _notificationService.cancelNotification(1);
      }
    });
  }

  void _showOngoingIndicator() {
    String currentTaskName = _selectedTaskIndex != null && _selectedTaskIndex! < _tasks.length
        ? _tasks[_selectedTaskIndex!].name
        : t('target_none');

    String timeString = _formatTime(_secondsRemaining);
    String title = "$timeString - ${_isWorkMode ? '🍅' : '☕'}";

    String body = _isWorkMode
        ? "${t('target_prefix')}$currentTaskName"
        : "${t('rest_prefix')}$breakTimeInMinutes ${t('min')}";

    int totalSeconds = _isWorkMode ? (workTimeInMinutes * 60) : (breakTimeInMinutes * 60);
    int currentProgress = totalSeconds - _secondsRemaining;

    _notificationService.showOngoingNotification(
        title,
        body,
        progress: currentProgress,
        maxProgress: totalSeconds
    );
  }

  void _triggerNotification() {
    String title = _isWorkMode ? t('harvest_time') : t('break_over');
    String body = _isWorkMode
        ? t('notification_harvest')
        : t('notification_break_over');

    _playAlarm();
    _notificationService.showFinalNotification(title, body);
  }

  Future<void> _playAlarm() async {
    await _audioPlayer.play(AssetSource('tomatodo.mp3'));
  }

  void _switchMode() {
    setState(() {
      if (_isWorkMode) {
        _pomodoroCount++;
        _walletBalance++;
        final index = _selectedTaskIndex;
        if (index != null && !_tasks[index].isCompleted) {
          _tasks[index].harvests++;
        }
        _totalWorkMinutes += workTimeInMinutes;
      }
      _isWorkMode = !_isWorkMode;
      _secondsRemaining = _isWorkMode ? (workTimeInMinutes * 60) : (breakTimeInMinutes * 60);
      _endTime = null;
      _isRunning = false;
    });
    _saveData();

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          final appState = TomatodoApp.of(context);
          final primary = appState?.primaryColor ?? kTomatoRed;

          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(_isWorkMode ? t('dialog_break_title') : t('dialog_harvest_title')),
            content: Text(_isWorkMode ? t('dialog_break_content') : t('dialog_harvest_content')),
            actions: [
              TextButton(
                onPressed: () {
                  _audioPlayer.stop();
                  Navigator.pop(context);
                },
                child: Text(t('ok'), style: TextStyle(color: primary)),
              )
            ],
          );
        }
    );
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    _notificationService.cancelNotification(1);
    setState(() {
      _isRunning = false;
    });
    SharedPreferences.getInstance().then((prefs) {
      prefs.remove('endTime');
      prefs.setBool('isRunning', false);
    });
  }

  void _resetTimer() {
    _stopTimer();
    setState(() {
      _secondsRemaining = _isWorkMode ? (workTimeInMinutes * 60) : (breakTimeInMinutes * 60);
      _endTime = null;
    });
    _saveData();
  }

  void _giveUpAndRot() {
    _stopTimer();

    if (_isWorkMode) {
      setState(() {
        _rottenTomatoCount++;
      });
    }

    _resetTimer();
    _saveData();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isWorkMode ? "Domates çürüdü! 🥀 Pes etme!" : "Mola iptal edildi."),
        backgroundColor: kTomatoRotten,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _confirmGiveUp() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t('give_up_confirm_title')),
        content: Text(t('give_up_confirm_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t('cancel'), style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _giveUpAndRot();
            },
            child: Text(t('give_up_btn_confirm'), style: TextStyle(color: kTomatoRotten, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _skipBreak() {
    _stopTimer();
    setState(() {
      _isWorkMode = true;
    });
    _resetTimer();
  }

  void _goToSettings() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsScreen(
          currentWorkTime: workTimeInMinutes,
          currentBreakTime: breakTimeInMinutes,
          languageCode: widget.languageCode,
        ),
      ),
    );

    if (result != null && result is Map<String, int>) {
      setState(() {
        workTimeInMinutes = result['work']!;
        breakTimeInMinutes = result['break']!;
        _resetTimer();
      });
      _saveData();
    }
    _loadData();
  }

  void _goToStats() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StatsScreen(
          pomodoroCount: _pomodoroCount,
          rottenCount: _rottenTomatoCount,
          totalWorkMinutes: _totalWorkMinutes,
          languageCode: widget.languageCode,
        ),
      ),
    );
  }

  void _goToMarket() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MarketScreen(
          walletBalance: _walletBalance,
          languageCode: widget.languageCode,
          onPurchase: (cost) {
            setState(() {
              _walletBalance -= cost;
              _saveData();
            });
          },
        ),
      ),
    );
  }

  void _addTask() {
    if (_taskController.text.trim().isNotEmpty) {
      setState(() {
        _tasks.add(Task(name: _taskController.text.trim(), goal: _newTaskGoal)); // Boşlukları kırp
        if (_tasks.length == 1) _selectedTaskIndex = 0;
        _taskController.clear();
      });
      _saveData();
    }
  }

  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
    });
    _saveData();
  }

  void _deleteTask(int index) {
    setState(() {
      if (index == _selectedTaskIndex) _selectedTaskIndex = null;
      else if (_selectedTaskIndex != null && index < _selectedTaskIndex!) {
        _selectedTaskIndex = _selectedTaskIndex! - 1;
      }
      _tasks.removeAt(index);
    });
    _saveData();
  }

  void _selectTask(int index) {
    setState(() {
      _selectedTaskIndex = index;
    });
  }

  String _formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  String _getGrowthIcon(double percent) {
    if (!_isWorkMode) return "💧";
    if (percent < 0.2) return "🌱";
    if (percent < 0.5) return "🪴";
    if (percent < 0.8) return "🍏";
    return "🍅";
  }

  @override
  Widget build(BuildContext context) {
    final appState = TomatodoApp.of(context);
    final primaryColor = appState?.primaryColor ?? kTomatoRed;
    final lightColor = appState?.lightColor ?? kTomatoLight;
    final secondaryColor = appState?.secondaryColor ?? kLeafGreen;

    int totalTime = _isWorkMode ? (workTimeInMinutes * 60) : (breakTimeInMinutes * 60);
    if (totalTime == 0) totalTime = 1;

    double percent = 1 - (_secondsRemaining / totalTime);
    if (percent > 1.0) percent = 1.0;
    if (percent < 0.0) percent = 0.0;

    Color activeColor = _isWorkMode ? primaryColor : secondaryColor;
    Color activeBg = _isWorkMode ? lightColor : kLeafLight;

    // Ekran Yönünü Kontrol Et (Yan mı Dik mi?)
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
        color: activeBg,
        child: SafeArea(
          // Ekran moduna göre farklı tasarım döndür
          child: isLandscape
              ? _buildZenMode(percent, activeColor)
              : _buildPortraitMode(percent, activeColor, lightColor, activeBg),
        ),
      ),
    );
  }

  // --- ZEN MODU (YAN EKRAN) ---
  Widget _buildZenMode(double percent, Color activeColor) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Büyüyen İkon (Daha Büyük)
          Text(
            _getGrowthIcon(percent),
            style: const TextStyle(fontSize: 80),
          ),
          const SizedBox(width: 40),
          // Sadece Süre (Devasa)
          Text(
            _formatTime(_secondsRemaining),
            style: TextStyle(
              fontSize: 120, // Çok büyük font
              fontWeight: FontWeight.bold,
              color: kSoilDark,
              height: 1.0,
            ),
          ),
          // İsteğe bağlı: Köşeye minik bir vazgeç butonu (Panic Button)
          if (_isRunning) ...[
            const SizedBox(width: 40),
            IconButton(
              onPressed: _confirmGiveUp,
              icon: const Icon(Icons.close, size: 40, color: Colors.grey),
              tooltip: t('give_up_action'),
            )
          ]
        ],
      ),
    );
  }

  // --- NORMAL MOD (DİK EKRAN) ---
  Widget _buildPortraitMode(double percent, Color activeColor, Color lightColor, Color activeBg) {
    return Column(
      children: [
        // ÜST BAR
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text("🍅", style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 8),
                  Text(
                    t('app_name'),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: kSoilDark,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.storefront_outlined, color: kSoilLight),
                    onPressed: _goToMarket,
                  ),
                  IconButton(
                      icon: const Icon(Icons.shopping_basket_outlined, color: kSoilLight),
                      onPressed: _goToStats
                  ),
                  IconButton(
                      icon: const Icon(Icons.settings_outlined, color: kSoilLight),
                      onPressed: _goToSettings
                  ),
                ],
              )
            ],
          ),
        ),

        const SizedBox(height: 20),

        // SAYAÇ
        CircularPercentIndicator(
          radius: 110.0,
          lineWidth: 15.0,
          percent: percent,
          animation: true,
          animateFromLastPercent: true,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _getGrowthIcon(percent),
                style: const TextStyle(fontSize: 40),
              ),
              const SizedBox(height: 5),
              Text(
                _formatTime(_secondsRemaining),
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: kSoilDark,
                  height: 1.0,
                ),
              ),
            ],
          ),
          progressColor: activeColor,
          backgroundColor: Colors.black.withOpacity(0.05),
          circularStrokeCap: CircularStrokeCap.round,
        ),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildQuickTimeChip(25, activeColor),
            const SizedBox(width: 15),
            _buildQuickTimeChip(50, activeColor),
          ],
        ),

        const SizedBox(height: 20),

        if (_selectedTaskIndex != null && _selectedTaskIndex! < _tasks.length)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: activeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "🎯 ${_tasks[_selectedTaskIndex!].name}",
              style: TextStyle(
                fontSize: 14,
                color: activeColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildPrimaryButton(
              label: _isRunning
                  ? t('give_up_action')
                  : (_isWorkMode ? t('start') : t('start_break')),
              onTap: _isRunning ? _confirmGiveUp : _startTimer,
              color: _isRunning ? kTomatoRotten : activeColor,
            ),

            if (!_isWorkMode && !_isRunning) ...[
              const SizedBox(width: 20),
              _buildSecondaryButton(
                icon: Icons.skip_next,
                onTap: _skipBreak,
                color: activeColor,
                tooltip: t('new_seed'),
              ),
            ]
          ],
        ),

        const SizedBox(height: 30),

        // --- GELİŞTİRİLMİŞ BAHÇE PLANI (TODO) ALANI ---
        Expanded(
          child: Container(
            padding: const EdgeInsets.only(top: 25, left: 20, right: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t('garden_plan'), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kSoilDark)),
                const SizedBox(height: 15),

                // Gelişmiş Input Alanı
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(color: Colors.grey.shade200, blurRadius: 10, offset: const Offset(0, 4))
                    ],
                    border: Border.all(color: Colors.grey.shade100),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 15),
                      Expanded(
                        child: TextField(
                          controller: _taskController,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                          decoration: InputDecoration(
                            hintText: t('hint_add_task'),
                            hintStyle: TextStyle(color: Colors.grey),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      DropdownButton<int>(
                        value: _newTaskGoal,
                        items: [1, 2, 3, 4, 5, 6, 8].map((n) => DropdownMenuItem(value: n, child: Text('🍅 $n'))).toList(),
                        onChanged: (n) { if (n != null) setState(() => _newTaskGoal = n); },
                      ),
                      IconButton(
                        onPressed: _addTask,
                        icon: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: activeColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.add, color: Colors.white, size: 24),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Gelişmiş Liste
                Expanded(
                  child: _tasks.isEmpty
                      ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.eco_outlined, size: 40, color: Colors.grey.shade300),
                        const SizedBox(height: 10),
                        Text(
                          t('empty_garden'),
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey.shade400),
                        ),
                      ],
                    ),
                  )
                      : ListView.builder(
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      final isSelected = _selectedTaskIndex == index;

                      return Dismissible(
                        key: Key(task.name + index.toString()),
                        direction: DismissDirection.endToStart,
                        onDismissed: (direction) => _deleteTask(index),
                        background: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(Icons.delete, color: Colors.red.shade400),
                        ),
                        child: GestureDetector(
                          onTap: () => _selectTask(index),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected ? lightColor : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected ? activeColor.withOpacity(0.5) : Colors.transparent,
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.03),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () => _toggleTask(index),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: task.isCompleted ? activeColor : Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: task.isCompleted ? activeColor : Colors.grey.shade300,
                                        width: 2,
                                      ),
                                    ),
                                    child: task.isCompleted
                                        ? const Icon(Icons.check, size: 16, color: Colors.white)
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Text(
                                    "${task.name}  🍅 ${task.harvests}/${task.goal}",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                      color: task.isCompleted ? Colors.grey.shade400 : kSoilDark,
                                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                                    ),
                                  ),
                                ),
                                if (isSelected && !task.isCompleted)
                                  Container(
                                    margin: const EdgeInsets.only(right: 8),
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: activeColor.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(Icons.track_changes, size: 14, color: activeColor),
                                        const SizedBox(width: 4),
                                        Text(
                                          "HEDEF",
                                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: activeColor),
                                        ),
                                      ],
                                    ),
                                  ),
                                IconButton(
                                  icon: Icon(Icons.delete_outline, color: Colors.red.shade300, size: 22),
                                  tooltip: t('delete_tooltip'),
                                  onPressed: () => _deleteTask(index),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickTimeChip(int minutes, Color color) {
    bool isSelected = workTimeInMinutes == minutes;
    return GestureDetector(
      onTap: () => _quickSetTime(minutes),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.5), width: 1),
          boxShadow: isSelected
              ? [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4))]
              : [],
        ),
        child: Text(
          "$minutes ${t('min')}",
          style: TextStyle(
            color: isSelected ? Colors.white : color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPrimaryButton({required String label, required VoidCallback onTap, required Color color}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 8))
          ],
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton({required IconData icon, required VoidCallback onTap, required Color color, String? tooltip}) {
    return Tooltip(
      message: tooltip ?? "",
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
            ],
          ),
          child: Icon(icon, color: color),
        ),
      ),
    );
  }
}

// --- YENİ MARKET SAYFASI ---
class MarketScreen extends StatefulWidget {
  final int walletBalance;
  final String languageCode;
  final Function(int) onPurchase;

  const MarketScreen({
    super.key,
    required this.walletBalance,
    required this.languageCode,
    required this.onPurchase,
  });

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  List<String> _ownedThemes = ['default'];
  String _currentTheme = 'default';

  @override
  void initState() {
    super.initState();
    _loadMarketData();
  }

  Future<void> _loadMarketData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _ownedThemes = prefs.getStringList('owned_themes') ?? ['default'];
      _currentTheme = prefs.getString('current_theme') ?? 'default';
    });
  }

  Future<void> _purchaseTheme(String themeKey, int cost) async {
    if (widget.walletBalance >= cost) {
      widget.onPurchase(cost);
      _ownedThemes.add(themeKey);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('owned_themes', _ownedThemes);

      setState(() {});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t('not_enough_money')), backgroundColor: Colors.red),
      );
    }
  }

  Future<void> _equipTheme(String themeKey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_theme', themeKey);

    // Global State'i Güncelle
    TomatodoApp.of(context)?.setTheme(themeKey);

    setState(() {
      _currentTheme = themeKey;
    });
  }

  String t(String key) => AppStrings.get(key, widget.languageCode);

  String _getThemeName(String key) {
    switch (key) {
      case 'ocean': return t('theme_ocean');
      case 'sunset': return t('theme_sunset');
      case 'lavender': return t('theme_lavender');
      case 'forest': return t('theme_forest');
      case 'dark_mode': return t('theme_dark');
      default: return t('theme_default');
    }
  }

  // Rütbeye göre indirimli fiyat hesaplanabilir (Şimdilik sabit 5)
  int _getPrice(String key) => 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t('market_title'), style: TextStyle(fontWeight: FontWeight.bold, color: kSoilDark)),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: kSoilDark,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: kTomatoRed.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: kTomatoRed.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Text("🍅 ", style: TextStyle(fontSize: 16)),
                Text(
                  "${widget.walletBalance}",
                  style: TextStyle(fontWeight: FontWeight.bold, color: kTomatoRed),
                ),
              ],
            ),
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kThemePackages.length,
        itemBuilder: (context, index) {
          String themeKey = kThemePackages.keys.elementAt(index);
          Map<String, Color> themeColors = kThemePackages[themeKey]!;
          bool isOwned = _ownedThemes.contains(themeKey);
          bool isEquipped = _currentTheme == themeKey;
          int price = _getPrice(themeKey);

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.grey.shade100, blurRadius: 10, offset: const Offset(0, 4))
              ],
              border: isEquipped ? Border.all(color: themeColors['primary']!, width: 2) : null,
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [themeColors['primary']!, themeColors['light']!],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: isEquipped ? const Icon(Icons.check, color: Colors.white) : null,
              ),
              title: Text(
                _getThemeName(themeKey),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: !isOwned
                  ? Text("5 🍅", style: TextStyle(color: kTomatoRed, fontWeight: FontWeight.bold))
                  : Text(t('owned'), style: TextStyle(color: Colors.grey, fontSize: 12)),
              trailing: ElevatedButton(
                onPressed: () {
                  if (isEquipped) return;
                  if (isOwned) {
                    _equipTheme(themeKey);
                  } else {
                    _purchaseTheme(themeKey, price);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isEquipped ? Colors.grey.shade300 : (isOwned ? themeColors['secondary'] : kTomatoRed),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  isEquipped ? t('equipped') : (isOwned ? t('ok') : t('buy')), // "KULLAN" veya "SATIN AL"
                  style: TextStyle(
                      color: isEquipped ? Colors.grey : Colors.white,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- İSTATİSTİK SAYFASI ---
class StatsScreen extends StatelessWidget {
  final int pomodoroCount;
  final int rottenCount;
  final int totalWorkMinutes;
  final String languageCode;

  const StatsScreen({
    super.key,
    required this.pomodoroCount,
    required this.rottenCount,
    required this.totalWorkMinutes,
    required this.languageCode,
  });

  String t(String key) => AppStrings.get(key, languageCode);

  String _getRankTitle(int count) {
    if (count < 5) return t('rank_1');
    if (count < 15) return t('rank_2');
    if (count < 30) return t('rank_3');
    if (count < 50) return t('rank_4');
    return t('rank_5');
  }

  double _getRankProgress(int count) {
    if (count < 5) return count / 5;
    if (count < 15) return (count - 5) / (15 - 5);
    if (count < 30) return (count - 15) / (30 - 15);
    if (count < 50) return (count - 30) / (50 - 30);
    return 1.0;
  }

  String _getNextRankTarget(int count) {
    if (count < 5) return "${t('rank_next')} ${5 - count} 🍅";
    if (count < 15) return "${t('rank_next')} ${15 - count} 🍅";
    if (count < 30) return "${t('rank_next')} ${30 - count} 🍅";
    if (count < 50) return "${t('rank_next')} ${50 - count} 🍅";
    return t('rank_max');
  }

  // YENİ: Akıllı Grid Yapıcı
  Widget _buildHarvestGrid(int count, Widget iconWidget, Color summaryColor) {
    if (count == 0) return const SizedBox();

    int displayCount = count > 5 ? 6 : count;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: displayCount,
      itemBuilder: (context, index) {
        if (count > 5 && index == 5) {
          return Container(
            decoration: BoxDecoration(
              color: summaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: summaryColor, width: 2),
            ),
            alignment: Alignment.center,
            child: Text(
              "+${count - 5}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: summaryColor,
              ),
            ),
          );
        }

        return Container(
          decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.grey.shade200, blurRadius: 4, offset: const Offset(0, 2))
              ]
          ),
          alignment: Alignment.center,
          child: iconWidget,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Tema renklerini al
    final appState = TomatodoApp.of(context);
    final primary = appState?.primaryColor ?? kTomatoRed;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(t('harvest_report'), style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: kSoilDark,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primary, primary.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: primary.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))
                    ]
                ),
                child: Column(
                  children: [
                    Text(t('rank_current'), style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14)),
                    const SizedBox(height: 5),
                    Text(
                      _getRankTitle(pomodoroCount),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: _getRankProgress(pomodoroCount),
                        backgroundColor: Colors.black.withOpacity(0.1),
                        valueColor: const AlwaysStoppedAnimation<Color>(kGold),
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _getNextRankTarget(pomodoroCount),
                      style: TextStyle(color: Colors.white, fontSize: 12, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                        t('total_harvest'),
                        "$pomodoroCount",
                        const Text("🍅", style: TextStyle(fontSize: 24))
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildStatCard(
                        t('rotten_harvest'),
                        "$rottenCount",
                        ColorFiltered(
                          colorFilter: const ColorFilter.mode(
                            Colors.brown,
                            BlendMode.modulate,
                          ),
                          child: const Text("🍅", style: TextStyle(fontSize: 24)),
                        )
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildStatCard(
                        t('total_time'),
                        "$totalWorkMinutes",
                        const Text("⏳", style: TextStyle(fontSize: 24))
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                t('your_basket'),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: kSoilDark),
              ),
              const SizedBox(height: 5),
              Text(
                t('basket_subtitle'),
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 10),

              pomodoroCount == 0
                  ? _buildEmptyState(t('empty_basket_stats'), Icons.spa_outlined)
                  : _buildHarvestGrid(
                  pomodoroCount,
                  const Text("🍅", style: TextStyle(fontSize: 22)),
                  kTomatoRed
              ),

              if (rottenCount > 0) ...[
                const SizedBox(height: 30),
                Text(
                  t('rotten_harvest'),
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: kSoilDark),
                ),
                Text(
                  t('rotten_subtitle') ?? "Yarım bırakılanlar",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                _buildHarvestGrid(
                    rottenCount,
                    ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        Colors.brown,
                        BlendMode.modulate,
                      ),
                      child: const Text("🍅", style: TextStyle(fontSize: 22)),
                    ),
                    Colors.brown
                ),
              ],

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: Colors.grey),
          const SizedBox(height: 10),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Widget iconWidget) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.grey.shade100, blurRadius: 10, offset: const Offset(0, 5))
          ]
      ),
      child: Column(
        children: [
          iconWidget,
          const SizedBox(height: 4),
          FittedBox(
            child: Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kSoilDark)),
          ),
          Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  final int currentWorkTime;
  final int currentBreakTime;
  final String languageCode;

  const SettingsScreen({
    super.key,
    required this.currentWorkTime,
    required this.currentBreakTime,
    required this.languageCode,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController workController;
  late TextEditingController breakController;
  late String _tempLanguage;

  @override
  void initState() {
    super.initState();
    workController = TextEditingController(text: widget.currentWorkTime.toString());
    breakController = TextEditingController(text: widget.currentBreakTime.toString());
    _tempLanguage = widget.languageCode;
  }

  String t(String key) => AppStrings.get(key, _tempLanguage);

  void _changeLanguage(String code) {
    setState(() {
      _tempLanguage = code;
    });
    TomatodoApp.of(context)?.setLanguage(code);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t('settings_title'), style: TextStyle(fontWeight: FontWeight.bold, color: kSoilDark)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: kSoilDark),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- DİL SEÇİMİ ---
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t('language'), style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildLangOption('tr', 'Türkçe', '🇹🇷'),
                        _buildLangOption('en', 'English', '🇬🇧'),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 25),

              _buildSettingField(t('grow_time'), workController),
              const SizedBox(height: 20),
              _buildSettingField(t('water_time'), breakController),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, {'work': int.tryParse(workController.text) ?? 25, 'break': int.tryParse(breakController.text) ?? 5});
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kSoilDark,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Text(t('save_settings'), style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLangOption(String code, String name, String flag) {
    bool isSelected = _tempLanguage == code;
    return GestureDetector(
      onTap: () => _changeLanguage(code),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isSelected ? kTomatoRed : Colors.transparent),
          boxShadow: isSelected ? [BoxShadow(color: Colors.black12, blurRadius: 5)] : [],
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 8),
            Text(name, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          ),
        ),
      ],
    );
  }
}