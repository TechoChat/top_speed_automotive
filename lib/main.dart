import 'package:flutter/material.dart';

void main() {
  runApp(const TopSpeedApp());
}

const orange = Color(0xFFF36B21);
const background = Color(0xFFF5F6F8);
const sidebarColor = Color(0xFF151719);
const ink = Color(0xFF202328);
const muted = Color(0xFF858B95);

class TopSpeedApp extends StatelessWidget {
  const TopSpeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Top Speed Workshop OS',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(seedColor: orange),
        fontFamily: 'Roboto',
      ),
      home: const WorkshopShell(),
    );
  }
}

class WorkshopShell extends StatefulWidget {
  const WorkshopShell({super.key});

  @override
  State<WorkshopShell> createState() => _WorkshopShellState();
}

class _WorkshopShellState extends State<WorkshopShell> {
  int selectedIndex = 0;

  final pages = const [
    'Overview',
    'Customers',
    'Appointments',
    'Job Cards',
    'Inventory',
    'Suppliers',
    'Pricing',
    'Reports',
  ];

  final icons = const [
    Icons.dashboard_rounded,
    Icons.people_alt_outlined,
    Icons.calendar_month_outlined,
    Icons.build_outlined,
    Icons.inventory_2_outlined,
    Icons.local_shipping_outlined,
    Icons.price_change_outlined,
    Icons.bar_chart_rounded,
  ];

  
@override
Widget build(BuildContext context) {
  final screenWidth = MediaQuery.sizeOf(context).width;
  final compact = screenWidth < 800;

  return Scaffold(
    drawer: compact
        ? Drawer(
            backgroundColor: sidebarColor,
            child: _sidebar(),
          )
        : null,
    body: SafeArea(
      child: Row(
        children: [
          if (!compact)
            SizedBox(
              width: 250,
              child: _sidebar(),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _topbar(compact),
                Expanded(
                  child: IndexedStack(
                    index: selectedIndex,
                    children: const [
                      OverviewPage(),
                      CustomersPage(),
                      AppointmentsPage(),
                      JobsPage(),
                      InventoryPage(),
                      SuppliersPage(),
                      PricingPage(),
                      ReportsPage(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

  Widget _sidebar() {
    return Container(
      color: sidebarColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 27, 15, 30),
            child: Row(
              children: [
                Container(
                  width: 39,
                  height: 39,
                  decoration: BoxDecoration(
                    color: orange,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Center(
                    child: Text(
                      'TS',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 11),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TOP SPEED',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'WORKSHOP OS',
                      style: TextStyle(
                        color: orange,
                        fontSize: 9,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(22, 0, 0, 12),
            child: Text(
              'WORKSPACE',
              style: TextStyle(
                color: Color(0xFF777D84),
                fontSize: 10,
                letterSpacing: 1.7,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...List.generate(8, (i) {
            final active = selectedIndex == i;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: InkWell(
                onTap: () {
                  setState(() => selectedIndex = i);
                  if (MediaQuery.of(context).size.width < 800) {
                    Navigator.pop(context);
                  }
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? orange.withValues(alpha: .16)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: active
                        ? const Border(
                            left: BorderSide(color: orange, width: 3),
                          )
                        : null,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        icons[i],
                        size: 19,
                        color: active ? orange : const Color(0xFFA5A9AE),
                      ),
                      const SizedBox(width: 13),
                      Text(
                        pages[i],
                        style: TextStyle(
                          color: active
                              ? Colors.white
                              : const Color(0xFFB8BCC2),
                          fontSize: 13,
                          fontWeight: active
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                      if (i == 3) ...[const Spacer(), _countBadge('8')],
                    ],
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: const Color(0xFF25282B),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              children: [
                Icon(Icons.help_outline, color: orange, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Need assistance?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Workshop support',
                        style: TextStyle(color: muted, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(23, 0, 0, 20),
            child: Text(
              'VERSION 1.0.0 · DEMO',
              style: TextStyle(color: Color(0xFF656A70), fontSize: 9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _countBadge(String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: orange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        value,
        style: const TextStyle(color: Colors.white, fontSize: 10),
      ),
    );
  }

  Widget _topbar(bool compact) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 25),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE9EAED))),
      ),
      child: Row(
        children: [
          if (compact)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pages[selectedIndex],
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: ink,
                    fontSize: 17,
                  ),
                ),
                const Text(
                  'Top Speed Automotive / Workshop',
                  style: TextStyle(color: muted, fontSize: 10),
                ),
              ],
            ),
          ),
          if (!compact)
            Container(
              width: 230,
              height: 37,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(7),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search anything...',
                  hintStyle: TextStyle(fontSize: 11),
                  prefixIcon: Icon(Icons.search, size: 17),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(top: 10),
                ),
              ),
            ),
          const SizedBox(width: 14),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: ink),
          ),
          const SizedBox(width: 9),
          Container(
            width: 37,
            height: 37,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE9DC),
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Center(
              child: Text(
                'HP',
                style: TextStyle(
                  color: orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          if (!compact) ...[
            const SizedBox(width: 9),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Workshop Admin',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Administrator',
                  style: TextStyle(fontSize: 9, color: muted),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ---------- SHARED WIDGETS ----------

class PageContent extends StatelessWidget {
  final Widget child;
  const PageContent({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1450),
          child: child,
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? action;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: ink,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: muted),
              ),
            ],
          ),
        ),
        if (action != null)
          ElevatedButton.icon(
            onPressed: onAction,
            icon: const Icon(Icons.add, size: 16),
            label: Text(action!),
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
            ),
          ),
      ],
    );
  }
}

class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final IconData icon;
  final Color color;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.change,
    required this.icon,
    this.color = orange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: muted, fontSize: 11),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .11),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 19),
              ),
            ],
          ),
          const SizedBox(height: 17),
          Text(
            value,
            style: const TextStyle(
              color: ink,
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            change,
            style: const TextStyle(
              color: Color(0xFF29976A),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(10),
  border: Border.all(color: const Color(0xFFE9EAED)),
);

class Panel extends StatelessWidget {
  final String title;
  final Widget child;
  final String? trailing;

  const Panel({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: ink,
                    ),
                  ),
                ),
                if (trailing != null)
                  Text(
                    trailing!,
                    style: const TextStyle(
                      color: orange,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFEDEEF0)),
          Padding(padding: const EdgeInsets.all(17), child: child),
        ],
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String text;
  final Color color;

  const StatusChip(this.text, {super.key, this.color = orange});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ---------- OVERVIEW ----------

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Good morning, Harpal',
            subtitle: 'Here is what is happening at your workshop today.',
          ),
          const SizedBox(height: 25),
          LayoutBuilder(
            builder: (context, c) {
              final count = c.maxWidth > 950
                  ? 4
                  : c.maxWidth > 330
                  ? 2
                  : 1;

              final ratio = c.maxWidth < 400
                  ? 1.08
                  : c.maxWidth < 550
                  ? 1.40
                  : 1.65;

              return GridView.count(
                crossAxisCount: count,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: ratio,
                children: const [
                  MetricCard(
                    title: 'Monthly Revenue',
                    value: '\$38,450',
                    change: '↑ 12.8% vs last month',
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                  MetricCard(
                    title: 'Active Customers',
                    value: '286',
                    change: '↑ 18 new this month',
                    icon: Icons.people_outline,
                    color: Color(0xFF4285C5),
                  ),
                  MetricCard(
                    title: 'Appointments',
                    value: '42',
                    change: '8 scheduled today',
                    icon: Icons.calendar_month_outlined,
                    color: Color(0xFF8A63C7),
                  ),
                  MetricCard(
                    title: 'Jobs In Progress',
                    value: '08',
                    change: '3 awaiting approval',
                    icon: Icons.car_repair,
                    color: Color(0xFFE3A23B),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth > 850;
              final chart = const RevenueChart();
              final activity = const WorkshopActivity();
              return wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: chart),
                        const SizedBox(width: 17),
                        Expanded(flex: 2, child: activity),
                      ],
                    )
                  : Column(
                      children: [chart, const SizedBox(height: 17), activity],
                    );
            },
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth > 800;
              final appointments = const AppointmentsPanel();
              final jobs = const ActiveJobsPanel();
              return wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: appointments),
                        const SizedBox(width: 17),
                        Expanded(flex: 2, child: jobs),
                      ],
                    )
                  : Column(
                      children: [
                        appointments,
                        const SizedBox(height: 17),
                        jobs,
                      ],
                    );
            },
          ),
          const SizedBox(height: 20),
          const LowStockPanel(),
          const SizedBox(height: 25),
          const Center(
            child: Text(
              'DEMO DATA · TOP SPEED AUTOMOTIVE WORKSHOP OS',
              style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1),
            ),
          ),
        ],
      ),
    );
  }
}

