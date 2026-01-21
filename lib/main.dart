import 'package:flutter/material.dart';

// --- ЗАПУСК ПРИЛОЖЕНИЯ ---
void main() {
  runApp(const SmartdayApp());
}

class SmartdayApp extends StatelessWidget {
  const SmartdayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smartday',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FE),
      ),
      home: const MainScreen(),
    );
  }
}

// --- МОДЕЛИ ДАННЫХ ---
class Task {
  String name;
  String time;
  bool isDone;
  Color priorityColor;

  Task({
    required this.name,
    required this.time,
    this.isDone = false,
    this.priorityColor = Colors.grey,
  });
}

class Habit {
  final String title;
  final String category;
  final IconData icon;
  final int streak;
  final List<bool> weekProgress;
  final bool isCompletedToday;
  final double overallProgress; // Для аналитики (0.0 - 1.0)

  Habit({
    required this.title,
    required this.category,
    required this.icon,
    required this.streak,
    required this.weekProgress,
    this.isCompletedToday = false,
    this.overallProgress = 0.0,
  });
}

// --- ГЛАВНЫЙ ЭКРАН (НАВИГАЦИЯ) ---
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    const HomePage(),      // 1. Задачи
    const HabitsScreen(),  // 2. Привычки
    const AnalyticsScreen(), // 3. Аналитика (НОВОЕ!)
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages.elementAt(_selectedIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05), // Если ошибка: .withValues(alpha: 0.05)
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _onItemTapped,
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          destinations: const <NavigationDestination>[
            NavigationDestination(
              icon: Icon(Icons.check_circle_outline),
              selectedIcon: Icon(Icons.check_circle, color: Color(0xFF6C63FF)),
              label: 'Задачи',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_today_outlined),
              selectedIcon: Icon(Icons.calendar_today, color: Color(0xFF6C63FF)),
              label: 'Привычки',
            ),
            NavigationDestination(
              icon: Icon(Icons.show_chart),
              selectedIcon: Icon(Icons.show_chart, color: Color(0xFF6C63FF)),
              label: 'Аналитика',
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 1. ЭКРАН ЗАДАЧ (HOME)
// ==========================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Task> _tasks = [
    Task(name: "Утренняя планерка", time: "09:00", isDone: true, priorityColor: Colors.red),
    Task(name: "Подготовить презентацию", time: "10:30", isDone: true, priorityColor: Colors.red),
    Task(name: "Обед и прогулка", time: "13:00", isDone: false, priorityColor: Colors.amber),
    Task(name: "Звонок с клиентом", time: "15:00", isDone: false, priorityColor: Colors.red),
    Task(name: "Спортзал", time: "18:00", isDone: false, priorityColor: Colors.amber),
    Task(name: "Чтение книги", time: "20:00", isDone: false, priorityColor: Colors.green),
  ];

  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  @override
  Widget build(BuildContext context) {
    int completedCount = _tasks.where((t) => t.isDone).length;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderSection(completedCount),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildQuickActionBtn(Icons.check_circle_outline, "Привычки"),
                  const SizedBox(width: 12),
                  _buildQuickActionBtn(Icons.show_chart_rounded, "Аналитика"),
                  const SizedBox(width: 12),
                  _buildQuickActionBtn(Icons.calendar_month_outlined, "Календарь"),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Задачи на сегодня", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                  ElevatedButton.icon(
                    onPressed: () {}, 
                    icon: const Icon(Icons.add, size: 18, color: Colors.white),
                    label: const Text("Добавить", style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D5BD0),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10),
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                return _buildTaskCard(_tasks[index], index);
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection(int completedCount) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4A4E9E), Color(0xFF8E44AD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("SMARTDAY", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20, letterSpacing: 1)),
                  const SizedBox(height: 4),
                  Text("Вторник, 20 Января", style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14)),
                ],
              ),
              IconButton(icon: const Icon(Icons.notifications_none_rounded, color: Colors.white), onPressed: () {})
            ],
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Прогресс дня", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text("$completedCount/6", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 15),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: 2 / 6,
                    minHeight: 8,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.black87),
                  ),
                ),
                const SizedBox(height: 10),
                Align(alignment: Alignment.centerLeft, child: Text("Осталось 4 задач", style: TextStyle(color: Colors.grey.shade600, fontSize: 13))),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildQuickActionBtn(IconData icon, String label) {
    return Expanded(
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black54),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(Task task, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: ListTile(
        onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (c) => DetailsScreen(task: task)));
        },
        leading: GestureDetector(
          onTap: () => _toggleTask(index),
          child: Container(
            width: 24, height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: task.isDone ? Colors.green : Colors.grey.shade400, width: 2),
              color: task.isDone ? Colors.green.withOpacity(0.1) : Colors.transparent,
            ),
            child: task.isDone ? const Icon(Icons.check, size: 16, color: Colors.green) : null,
          ),
        ),
        title: Text(task.name, style: TextStyle(decoration: task.isDone ? TextDecoration.lineThrough : null, color: task.isDone ? Colors.grey : Colors.black87)),
        subtitle: Text(task.time),
        trailing: Container(width: 8, height: 8, decoration: BoxDecoration(color: task.priorityColor, shape: BoxShape.circle)),
      ),
    );
  }
}

// ==========================================
// 2. ЭКРАН ПРИВЫЧЕК (HABITS)
// ==========================================
class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  final List<Habit> _habits = [
    Habit(title: "Утренняя зарядка", category: "Здоровье", icon: Icons.directions_run, streak: 12, weekProgress: [true, true, true, true, true, true, true], isCompletedToday: true),
    Habit(title: "Чтение 30 минут", category: "Саморазвитие", icon: Icons.menu_book_rounded, streak: 8, weekProgress: [true, true, false, true, true, true, false], isCompletedToday: true),
    Habit(title: "Медитация", category: "Здоровье", icon: Icons.self_improvement, streak: 5, weekProgress: [true, true, true, true, true, false, false], isCompletedToday: false),
    Habit(title: "Выпить 2л воды", category: "Здоровье", icon: Icons.water_drop, streak: 15, weekProgress: [true, true, true, true, true, true, false], isCompletedToday: false),
    Habit(title: "Изучение языка", category: "Саморазвитие", icon: Icons.language, streak: 3, weekProgress: [false, true, true, true, false, false, false], isCompletedToday: false),
  ];

  @override
  Widget build(BuildContext context) {
    int completedCount = _habits.where((h) => h.isCompletedToday).length;
    int totalCount = _habits.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(completedCount, totalCount),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(child: _buildStatCard("Лучшая серия", "15 дней", Icons.local_fire_department, Colors.orange, const Color(0xFFFFF3E0))),
                  const SizedBox(width: 15),
                  Expanded(child: _buildStatCard("Всего привычек", "$totalCount", Icons.show_chart, const Color(0xFF6C63FF), const Color(0xFFE8EAF6))),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text("Мои привычки", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            const SizedBox(height: 10),
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _habits.length,
              itemBuilder: (context, index) => _buildHabitCard(_habits[index]),
            ),
             const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(int done, int total) {
    return Stack(
      children: [
        Container(
          height: 220,
          width: double.infinity,
          padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.arrow_back, color: Colors.white),
              const Text("Трекер привычек", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              const Icon(Icons.add, color: Colors.white),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 120, left: 20, right: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))]),
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Выполнено сегодня"), Text("$done/$total", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))]),
              const SizedBox(height: 15),
              LinearProgressIndicator(value: total == 0 ? 0 : done / total, minHeight: 12, backgroundColor: Colors.grey.shade200, valueColor: const AlwaysStoppedAnimation<Color>(Colors.green), borderRadius: BorderRadius.circular(10)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color iconColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(16)),
      child: Row(children: [Icon(icon, color: iconColor, size: 24), const SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 10)), Text(value, style: TextStyle(color: iconColor, fontSize: 16, fontWeight: FontWeight.bold))])]),
    );
  }

  Widget _buildHabitCard(Habit habit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(children: [
        Row(children: [Icon(habit.icon, color: Colors.green), const SizedBox(width: 15), Expanded(child: Text(habit.title, style: const TextStyle(fontWeight: FontWeight.bold))), const Icon(Icons.local_fire_department, color: Colors.orange, size: 18), Text("${habit.streak}")]),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: List.generate(7, (i) => Container(width: 30, height: 30, decoration: BoxDecoration(color: habit.weekProgress[i] ? Colors.green : Colors.grey.shade200, borderRadius: BorderRadius.circular(6))))),
      ]),
    );
  }
}