class RevenueChart extends StatelessWidget {
  const RevenueChart({super.key});

  @override
  Widget build(BuildContext context) {
    final values = [
      42.0,
      55.0,
      48.0,
      69.0,
      60.0,
      82.0,
      75.0,
      95.0,
      70.0,
      88.0,
      78.0,
      100.0,
    ];
    return Panel(
      title: 'Revenue Overview',
      trailing: 'LAST 12 MONTHS',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '\$38,450',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
          ),
          const Text(
            'Illustrative monthly performance',
            style: TextStyle(color: muted, fontSize: 10),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 155,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(values.length, (i) {
                final months = [
                  'J',
                  'F',
                  'M',
                  'A',
                  'M',
                  'J',
                  'J',
                  'A',
                  'S',
                  'O',
                  'N',
                  'D',
                ];
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              heightFactor: values[i] / 100,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: i == 11
                                      ? orange
                                      : const Color(0xFFF5B28F),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          months[i],
                          style: const TextStyle(fontSize: 9, color: muted),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class WorkshopActivity extends StatelessWidget {
  const WorkshopActivity({super.key});

  final activities = const [
    (
      'New appointment received',
      'Toyota Corolla · 10:30 AM',
      Icons.calendar_today,
    ),
    ('Job card updated', 'BMW 3 Series · In progress', Icons.build),
    ('Quote awaiting approval', 'Mazda CX-5 · \$680.00', Icons.description),
    ('Stock running low', 'Oil Filter · 3 units left', Icons.inventory),
  ];

  @override
  Widget build(BuildContext context) {
    return Panel(
      title: 'Workshop Activity',
      trailing: 'VIEW ALL',
      child: Column(
        children: activities.map((a) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 19),
            child: Row(
              children: [
                Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEEE5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(a.$3, color: orange, size: 17),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        a.$1,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        a.$2,
                        style: const TextStyle(fontSize: 9, color: muted),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: muted, size: 17),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class AppointmentsPanel extends StatelessWidget {
  const AppointmentsPanel({super.key});

  final items = const [
    (
      'James Wilson',
      'Toyota Corolla',
      '09:00 AM',
      'Logbook Service',
      'Confirmed',
    ),
    (
      'Sarah Mitchell',
      'Mazda CX-5',
      '10:30 AM',
      'Brake Inspection',
      'In Progress',
    ),
    (
      'David Brown',
      'Ford Ranger',
      '01:00 PM',
      'Engine Diagnostics',
      'Confirmed',
    ),
    (
      'Oliver Smith',
      'Hyundai i30',
      '02:30 PM',
      'Battery Replacement',
      'Pending',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Panel(
      title: "Today's Appointments",
      trailing: 'VIEW CALENDAR',
      child: Column(
        children: items.map((a) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                SizedBox(
                  width: 65,
                  child: Text(
                    a.$3,
                    style: const TextStyle(
                      fontSize: 10,
                      color: ink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        a.$1,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${a.$2} · ${a.$4}',
                        style: const TextStyle(color: muted, fontSize: 9),
                      ),
                    ],
                  ),
                ),
                StatusChip(
                  a.$5,
                  color: a.$5 == 'Confirmed'
                      ? Colors.green
                      : a.$5 == 'In Progress'
                      ? orange
                      : Colors.blue,
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class ActiveJobsPanel extends StatelessWidget {
  const ActiveJobsPanel({super.key});

  final jobs = const [
    ('#JOB-1042', 'Toyota Corolla', 'James Wilson', '75%'),
    ('#JOB-1043', 'Mazda CX-5', 'Sarah Mitchell', '45%'),
    ('#JOB-1044', 'BMW 320i', 'Daniel Taylor', '25%'),
  ];

  @override
  Widget build(BuildContext context) {
    return Panel(
      title: 'Active Job Cards',
      trailing: 'ALL JOBS',
      child: Column(
        children: jobs.map((job) {
          final progress = double.parse(job.$4.replaceAll('%', '')) / 100;
          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        job.$1,
                        style: const TextStyle(
                          color: orange,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      job.$4,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  '${job.$2} · ${job.$3}',
                  style: const TextStyle(fontSize: 10, color: muted),
                ),
                const SizedBox(height: 9),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFEDEEF0),
                    color: orange,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class LowStockPanel extends StatelessWidget {
  const LowStockPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Panel(
      title: 'Inventory Alerts',
      trailing: 'VIEW INVENTORY',
      child: const Column(
        children: [
          StockRow('Engine Oil 5W-30', '3 units', 'Low stock'),
          StockRow('Oil Filter - OF102', '2 units', 'Critical'),
          StockRow('Brake Pads - BP204', '4 units', 'Low stock'),
          StockRow('Air Filter - AF301', '1 unit', 'Critical'),
        ],
      ),
    );
  }
}

class StockRow extends StatelessWidget {
  final String name;
  final String quantity;
  final String status;
  const StockRow(this.name, this.quantity, this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const Icon(Icons.inventory_2_outlined, color: orange, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
          Text(quantity, style: const TextStyle(fontSize: 10, color: muted)),
          const SizedBox(width: 12),
          StatusChip(status, color: status == 'Critical' ? Colors.red : orange),
        ],
      ),
    );
  }
}

// ---------- DATA MODULES ----------

class Customer {
  String id;
  String name;
  String phone;
  String email;
  String vehicle;

  Customer({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.vehicle,
  });
}

class CustomersPage extends StatefulWidget {
  const CustomersPage({super.key});

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  final TextEditingController searchController = TextEditingController();
  String? validateAustralianPhone(String phone) {
    // Remove spaces, hyphens and brackets.
    final cleaned = phone.replaceAll(RegExp(r'[\s\-()]'), '');

    // Australian mobile and landline numbers.
    final pattern = RegExp(r'^(?:\+61|0)[2-478]\d{8}$');

    if (!pattern.hasMatch(cleaned)) {
      return 'Enter a valid Australian phone number.';
    }

    return null;
  }

  final List<Customer> customers = [
    Customer(
      id: 'CUST-001',
      name: 'James Wilson',
      phone: '0412 345 678',
      email: 'james@email.com',
      vehicle: 'Toyota Corolla',
    ),
    Customer(
      id: 'CUST-002',
      name: 'Sarah Mitchell',
      phone: '0423 456 789',
      email: 'sarah@email.com',
      vehicle: 'Mazda CX-5',
    ),
    Customer(
      id: 'CUST-003',
      name: 'David Brown',
      phone: '0434 567 890',
      email: 'david@email.com',
      vehicle: 'Ford Ranger',
    ),
    Customer(
      id: 'CUST-004',
      name: 'Oliver Smith',
      phone: '0445 678 901',
      email: 'oliver@email.com',
      vehicle: 'Hyundai i30',
    ),
    Customer(
      id: 'CUST-005',
      name: 'Emma Johnson',
      phone: '0456 789 012',
      email: 'emma@email.com',
      vehicle: 'Honda Civic',
    ),
    Customer(
      id: 'CUST-006',
      name: 'Daniel Taylor',
      phone: '0467 890 123',
      email: 'daniel@email.com',
      vehicle: 'BMW 320i',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Customer> get filteredCustomers {
    final query = searchController.text.toLowerCase().trim();

    if (query.isEmpty) return customers;

    return customers.where((customer) {
      return [
        customer.id,
        customer.name,
        customer.phone,
        customer.email,
        customer.vehicle,
      ].any((value) => value.toLowerCase().contains(query));
    }).toList();
  }

  Future<void> showCustomerDialog({Customer? customer}) async {
    final isEditing = customer != null;

    final nameController = TextEditingController(text: customer?.name ?? '');
    final phoneController = TextEditingController(text: customer?.phone ?? '');
    final emailController = TextEditingController(text: customer?.email ?? '');
    final vehicleController = TextEditingController(
      text: customer?.vehicle ?? '',
    );

    String? validationError;

    final result = await showDialog<Customer>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              title: Text(
                isEditing ? 'Edit Customer' : 'Add New Customer',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 19,
                  color: ink,
                ),
              ),
              content: SizedBox(
                width: 430,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _customerField(
                        nameController,
                        'Customer Name',
                        Icons.person_outline,
                      ),
                      _customerField(
                        phoneController,
                        'Phone Number',
                        Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                      _customerField(
                        emailController,
                        'Email Address',
                        Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      _customerField(
                        vehicleController,
                        'Vehicle Make & Model',
                        Icons.directions_car_outlined,
                      ),
                      if (validationError != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            validationError!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  onPressed: () {
                    final name = nameController.text.trim();
                    final phone = phoneController.text.trim();
                    final email = emailController.text.trim();
                    final vehicle = vehicleController.text.trim();

                    if (name.isEmpty ||
                        phone.isEmpty ||
                        email.isEmpty ||
                        vehicle.isEmpty) {
                      setDialogState(() {
                        validationError = 'Please complete all fields.';
                      });
                      return;
                    }

                    final phoneError = validateAustralianPhone(phone);

                    if (phoneError != null) {
                      setDialogState(() {
                        validationError = phoneError;
                      });
                      return;
                    }

                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email)) {
                      setDialogState(() {
                        validationError = 'Please enter a valid email address.';
                      });
                      return;
                    }

                    Navigator.pop(
                      dialogContext,
                      Customer(
                        id: customer?.id ?? '',
                        name: name,
                        phone: phone,
                        email: email,
                        vehicle: vehicle,
                      ),
                    );
                  },
                  child: Text(isEditing ? 'Save Changes' : 'Add Customer'),
                ),
              ],
            );
          },
        );
      },
    );

    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    vehicleController.dispose();

    if (result == null || !mounted) return;

    setState(() {
      if (isEditing) {
        customer!
          ..name = result.name
          ..phone = result.phone
          ..email = result.email
          ..vehicle = result.vehicle;
      } else {
        final nextId = customers.length + 1;

        customers.insert(
          0,
          Customer(
            id: 'CUST-${nextId.toString().padLeft(3, '0')}',
            name: result.name,
            phone: result.phone,
            email: result.email,
            vehicle: result.vehicle,
          ),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing
              ? 'Customer updated successfully.'
              : 'Customer added successfully.',
        ),
        backgroundColor: Colors.green.shade700,
      ),
    );
  }

  Widget _customerField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: label == 'Phone Number' ? '04XX XXX XXX' : null,
          prefixIcon: Icon(icon, size: 19),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: const EdgeInsets.all(13),
        ),
      ),
    );
  }

  Future<void> deleteCustomer(Customer customer) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Customer?'),
        content: Text('Are you sure you want to delete ${customer.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      setState(() => customers.remove(customer));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Customer deleted successfully.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = filteredCustomers;

    return PageContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Customer Management',
            subtitle: 'Manage customer profiles and registered vehicles.',
            action: 'Add Customer',
            onAction: () => showCustomerDialog(),
          ),
          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 500;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _customerSummary(
                    'Total Customers',
                    '${customers.length}',
                    Icons.people_outline,
                    orange,
                  ),
                  _customerSummary(
                    'Showing Results',
                    '${visible.length}',
                    Icons.search,
                    const Color(0xFF4285C5),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: _cardDecoration(),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search by name, phone, email or vehicle...',
                hintStyle: const TextStyle(fontSize: 12, color: muted),
                prefixIcon: const Icon(Icons.search, size: 19),
                suffixIcon: searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close, size: 17),
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                      ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Container(
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(18),
                  child: Text(
                    'Customer Directory',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                ),
                const Divider(height: 1),
                if (visible.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(35),
                    child: Center(
                      child: Text(
                        'No customers found.',
                        style: TextStyle(color: muted),
                      ),
                    ),
                  )
                else
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor: WidgetStateProperty.all(
                        const Color(0xFFF8F9FA),
                      ),
                      columnSpacing: 30,
                      horizontalMargin: 18,
                      columns: const [
                        DataColumn(label: Text('CUSTOMER ID')),
                        DataColumn(label: Text('CUSTOMER')),
                        DataColumn(label: Text('PHONE')),
                        DataColumn(label: Text('VEHICLE')),
                        DataColumn(label: Text('EMAIL')),
                        DataColumn(label: Text('ACTIONS')),
                      ],
                      rows: visible.map((customer) {
                        return DataRow(
                          cells: [
                            DataCell(Text(customer.id)),
                            DataCell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CircleAvatar(
                                    radius: 15,
                                    backgroundColor: const Color(0xFFFFE9DC),
                                    child: Text(
                                      customer.name[0].toUpperCase(),
                                      style: const TextStyle(
                                        color: orange,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 9),
                                  Text(customer.name),
                                ],
                              ),
                            ),
                            DataCell(Text(customer.phone)),
                            DataCell(Text(customer.vehicle)),
                            DataCell(Text(customer.email)),
                            DataCell(
                              Row(
                                children: [
                                  IconButton(
                                    tooltip: 'Edit customer',
                                    onPressed: () =>
                                        showCustomerDialog(customer: customer),
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                      size: 18,
                                      color: orange,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete customer',
                                    onPressed: () => deleteCustomer(customer),
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      size: 18,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text(
                    'Showing ${visible.length} of ${customers.length} customers · Demo data',
                    style: const TextStyle(fontSize: 10, color: muted),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _customerSummary(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(15),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(title, style: const TextStyle(fontSize: 10, color: muted)),
            ],
          ),
        ],
      ),
    );
  }
}

class WorkshopAppointment {
  String id;
  String customer;
  String phone;
  String vehicle;
  String service;
  DateTime date;
  String time;
  String status;
  String notes;

  WorkshopAppointment({
    required this.id,
    required this.customer,
    required this.phone,
    required this.vehicle,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
    this.notes = '',
  });
}

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  final searchController = TextEditingController();

  final List<String> services = [
    'Logbook Servicing',
    'Engine Diagnostics',
    'Brake Inspection',
    'Tyre & Wheel Service',
    'Transmission Service',
    'Battery Replacement',
    'Oil & Filter Change',
    'General Inspection',
    'Other',
  ];

  final List<String> statuses = [
    'Pending',
    'Confirmed',
    'In Progress',
    'Completed',
    'Cancelled',
  ];

  final List<String> times = [
    '08:00 AM',
    '08:30 AM',
    '09:00 AM',
    '09:30 AM',
    '10:00 AM',
    '10:30 AM',
    '11:00 AM',
    '11:30 AM',
    '12:00 PM',
    '12:30 PM',
    '01:00 PM',
    '01:30 PM',
    '02:00 PM',
    '02:30 PM',
    '03:00 PM',
    '03:30 PM',
    '04:00 PM',
  ];

  late final List<WorkshopAppointment> appointments = [
    WorkshopAppointment(
      id: 'APT-1001',
      customer: 'James Wilson',
      phone: '0412 345 678',
      vehicle: 'Toyota Corolla',
      service: 'Logbook Servicing',
      date: DateTime(2026, 12, 14),
      time: '09:00 AM',
      status: 'Confirmed',
    ),
    WorkshopAppointment(
      id: 'APT-1002',
      customer: 'Sarah Mitchell',
      phone: '0423 456 789',
      vehicle: 'Mazda CX-5',
      service: 'Brake Inspection',
      date: DateTime(2026, 12, 14),
      time: '10:30 AM',
      status: 'In Progress',
    ),
    WorkshopAppointment(
      id: 'APT-1003',
      customer: 'David Brown',
      phone: '0434 567 890',
      vehicle: 'Ford Ranger',
      service: 'Engine Diagnostics',
      date: DateTime(2026, 12, 14),
      time: '01:00 PM',
      status: 'Confirmed',
    ),
    WorkshopAppointment(
      id: 'APT-1004',
      customer: 'Oliver Smith',
      phone: '0445 678 901',
      vehicle: 'Hyundai i30',
      service: 'Battery Replacement',
      date: DateTime(2026, 12, 14),
      time: '02:30 PM',
      status: 'Pending',
    ),
    WorkshopAppointment(
      id: 'APT-1005',
      customer: 'Emma Johnson',
      phone: '0456 789 012',
      vehicle: 'Honda Civic',
      service: 'Oil & Filter Change',
      date: DateTime(2026, 12, 15),
      time: '09:30 AM',
      status: 'Confirmed',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  List<WorkshopAppointment> get filteredAppointments {
    final query = searchController.text.toLowerCase().trim();

    if (query.isEmpty) return appointments;

    return appointments.where((a) {
      return [
        a.id,
        a.customer,
        a.phone,
        a.vehicle,
        a.service,
        a.status,
        formatDate(a.date),
      ].any((value) => value.toLowerCase().contains(query));
    }).toList();
  }

  Future<void> showAppointmentDialog({WorkshopAppointment? appointment}) async {
    final editing = appointment != null;

    final customerController = TextEditingController(
      text: appointment?.customer ?? '',
    );
    final phoneController = TextEditingController(
      text: appointment?.phone ?? '',
    );
    final vehicleController = TextEditingController(
      text: appointment?.vehicle ?? '',
    );
    final notesController = TextEditingController(
      text: appointment?.notes ?? '',
    );

    String selectedService = appointment?.service ?? services.first;
    String selectedTime = appointment?.time ?? times[2];
    String selectedStatus = appointment?.status ?? 'Pending';
    DateTime selectedDate = appointment?.date ?? DateTime.now();
    String? errorMessage;

    final result = await showDialog<WorkshopAppointment>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              title: Text(
                editing ? 'Edit Appointment' : 'Create Appointment',
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: ink,
                ),
              ),
              content: SizedBox(
                width: 450,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _appointmentTextField(
                        customerController,
                        'Customer Name',
                        Icons.person_outline,
                      ),
                      _appointmentTextField(
                        phoneController,
                        'Phone Number',
                        Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                      _appointmentTextField(
                        vehicleController,
                        'Vehicle Make & Model',
                        Icons.directions_car_outlined,
                      ),
                      const SizedBox(height: 8),

                      DropdownButtonFormField<String>(
                        value: selectedService,
                        isExpanded: true,
                        decoration: _appointmentDecoration(
                          'Service Required',
                          Icons.build_outlined,
                        ),
                        items: services.map((service) {
                          return DropdownMenuItem(
                            value: service,
                            child: Text(service),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => selectedService = value);
                          }
                        },
                      ),

                      const SizedBox(height: 15),

                      InkWell(
                        onTap: () async {
                          final today = DateUtils.dateOnly(DateTime.now());

                          final picked = await showDatePicker(
                            context: dialogContext,
                            initialDate: selectedDate.isBefore(today)
                                ? today
                                : selectedDate,
                            firstDate: today,
                            lastDate: DateTime(2030, 12, 31),
                            selectableDayPredicate: (date) {
                              return !DateUtils.dateOnly(date).isBefore(today);
                            },
                            helpText: 'SELECT APPOINTMENT DATE',
                            cancelText: 'CANCEL',
                            confirmText: 'CONFIRM',
                          );

                          if (picked != null) {
                            setDialogState(() => selectedDate = picked);
                          }
                        },
                        child: InputDecorator(
                          decoration: _appointmentDecoration(
                            'Appointment Date',
                            Icons.calendar_month_outlined,
                          ),
                          child: Text(formatDate(selectedDate)),
                        ),
                      ),

                      const SizedBox(height: 15),

                      DropdownButtonFormField<String>(
                        value: selectedTime,
                        isExpanded: true,
                        decoration: _appointmentDecoration(
                          'Appointment Time',
                          Icons.access_time,
                        ),
                        items: times.map((time) {
                          return DropdownMenuItem(
                            value: time,
                            child: Text(time),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => selectedTime = value);
                          }
                        },
                      ),

                      const SizedBox(height: 15),

                      DropdownButtonFormField<String>(
                        value: selectedStatus,
                        isExpanded: true,
                        decoration: _appointmentDecoration(
                          'Appointment Status',
                          Icons.flag_outlined,
                        ),
                        items: statuses.map((status) {
                          return DropdownMenuItem(
                            value: status,
                            child: Text(status),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => selectedStatus = value);
                          }
                        },
                      ),

                      const SizedBox(height: 15),

                      TextField(
                        controller: notesController,
                        maxLines: 3,
                        decoration:
                            _appointmentDecoration(
                              'Additional Notes',
                              Icons.notes,
                            ).copyWith(
                              alignLabelWithHint: true,
                              hintText: 'Enter any additional information...',
                            ),
                      ),

                      if (errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Text(
                            errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  onPressed: () {
                    final name = customerController.text.trim();
                    final phone = phoneController.text.trim();
                    final vehicle = vehicleController.text.trim();

                    final today = DateUtils.dateOnly(DateTime.now());
                    final appointmentDate = DateUtils.dateOnly(selectedDate);

                    if (appointmentDate.isBefore(today)) {
                      setDialogState(() {
                        errorMessage =
                            'Appointment date cannot be in the past.';
                      });
                      return;
                    }

                    if (name.isEmpty || phone.isEmpty || vehicle.isEmpty) {
                      setDialogState(() {
                        errorMessage = 'Please complete all required fields.';
                      });
                      return;
                    }

                    final cleanedPhone = phone.replaceAll(
                      RegExp(r'[\s\-()]'),
                      '',
                    );

                    if (!RegExp(r'^(?:\+61|0)[2-478]\d{8}$')
                        .hasMatch(cleanedPhone)) {
                      setDialogState(() {
                        errorMessage =
                            'Please enter a valid Australian phone number.';
                      });
                      return;
                    }

                    Navigator.pop(
                      dialogContext,
                      WorkshopAppointment(
                        id: appointment?.id ?? '',
                        customer: name,
                        phone: phone,
                        vehicle: vehicle,
                        service: selectedService,
                        date: selectedDate,
                        time: selectedTime,
                        status: selectedStatus,
                        notes: notesController.text.trim(),
                      ),
                    );
                  },
                  child: Text(editing ? 'Save Changes' : 'Create Booking'),
                ),
              ],
            );
          },
        );
      },
    );

    customerController.dispose();
    phoneController.dispose();
    vehicleController.dispose();
    notesController.dispose();

    if (result == null || !mounted) return;

    setState(() {
      if (editing) {
        appointment!
          ..customer = result.customer
          ..phone = result.phone
          ..vehicle = result.vehicle
          ..service = result.service
          ..date = result.date
          ..time = result.time
          ..status = result.status
          ..notes = result.notes;
      } else {
        final existingIds = appointments.map(
          (a) => int.tryParse(a.id.replaceFirst('APT-', '')) ?? 1000,
        );

        final nextId =
            (existingIds.isEmpty
                ? 1000
                : existingIds.reduce((a, b) => a > b ? a : b)) +
            1;

        appointments.insert(
          0,
          WorkshopAppointment(
            id: 'APT-$nextId',
            customer: result.customer,
            phone: result.phone,
            vehicle: result.vehicle,
            service: result.service,
            date: result.date,
            time: result.time,
            status: result.status,
            notes: result.notes,
          ),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          editing
              ? 'Appointment updated successfully.'
              : 'Appointment created successfully.',
        ),
        backgroundColor: Colors.green.shade700,
      ),
    );
  }

  InputDecoration _appointmentDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 19),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.all(13),
    );
  }

  Widget _appointmentTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: _appointmentDecoration(label, icon),
      ),
    );
  }

  Future<void> deleteAppointment(WorkshopAppointment appointment) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel Appointment?'),
        content: Text(
          'Are you sure you want to remove the appointment for ${appointment.customer}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Keep Appointment'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      setState(() => appointments.remove(appointment));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appointment deleted successfully.')),
      );
    }
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Confirmed':
        return Colors.green;
      case 'In Progress':
        return orange;
      case 'Completed':
        return const Color(0xFF4285C5);
      case 'Cancelled':
        return Colors.red;
      default:
        return const Color(0xFF8A63C7);
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = filteredAppointments;

    final pending = appointments.where((a) => a.status == 'Pending').length;
    final confirmed = appointments.where((a) => a.status == 'Confirmed').length;
    final completed = appointments.where((a) => a.status == 'Completed').length;

    return PageContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Appointments',
            subtitle: 'Schedule and manage workshop service bookings.',
            action: 'New Appointment',
            onAction: () => showAppointmentDialog(),
          ),

          const SizedBox(height: 22),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _appointmentSummary(
                'Total Bookings',
                '${appointments.length}',
                Icons.calendar_month,
                orange,
              ),
              _appointmentSummary(
                'Confirmed',
                '$confirmed',
                Icons.check_circle_outline,
                Colors.green,
              ),
              _appointmentSummary(
                'Pending',
                '$pending',
                Icons.pending_actions,
                const Color(0xFF8A63C7),
              ),
              _appointmentSummary(
                'Completed',
                '$completed',
                Icons.task_alt,
                const Color(0xFF4285C5),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: _cardDecoration(),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search bookings, customers or vehicles...',
                hintStyle: const TextStyle(fontSize: 12, color: muted),
                prefixIcon: const Icon(Icons.search, size: 19),
                suffixIcon: searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close, size: 17),
                      ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Container(
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(18),
                  child: Text(
                    'Appointment Directory',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                ),
                const Divider(height: 1),

                if (visible.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(35),
                    child: Center(
                      child: Text(
                        'No appointments found.',
                        style: TextStyle(color: muted),
                      ),
                    ),
                  )
                else
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor: WidgetStateProperty.all(
                        const Color(0xFFF8F9FA),
                      ),
                      columnSpacing: 25,
                      horizontalMargin: 18,
                      columns: const [
                        DataColumn(label: Text('BOOKING ID')),
                        DataColumn(label: Text('CUSTOMER')),
                        DataColumn(label: Text('VEHICLE')),
                        DataColumn(label: Text('SERVICE')),
                        DataColumn(label: Text('DATE')),
                        DataColumn(label: Text('TIME')),
                        DataColumn(label: Text('STATUS')),
                        DataColumn(label: Text('ACTIONS')),
                      ],
                      rows: visible.map((appointment) {
                        return DataRow(
                          cells: [
                            DataCell(
                              Text(
                                appointment.id,
                                style: const TextStyle(
                                  color: orange,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            DataCell(
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(appointment.customer),
                                  Text(
                                    appointment.phone,
                                    style: const TextStyle(
                                      fontSize: 9,
                                      color: muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DataCell(Text(appointment.vehicle)),
                            DataCell(Text(appointment.service)),
                            DataCell(Text(formatDate(appointment.date))),
                            DataCell(Text(appointment.time)),
                            DataCell(
                              PopupMenuButton<String>(
                                tooltip: 'Change status',
                                onSelected: (value) {
                                  setState(() {
                                    appointment.status = value;
                                  });
                                },
                                itemBuilder: (context) => statuses
                                    .map(
                                      (status) => PopupMenuItem(
                                        value: status,
                                        child: Text(status),
                                      ),
                                    )
                                    .toList(),
                                child: StatusChip(
                                  appointment.status,
                                  color: statusColor(appointment.status),
                                ),
                              ),
                            ),
                            DataCell(
                              Row(
                                children: [
                                  IconButton(
                                    tooltip: 'Edit appointment',
                                    onPressed: () => showAppointmentDialog(
                                      appointment: appointment,
                                    ),
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                      color: orange,
                                      size: 18,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete appointment',
                                    onPressed: () =>
                                        deleteAppointment(appointment),
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                      size: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),

                const Divider(height: 1),

                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text(
                    'Showing ${visible.length} of ${appointments.length} appointments · Demo data',
                    style: const TextStyle(fontSize: 10, color: muted),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              'APPOINTMENT MANAGEMENT · DEMONSTRATION DATA',
              style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _appointmentSummary(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(15),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(title, style: const TextStyle(fontSize: 10, color: muted)),
            ],
          ),
        ],
      ),
    );
  }
}

class JobPart {
  String name;
  int quantity;
  double unitPrice;

  JobPart({
    required this.name,
    required this.quantity,
    required this.unitPrice,
  });

  double get total => quantity * unitPrice;
}

class WorkshopJob {
  String id;
  String customer;
  String phone;
  String vehicle;
  String description;
  String technician;
  double labourHours;
  double hourlyRate;
  List<JobPart> parts;
  String status;
  DateTime createdAt;

  WorkshopJob({
    required this.id,
    required this.customer,
    required this.phone,
    required this.vehicle,
    required this.description,
    required this.technician,
    required this.labourHours,
    required this.hourlyRate,
    required this.parts,
    required this.status,
    required this.createdAt,
  });

  double get labourTotal => labourHours * hourlyRate;

  double get partsTotal => parts.fold(0, (sum, part) => sum + part.total);

  double get subtotal => labourTotal + partsTotal;

  double get gst => subtotal * 0.10;

  double get grandTotal => subtotal + gst;
}

class JobsPage extends StatefulWidget {
  const JobsPage({super.key});

  @override
  State<JobsPage> createState() => _JobsPageState();
}

class _JobsPageState extends State<JobsPage> {
  final searchController = TextEditingController();

  final statuses = [
    'Pending',
    'Awaiting Approval',
    'Approved',
    'In Progress',
    'Completed',
    'Cancelled',
  ];

  final technicians = [
    'Alex Thompson',
    'Michael Harris',
    'Daniel Cooper',
    'Chris Wilson',
  ];

  final List<WorkshopJob> jobs = [
    WorkshopJob(
      id: 'JOB-1042',
      customer: 'James Wilson',
      phone: '0412 345 678',
      vehicle: 'Toyota Corolla',
      description: 'Full logbook service and vehicle inspection.',
      technician: 'Alex Thompson',
      labourHours: 1.5,
      hourlyRate: 110,
      parts: [
        JobPart(name: 'Engine Oil 5W-30', quantity: 4, unitPrice: 42),
        JobPart(name: 'Oil Filter', quantity: 1, unitPrice: 18.50),
      ],
      status: 'In Progress',
      createdAt: DateTime(2026, 12, 10),
    ),
    WorkshopJob(
      id: 'JOB-1043',
      customer: 'Sarah Mitchell',
      phone: '0423 456 789',
      vehicle: 'Mazda CX-5',
      description: 'Front brake inspection and replacement.',
      technician: 'Michael Harris',
      labourHours: 2,
      hourlyRate: 110,
      parts: [JobPart(name: 'Brake Pads', quantity: 1, unitPrice: 185)],
      status: 'Approved',
      createdAt: DateTime(2026, 12, 11),
    ),
    WorkshopJob(
      id: 'JOB-1044',
      customer: 'Daniel Taylor',
      phone: '0467 890 123',
      vehicle: 'BMW 320i',
      description: 'Engine diagnostic and fault investigation.',
      technician: 'Daniel Cooper',
      labourHours: 1,
      hourlyRate: 125,
      parts: [],
      status: 'Pending',
      createdAt: DateTime(2026, 12, 12),
    ),
    WorkshopJob(
      id: 'JOB-1045',
      customer: 'David Brown',
      phone: '0434 567 890',
      vehicle: 'Ford Ranger',
      description: 'Engine oil and filter replacement.',
      technician: 'Chris Wilson',
      labourHours: 1,
      hourlyRate: 110,
      parts: [
        JobPart(name: 'Engine Oil', quantity: 6, unitPrice: 38),
        JobPart(name: 'Oil Filter', quantity: 1, unitPrice: 22),
      ],
      status: 'Completed',
      createdAt: DateTime(2026, 12, 12),
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<WorkshopJob> get filteredJobs {
    final query = searchController.text.toLowerCase().trim();

    if (query.isEmpty) return jobs;

    return jobs.where((job) {
      return [
        job.id,
        job.customer,
        job.phone,
        job.vehicle,
        job.description,
        job.technician,
        job.status,
      ].any((value) => value.toLowerCase().contains(query));
    }).toList();
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Approved':
        return const Color(0xFF4285C5);
      case 'In Progress':
        return orange;
      case 'Cancelled':
        return Colors.red;
      case 'Awaiting Approval':
        return const Color(0xFF8A63C7);
      default:
        return const Color(0xFFE3A23B);
    }
  }

  String money(double value) => '\$${value.toStringAsFixed(2)}';

  Future<void> showJobDialog({WorkshopJob? job}) async {
    final editing = job != null;

    final customerController = TextEditingController(text: job?.customer ?? '');
    final phoneController = TextEditingController(text: job?.phone ?? '');
    final vehicleController = TextEditingController(text: job?.vehicle ?? '');
    final descriptionController = TextEditingController(
      text: job?.description ?? '',
    );
    final hoursController = TextEditingController(
      text: job?.labourHours.toString() ?? '1',
    );
    final rateController = TextEditingController(
      text: job?.hourlyRate.toString() ?? '110',
    );
    final partsController = TextEditingController(
      text: job == null
          ? ''
          : job.parts
                .map(
                  (p) =>
                      '${p.name}, ${p.quantity}, ${p.unitPrice.toStringAsFixed(2)}',
                )
                .join('\n'),
    );

    String selectedTechnician = job?.technician ?? technicians.first;
    String selectedStatus = job?.status ?? 'Pending';
    String? errorMessage;

    final result = await showDialog<WorkshopJob>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              title: Text(
                editing ? 'Edit Workshop Job' : 'Create Job Card',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 19,
                  color: ink,
                ),
              ),
              content: SizedBox(
                width: 510,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _jobField(
                        customerController,
                        'Customer Name',
                        Icons.person_outline,
                      ),
                      _jobField(
                        phoneController,
                        'Phone Number',
                        Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                      _jobField(
                        vehicleController,
                        'Vehicle Make & Model',
                        Icons.directions_car_outlined,
                      ),
                      _jobField(
                        descriptionController,
                        'Job Description',
                        Icons.description_outlined,
                        maxLines: 3,
                      ),
                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        value: selectedTechnician,
                        isExpanded: true,
                        decoration: _jobDecoration(
                          'Assigned Technician',
                          Icons.engineering_outlined,
                        ),
                        items: technicians.map((technician) {
                          return DropdownMenuItem(
                            value: technician,
                            child: Text(technician),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => selectedTechnician = value);
                          }
                        },
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [
                          Expanded(
                            child: _jobField(
                              hoursController,
                              'Labour Hours',
                              Icons.schedule,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _jobField(
                              rateController,
                              'Hourly Rate (\$)',
                              Icons.attach_money,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 5),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextField(
                          controller: partsController,
                          maxLines: 5,
                          decoration:
                              _jobDecoration(
                                'Spare Parts',
                                Icons.inventory_2_outlined,
                              ).copyWith(
                                hintText: 'One part per line:\nEngine Oil, 4, 42.00\nOil Filter, 1, 18.50',
                                alignLabelWithHint: true,
                                helperText:
                                    'Format: Part name, quantity, unit price',
                                helperMaxLines: 2,
                              ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      DropdownButtonFormField<String>(
                        value: selectedStatus,
                        isExpanded: true,
                        decoration: _jobDecoration(
                          'Job Status',
                          Icons.flag_outlined,
                        ),
                        items: statuses.map((status) {
                          return DropdownMenuItem(
                            value: status,
                            child: Text(status),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() => selectedStatus = value);
                          }
                        },
                      ),

                      if (errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Text(
                            errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                  ),
                  onPressed: () {
                    final name = customerController.text.trim();
                    final phone = phoneController.text.trim();
                    final vehicle = vehicleController.text.trim();
                    final description = descriptionController.text.trim();

                    final hours = double.tryParse(hoursController.text.trim());
                    final rate = double.tryParse(rateController.text.trim());

                    if (name.isEmpty ||
                        phone.isEmpty ||
                        vehicle.isEmpty ||
                        description.isEmpty) {
                      setDialogState(() {
                        errorMessage = 'Please complete all required fields.';
                      });
                      return;
                    }

                    final cleanedPhone = phone.replaceAll(
                      RegExp(r'[\s\-()]'),
                      '',
                    );

                    if (!RegExp(r'^(?:\+61|0)[2-478]\d{8}$')
                        .hasMatch(cleanedPhone)) {
                      setDialogState(() {
                        errorMessage = 'Enter a valid Australian phone number.';
                      });
                      return;
                    }

                    if (hours == null ||
                        rate == null ||
                        hours <= 0 ||
                        rate <= 0) {
                      setDialogState(() {
                        errorMessage = 'Labour hours and hourly rate must be positive numbers.';
                      });
                      return;
                    }

                    final parsedParts = <JobPart>[];

                    for (final line in partsController.text.split('\n')) {
                      if (line.trim().isEmpty) continue;

                      final values = line.split(',');

                      if (values.length != 3) {
                        setDialogState(() {
                          errorMessage = 'Invalid part format. Use: Name, quantity, price.';
                        });
                        return;
                      }

                      final partName = values[0].trim();
                      final quantity = int.tryParse(values[1].trim());
                      final unitPrice = double.tryParse(values[2].trim());

                      if (partName.isEmpty ||
                          quantity == null ||
                          quantity <= 0 ||
                          unitPrice == null ||
                          unitPrice < 0) {
                        setDialogState(() {
                          errorMessage = 'Please check all spare part details.';
                        });
                        return;
                      }

                      parsedParts.add(
                        JobPart(
                          name: partName,
                          quantity: quantity,
                          unitPrice: unitPrice,
                        ),
                      );
                    }

                    Navigator.pop(
                      dialogContext,
                      WorkshopJob(
                        id: job?.id ?? '',
                        customer: name,
                        phone: phone,
                        vehicle: vehicle,
                        description: description,
                        technician: selectedTechnician,
                        labourHours: hours,
                        hourlyRate: rate,
                        parts: parsedParts,
                        status: selectedStatus,
                        createdAt: job?.createdAt ?? DateTime.now(),
                      ),
                    );
                  },
                  child: Text(editing ? 'Save Changes' : 'Create Job Card'),
                ),
              ],
            );
          },
        );
      },
    );

    customerController.dispose();
    phoneController.dispose();
    vehicleController.dispose();
    descriptionController.dispose();
    hoursController.dispose();
    rateController.dispose();
    partsController.dispose();

    if (result == null || !mounted) return;

    setState(() {
      if (editing) {
        job!
          ..customer = result.customer
          ..phone = result.phone
          ..vehicle = result.vehicle
          ..description = result.description
          ..technician = result.technician
          ..labourHours = result.labourHours
          ..hourlyRate = result.hourlyRate
          ..parts = result.parts
          ..status = result.status;
      } else {
        final numbers = jobs.map(
          (j) => int.tryParse(j.id.replaceFirst('JOB-', '')) ?? 1000,
        );

        final nextId =
            (numbers.isEmpty ? 1000 : numbers.reduce((a, b) => a > b ? a : b)) +
            1;

        jobs.insert(
          0,
          WorkshopJob(
            id: 'JOB-$nextId',
            customer: result.customer,
            phone: result.phone,
            vehicle: result.vehicle,
            description: result.description,
            technician: result.technician,
            labourHours: result.labourHours,
            hourlyRate: result.hourlyRate,
            parts: result.parts,
            status: result.status,
            createdAt: result.createdAt,
          ),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          editing
              ? 'Job card updated successfully.'
              : 'Job card created successfully.',
        ),
        backgroundColor: Colors.green.shade700,
      ),
    );
  }

  InputDecoration _jobDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 19),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.all(13),
    );
  }

  Widget _jobField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: _jobDecoration(label, icon),
      ),
    );
  }

  Future<void> showJobDetails(WorkshopJob job) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          title: Text(
            job.id,
            style: const TextStyle(fontWeight: FontWeight.w900, color: ink),
          ),
          content: SizedBox(
            width: 460,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'JOB STATUS',
                        style: TextStyle(fontSize: 10, color: muted),
                      ),
                      StatusChip(job.status, color: statusColor(job.status)),
                    ],
                  ),
                  const Divider(height: 25),
                  _detailRow('Customer', job.customer),
                  _detailRow('Phone', job.phone),
                  _detailRow('Vehicle', job.vehicle),
                  _detailRow('Technician', job.technician),
                  _detailRow('Description', job.description),
                  const Divider(height: 25),
                  const Text(
                    'LABOUR',
                    style: TextStyle(
                      fontSize: 11,
                      color: muted,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _detailRow(
                    '${job.labourHours} hours × ${money(job.hourlyRate)}',
                    money(job.labourTotal),
                  ),
                  const Divider(height: 25),
                  const Text(
                    'SPARE PARTS',
                    style: TextStyle(
                      fontSize: 11,
                      color: muted,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (job.parts.isEmpty)
                    const Text(
                      'No spare parts added.',
                      style: TextStyle(fontSize: 11, color: muted),
                    ),
                  ...job.parts.map(
                    (part) => _detailRow(
                      '${part.name} × ${part.quantity}',
                      money(part.total),
                    ),
                  ),
                  const Divider(height: 25),
                  _detailRow('Labour Total', money(job.labourTotal)),
                  _detailRow('Parts Total', money(job.partsTotal)),
                  _detailRow('Subtotal', money(job.subtotal)),
                  _detailRow('GST (10%)', money(job.gst)),
                  const Divider(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'GRAND TOTAL',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        money(job.grandTotal),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Demonstration quotation only. Final tax treatment and pricing must be confirmed before issuing to customers.',
                    style: TextStyle(fontSize: 9, color: muted),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: orange,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                showJobDialog(job: job);
              },
              icon: const Icon(Icons.edit, size: 16),
              label: const Text('Edit Job'),
            ),
          ],
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 11, color: muted),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: ink,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> deleteJob(WorkshopJob job) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Job Card?'),
        content: Text('Delete ${job.id} for ${job.customer}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      setState(() => jobs.remove(job));
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = filteredJobs;

    final completed = jobs.where((j) => j.status == 'Completed').length;
    final progress = jobs.where((j) => j.status == 'In Progress').length;
    final pending = jobs
        .where((j) => j.status == 'Pending' || j.status == 'Awaiting Approval')
        .length;

    final totalValue = jobs.fold<double>(0, (sum, job) => sum + job.grandTotal);

    return PageContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Workshop Job Cards',
            subtitle:
                'Manage vehicle repairs, labour, spare parts and quotations.',
            action: 'Create Job Card',
            onAction: () => showJobDialog(),
          ),
          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final availableWidth = constraints.maxWidth;

              final int columns = availableWidth >= 1100
                  ? 5
                  : availableWidth >= 600
                  ? 2
                  : 1;

              final cardWidth = columns == 1
                  ? availableWidth
                  : (availableWidth - (12 * (columns - 1))) / columns;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _jobMetric(
                    'Total Jobs',
                    '${jobs.length}',
                    Icons.assignment_outlined,
                    orange,
                    cardWidth,
                  ),
                  _jobMetric(
                    'In Progress',
                    '$progress',
                    Icons.build_outlined,
                    const Color(0xFF4285C5),
                    cardWidth,
                  ),
                  _jobMetric(
                    'Awaiting Action',
                    '$pending',
                    Icons.pending_actions,
                    const Color(0xFFE3A23B),
                    cardWidth,
                  ),
                  _jobMetric(
                    'Completed',
                    '$completed',
                    Icons.task_alt,
                    Colors.green,
                    cardWidth,
                  ),
                  _jobMetric(
                    'Job Value',
                    money(totalValue),
                    Icons.account_balance_wallet_outlined,
                    const Color(0xFF8A63C7),
                    cardWidth,
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: _cardDecoration(),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search job ID, customer, vehicle or technician...',
                hintStyle: const TextStyle(fontSize: 12, color: muted),
                prefixIcon: const Icon(Icons.search, size: 19),
                suffixIcon: searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close, size: 17),
                      ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Container(
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(18),
                  child: Text(
                    'Workshop Job Directory',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                ),
                const Divider(height: 1),

                if (visible.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(35),
                    child: Center(
                      child: Text(
                        'No job cards found.',
                        style: TextStyle(color: muted),
                      ),
                    ),
                  )
                else
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor: WidgetStateProperty.all(
                        const Color(0xFFF8F9FA),
                      ),
                      horizontalMargin: 18,
                      columnSpacing: 27,
                      columns: const [
                        DataColumn(label: Text('JOB ID')),
                        DataColumn(label: Text('CUSTOMER')),
                        DataColumn(label: Text('VEHICLE')),
                        DataColumn(label: Text('TECHNICIAN')),
                        DataColumn(label: Text('JOB VALUE')),
                        DataColumn(label: Text('STATUS')),
                        DataColumn(label: Text('ACTIONS')),
                      ],
                      rows: visible.map((job) {
                        return DataRow(
                          cells: [
                            DataCell(
                              Text(
                                job.id,
                                style: const TextStyle(
                                  color: orange,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onTap: () => showJobDetails(job),
                            ),
                            DataCell(Text(job.customer)),
                            DataCell(Text(job.vehicle)),
                            DataCell(Text(job.technician)),
                            DataCell(
                              Text(
                                money(job.grandTotal),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            DataCell(
                              PopupMenuButton<String>(
                                tooltip: 'Update job status',
                                onSelected: (value) {
                                  setState(() => job.status = value);
                                },
                                itemBuilder: (context) => statuses
                                    .map(
                                      (status) => PopupMenuItem(
                                        value: status,
                                        child: Text(status),
                                      ),
                                    )
                                    .toList(),
                                child: StatusChip(
                                  job.status,
                                  color: statusColor(job.status),
                                ),
                              ),
                            ),
                            DataCell(
                              Row(
                                children: [
                                  IconButton(
                                    tooltip: 'View job',
                                    onPressed: () => showJobDetails(job),
                                    icon: const Icon(
                                      Icons.visibility_outlined,
                                      size: 18,
                                      color: const Color(0xFF4285C5),
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Edit job',
                                    onPressed: () => showJobDialog(job: job),
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                      size: 18,
                                      color: orange,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete job',
                                    onPressed: () => deleteJob(job),
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      size: 18,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),

                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text(
                    'Showing ${visible.length} of ${jobs.length} job cards · Demo data',
                    style: const TextStyle(fontSize: 10, color: muted),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          const Center(
            child: Text(
              'WORKSHOP JOB MANAGEMENT · DEMONSTRATION DATA',
              style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _jobMetric(
    String title,
    String value,
    IconData icon,
    Color color,
    double width,
  ) {
    return Container(
      width: width,
      constraints: const BoxConstraints(minHeight: 90),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  final data = const [
    [
      'PRT-001',
      'Engine Oil 5W-30',
      'Oils & Fluids',
      '3',
      '\$42.00',
      'Low Stock',
    ],
    ['PRT-002', 'Oil Filter OF102', 'Filters', '2', '\$18.50', 'Critical'],
    ['PRT-003', 'Brake Pads BP204', 'Brakes', '4', '\$85.00', 'Low Stock'],
    ['PRT-004', 'Air Filter AF301', 'Filters', '1', '\$25.00', 'Critical'],
    ['PRT-005', 'Battery 55D23L', 'Electrical', '12', '\$165.00', 'In Stock'],
    ['PRT-006', 'Coolant 5L', 'Fluids', '25', '\$32.00', 'In Stock'],
  ];

  @override
  Widget build(BuildContext context) {
    return DataPage(
      title: 'Inventory Management',
      subtitle: 'Monitor stock levels, product costs and availability.',
      action: 'Add Product',
      headers: const [
        'SKU',
        'PRODUCT',
        'CATEGORY',
        'STOCK',
        'UNIT COST',
        'STATUS',
      ],
      rows: data,
    );
  }
}


class SupplierQuote {
  final String supplier;
  final double price;
  final String stock;
  final String delivery;
  final String source;

  const SupplierQuote({
    required this.supplier,
    required this.price,
    required this.stock,
    required this.delivery,
    required this.source,
  });
}

class SuppliersPage extends StatefulWidget {
  const SuppliersPage({super.key});

  @override
  State<SuppliersPage> createState() => _SuppliersPageState();
}

class _SuppliersPageState extends State<SuppliersPage> {
  String selectedPart = 'Engine Oil 5W-30';

  final Map<String, List<SupplierQuote>> quotes = {
    'Engine Oil 5W-30': const [
      SupplierQuote(
        supplier: 'Repco',
        price: 42.00,
        stock: 'In Stock',
        delivery: '1-2 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Burson Auto Parts',
        price: 38.50,
        stock: 'In Stock',
        delivery: '1 day',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Supercheap Auto',
        price: 44.95,
        stock: 'Low Stock',
        delivery: '2-3 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Local Parts Supplier',
        price: 40.00,
        stock: 'In Stock',
        delivery: 'Same day',
        source: 'Manual quote',
      ),
    ],
    'Oil Filter OF102': const [
      SupplierQuote(
        supplier: 'Repco',
        price: 18.50,
        stock: 'In Stock',
        delivery: '1-2 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Burson Auto Parts',
        price: 16.90,
        stock: 'In Stock',
        delivery: '1 day',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Supercheap Auto',
        price: 19.99,
        stock: 'In Stock',
        delivery: '2-3 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Local Parts Supplier',
        price: 17.50,
        stock: 'Out of Stock',
        delivery: 'On request',
        source: 'Manual quote',
      ),
    ],
    'Brake Pads BP204': const [
      SupplierQuote(
        supplier: 'Repco',
        price: 89.00,
        stock: 'In Stock',
        delivery: '1-2 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Burson Auto Parts',
        price: 85.00,
        stock: 'In Stock',
        delivery: '1 day',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Supercheap Auto',
        price: 92.50,
        stock: 'Low Stock',
        delivery: '2-3 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Local Parts Supplier',
        price: 87.00,
        stock: 'In Stock',
        delivery: 'Same day',
        source: 'Manual quote',
      ),
    ],
    'Air Filter AF301': const [
      SupplierQuote(
        supplier: 'Repco',
        price: 25.00,
        stock: 'In Stock',
        delivery: '1-2 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Burson Auto Parts',
        price: 23.50,
        stock: 'In Stock',
        delivery: '1 day',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Supercheap Auto',
        price: 27.00,
        stock: 'In Stock',
        delivery: '2-3 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Local Parts Supplier',
        price: 24.50,
        stock: 'In Stock',
        delivery: 'Same day',
        source: 'Manual quote',
      ),
    ],
    'Battery 55D23L': const [
      SupplierQuote(
        supplier: 'Repco',
        price: 169.00,
        stock: 'In Stock',
        delivery: '1-2 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Burson Auto Parts',
        price: 159.00,
        stock: 'In Stock',
        delivery: '1 day',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Supercheap Auto',
        price: 175.00,
        stock: 'Low Stock',
        delivery: '2-3 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Local Parts Supplier',
        price: 165.00,
        stock: 'In Stock',
        delivery: 'Same day',
        source: 'Manual quote',
      ),
    ],
    'Coolant 5L': const [
      SupplierQuote(
        supplier: 'Repco',
        price: 32.00,
        stock: 'In Stock',
        delivery: '1-2 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Burson Auto Parts',
        price: 29.50,
        stock: 'In Stock',
        delivery: '1 day',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Supercheap Auto',
        price: 34.00,
        stock: 'In Stock',
        delivery: '2-3 days',
        source: 'Demo quote',
      ),
      SupplierQuote(
        supplier: 'Local Parts Supplier',
        price: 31.00,
        stock: 'In Stock',
        delivery: 'Same day',
        source: 'Manual quote',
      ),
    ],
  };

  List<SupplierQuote> get currentQuotes => quotes[selectedPart]!;

  double get lowestPrice => currentQuotes
      .map((quote) => quote.price)
      .reduce((a, b) => a < b ? a : b);

  SupplierQuote get cheapestQuote =>
      currentQuotes.firstWhere((quote) => quote.price == lowestPrice);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final quoteList = currentQuotes;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Supplier Management',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Manage suppliers and compare spare-parts prices.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Supplier registration will be available in the next step.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Supplier'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _summaryCard(
                context,
                'Total Suppliers',
                '4',
                Icons.business_outlined,
                colors.primary,
              ),
              _summaryCard(
                context,
                'Parts Compared',
                '${quotes.length}',
                Icons.compare_arrows,
                Colors.blue,
              ),
              _summaryCard(
                context,
                'Lowest Available Price',
                '\$${lowestPrice.toStringAsFixed(2)}',
                Icons.trending_down,
                Colors.green,
              ),
            ],
          ),

          const SizedBox(height: 28),

          Card(
            elevation: 0,
            color: colors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: colors.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Spare Parts Price Comparison',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Select a spare part to compare supplier quotes.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: 380,
                    child: DropdownButtonFormField<String>(
                      value: selectedPart,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Select spare part',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.build_outlined),
                      ),
                      items: quotes.keys.map((part) {
                        return DropdownMenuItem(
                          value: part,
                          child: Text(part),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => selectedPart = value);
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.green.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Best available price',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${cheapestQuote.supplier} offers $selectedPart at \$${lowestPrice.toStringAsFixed(2)}',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 28,
                      headingRowColor: WidgetStatePropertyAll(
                        colors.surfaceContainerHighest,
                      ),
                      columns: const [
                        DataColumn(label: Text('SUPPLIER')),
                        DataColumn(label: Text('UNIT PRICE')),
                        DataColumn(label: Text('AVAILABILITY')),
                        DataColumn(label: Text('DELIVERY')),
                        DataColumn(label: Text('SOURCE')),
                        DataColumn(label: Text('')),
                      ],
                      rows: quoteList.map((quote) {
                        final isCheapest = quote.price == lowestPrice;

                        return DataRow(
                          color: isCheapest
                              ? WidgetStatePropertyAll(
                                  Colors.green.withValues(alpha: 0.06),
                                )
                              : null,
                          cells: [
                            DataCell(
                              Text(
                                quote.supplier,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                '\$${quote.price.toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isCheapest
                                      ? Colors.green
                                      : colors.onSurface,
                                ),
                              ),
                            ),
                            DataCell(_stockLabel(quote.stock)),
                            DataCell(Text(quote.delivery)),
                            DataCell(Text(quote.source)),
                            DataCell(
                              isCheapest
                                  ? const Chip(
                                      label: Text('Best price'),
                                      avatar: Icon(
                                        Icons.check,
                                        size: 16,
                                        color: Colors.green,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Registered Suppliers',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),

          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 1000
                  ? 4
                  : constraints.maxWidth >= 650
                      ? 2
                      : 1;

              const spacing = 14.0;
              final cardWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              const suppliers = [
                ('Repco', 'Automotive parts', 'Online catalogue'),
                ('Burson Auto Parts', 'Automotive parts', 'Online catalogue'),
                ('Supercheap Auto', 'Automotive parts', 'Online catalogue'),
                ('Local Parts Supplier', 'General parts', 'Manual pricing'),
              ];

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: suppliers.map((supplier) {
                  return SizedBox(
                    width: cardWidth,
                    child: Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: colors.outlineVariant),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.storefront_outlined,
                              size: 28,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              supplier.$1,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(supplier.$2),
                            const SizedBox(height: 8),
                            Text(
                              supplier.$3,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Chip(
                              label: Text('Demo profile'),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 20),
          Text(
            'Demonstration only: supplier prices, stock levels and delivery '
            'estimates are sample data, not live supplier quotes.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color accent,
  ) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: 230,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: colors.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      value,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stockLabel(String stock) {
    final available = stock == 'In Stock';
    final critical = stock == 'Out of Stock';

    final color = available
        ? Colors.green
        : critical
            ? Colors.red
            : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        stock,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}


class PricingPage extends StatelessWidget {
  const PricingPage({super.key});

  final data = const [
    ['Standard Logbook Service', '\$149.00', '1.0 hr', 'Active'],
    ['Engine Diagnostics', '\$110.00', '1.0 hr', 'Active'],
    ['Brake Inspection', '\$75.00', '0.5 hr', 'Active'],
    ['Oil & Filter Change', '\$95.00', '0.7 hr', 'Active'],
    ['Battery Replacement Labour', '\$55.00', '0.5 hr', 'Active'],
  ];

  @override
  Widget build(BuildContext context) {
    return DataPage(
      title: 'Service & Labour Pricing',
      subtitle: 'Manage standard service charges and labour rates.',
      action: 'Add Price',
      headers: const ['SERVICE', 'CUSTOMER PRICE', 'LABOUR TIME', 'STATUS'],
      rows: data,
    );
  }
}

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Business Reports',
            subtitle: 'A snapshot of workshop performance using sample data.',
          ),
          const SizedBox(height: 24),
          const Wrap(
            spacing: 15,
            runSpacing: 15,
            children: [
              SizedBox(
                width: 240,
                child: MetricCard(
                  title: 'Monthly Revenue',
                  value: '\$38,450',
                  change: 'Demo financial data',
                  icon: Icons.payments_outlined,
                ),
              ),
              SizedBox(
                width: 240,
                child: MetricCard(
                  title: 'Jobs Completed',
                  value: '96',
                  change: 'Demo operational data',
                  icon: Icons.task_alt,
                  color: Colors.green,
                ),
              ),
              SizedBox(
                width: 240,
                child: MetricCard(
                  title: 'Average Job Value',
                  value: '\$400.52',
                  change: 'Illustrative figure',
                  icon: Icons.trending_up,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const RevenueChart(),
        ],
      ),
    );
  }
}

// ---------- REUSABLE DATA TABLE ----------

class DataPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String action;
  final List<String> headers;
  final List<List<String>> rows;

  const DataPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.action,
    required this.headers,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    return PageContent(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: title,
            subtitle: subtitle,
            action: action,
            onAction: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$action is a demonstration action.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          const SizedBox(height: 23),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: _cardDecoration(),
            child: Row(
              children: [
                const Icon(Icons.search, color: muted, size: 19),
                const SizedBox(width: 10),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search records...',
                      hintStyle: TextStyle(color: muted, fontSize: 12),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.filter_list, size: 15),
                  label: const Text('Filter'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 17),
          Container(
            decoration: _cardDecoration(),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(
                  const Color(0xFFF8F9FA),
                ),
                headingTextStyle: const TextStyle(
                  color: muted,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                dataTextStyle: const TextStyle(
                  color: ink,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
                horizontalMargin: 20,
                columnSpacing: 32,
                columns: [
                  ...headers.map((h) => DataColumn(label: Text(h))),
                  const DataColumn(label: Text('ACTION')),
                ],
                rows: rows.map((row) {
                  return DataRow(
                    cells: [
                      ...row.map((value) {
                        final status = [
                          'Confirmed',
                          'Pending',
                          'In Progress',
                          'Completed',
                          'Low Stock',
                          'Critical',
                          'Active',
                          'In Stock',
                          'Connected (Demo)',
                          'Manual',
                          'Awaiting Approval',
                        ].contains(value);

                        return DataCell(
                          status
                              ? StatusChip(
                                  value,
                                  color:
                                      value == 'Completed' ||
                                          value == 'Active' ||
                                          value == 'Confirmed' ||
                                          value == 'In Stock'
                                      ? Colors.green
                                      : value == 'Critical' ||
                                            value == 'Awaiting Approval'
                                      ? Colors.red
                                      : orange,
                                )
                              : Text(value),
                        );
                      }),
                      DataCell(
                        IconButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Record details are demonstration data.',
                                ),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.more_horiz,
                            color: muted,
                            size: 19,
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Showing ${rows.length} demonstration records · Sample data only',
            style: const TextStyle(color: muted, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