// ==========================================
// 3. ЭКРАН АНАЛИТИКИ (ANALYTICS) - НОВОЕ!
// ==========================================
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Данные для примера
    final List<Habit> habits = [
      Habit(title: "Утренняя зарядка", category: "", icon: Icons.directions_run, streak: 0, weekProgress: [], overallProgress: 1.0),
      Habit(title: "Чтение 30 минут", category: "", icon: Icons.menu_book_rounded, streak: 0, weekProgress: [], overallProgress: 0.86),
      Habit(title: "Медитация", category: "", icon: Icons.self_improvement, streak: 0, weekProgress: [], overallProgress: 0.71),
      Habit(title: "Выпить 2л воды", category: "", icon: Icons.water_drop, streak: 0, weekProgress: [], overallProgress: 1.0),
      Habit(title: "Изучение языка", category: "", icon: Icons.language, streak: 0, weekProgress: [], overallProgress: 0.57),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. ШАПКА
            _buildHeader(context),
            
            const SizedBox(height: 20),

            // 2. СЕТКА КАРТОЧЕК (2x2)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _buildInfoCard("Продуктивность", "84%", "+5% к прошлой неделе", Icons.show_chart, Colors.blue)),
                      const SizedBox(width: 15),
                      Expanded(child: _buildInfoCard("Выполнено задач", "43", "из 51 запланированных", Icons.check_circle_outline, Colors.green)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(child: _buildInfoCard("Текущая серия", "12", "дней подряд", Icons.local_fire_department, Colors.orange)),
                      const SizedBox(width: 15),
                      Expanded(child: _buildInfoCard("Привычки", "5", "активных привычек", Icons.emoji_events_outlined, Colors.purple)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 3. ГРАФИК (Столбики)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text("Активность за неделю", style: TextStyle(color: Colors.grey.shade800, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 15),
            _buildBarChart(),

            const SizedBox(height: 30),

            // 4. ПРОГРЕСС ПРИВЫЧЕК (Список)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Прогресс привычек", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  ...habits.map((h) => _buildHabitProgressRow(h)),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 5. ИНСАЙТЫ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.lightbulb_outline, color: Colors.amber),
                      SizedBox(width: 8),
                      Text("Инсайты", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text("Отличная работа! Ваша продуктивность выросла на 5% по сравнению с прошлой неделей.", style: TextStyle(color: Colors.grey.shade600, height: 1.5)),
                  const SizedBox(height: 10),
                  Text("Серия 12 дней! Вы выполняете задачи 12 дней подряд. Так держать!", style: TextStyle(color: Colors.grey.shade600, height: 1.5)),
                   const SizedBox(height: 10),
                  Text("Совет: Постарайтесь улучшить выполнение привычки \"Изучение языка\" - сейчас всего 57%.", style: TextStyle(color: Colors.grey.shade600, height: 1.5)),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2D5BD0), Color(0xFF6C63FF)], // Сине-фиолетовый градиент
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(onPressed: (){}, icon: const Icon(Icons.arrow_back, color: Colors.white)),
              const Expanded(child: Center(child: Text("Аналитика продуктивности", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)))),
              const SizedBox(width: 48), // Для центровки
            ],
          ),
          const SizedBox(height: 20),
          // Переключатель Неделя/Месяц/Год
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Expanded(child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                  child: const Center(child: Text("Неделя", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2D5BD0))))
                )),
                const Expanded(child: Center(child: Text("Месяц", style: TextStyle(color: Colors.white)))),
                const Expanded(child: Center(child: Text("Год", style: TextStyle(color: Colors.white)))),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String mainValue, String subValue, IconData icon, Color color) {
    return Container(
      height: 140, // Фиксированная высота для выравнивания
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 8),
              Expanded(child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.grey.shade700))),
            ],
          ),
          Text(mainValue, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: color)),
          Text(subValue, style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    // Простой самодельный график
    final data = [0.4, 0.3, 0.6, 0.5, 0.4, 0.35, 0.2]; // Высота от 0.0 до 1.0
    final days = ["Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Вс"];

    return Container(
      height: 150,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(7, (index) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 30,
                height: 100 * data[index], // Высота столбика
                decoration: BoxDecoration(
                  color: const Color(0xFF4FA4F4).withOpacity(index == 2 ? 1.0 : 0.6), // Выделяем "Среду" как на скрине
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                ),
              ),
              const SizedBox(height: 8),
              Text(days[index], style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHabitProgressRow(Habit habit) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(habit.icon, size: 20, color: Colors.black87),
              const SizedBox(width: 10),
              Expanded(child: Text(habit.title, style: const TextStyle(fontWeight: FontWeight.w500))),
              Text("${(habit.overallProgress * 100).toInt()}%", style: TextStyle(fontWeight: FontWeight.bold, color: _getColorForProgress(habit.overallProgress))),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: habit.overallProgress,
              minHeight: 6,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.black87),
            ),
          )
        ],
      ),
    );
  }

  Color _getColorForProgress(double value) {
    if (value >= 1.0) return Colors.green;
    if (value >= 0.7) return Colors.green.shade700;
    if (value >= 0.5) return Colors.orange;
    return Colors.red;
  }
}

class DetailsScreen extends StatelessWidget {
  final Task task;
  const DetailsScreen({super.key, required this.task});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(task.name)), body: const Center(child: Text("Детали...")));
}