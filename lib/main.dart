import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const GetCalleyApp());
}

const Color calleyBlue = Color(0xFF006BE8);
const Color calleyNavy = Color(0xFF142F55);
const Color pageBackground = Color(0xFFF7F8FC);

class GetCalleyApp extends StatelessWidget {
  const GetCalleyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Get Calley',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: calleyBlue),
        appBarTheme: const AppBarTheme(
          backgroundColor: pageBackground,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFB9BDC7)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: calleyBlue, width: 2),
          ),
        ),
      ),
      home: const LanguageScreen(),
    );
  }
}

// -----------------------------------------------------------------------------
// 1. LANGUAGE SELECTION
// -----------------------------------------------------------------------------

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            children: [
              const Spacer(flex: 2),
              const Icon(Icons.call, size: 82, color: calleyBlue),
              const SizedBox(height: 24),
              const Text(
                'Get Calley',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: calleyNavy,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Welcome! Select your preferred language',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 54),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Choose Language',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 18),
              InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => setState(() => selectedLanguage = 'English'),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F5FF),
                    border: Border.all(color: calleyBlue, width: 1.5),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.language, color: calleyBlue, size: 30),
                      const SizedBox(width: 22),
                      const Expanded(
                        child: Text(
                          'English',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const Icon(Icons.check_circle, color: calleyBlue, size: 30),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 3),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: primaryButtonStyle(),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegistrationScreen(),
                      ),
                    );
                  },
                  child: const Text('Continue', style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 2. REGISTRATION (UI DEMO - API NOT CONNECTED)
// -----------------------------------------------------------------------------

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void continueToOtp() {
    if (!formKey.currentState!.validate()) return;

    // Demo navigation only. Registration API is not connected yet.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OtpScreen(
          username: usernameController.text.trim(),
          email: emailController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registration')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 30),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                const Center(
                  child: Icon(Icons.phone_in_talk, size: 66, color: calleyBlue),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: calleyNavy,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'Register to get started with Calley',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 32),
                const FormLabel('Username'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    hintText: 'Enter your username',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                    return 'Please enter your username';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                const FormLabel('Email Address'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'Enter your email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (value) {
                    if (value == null ||
                        !RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                            .hasMatch(value.trim())) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                const FormLabel('Password'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    hintText: 'Enter your password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() => hidePassword = !hidePassword);
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 3) {
                      return 'Password must be at least 3 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: primaryButtonStyle(),
                    onPressed: continueToOtp,
                    child: const Text(
                      'Register',
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Demo UI: registration API is not connected',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FormLabel extends StatelessWidget {
  final String text;

  const FormLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    );
  }
}

// -----------------------------------------------------------------------------
// 3. OTP VERIFICATION (UI DEMO)
// -----------------------------------------------------------------------------

class OtpScreen extends StatefulWidget {
  final String username;
  final String email;

  const OtpScreen({
    super.key,
    required this.username,
    required this.email,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  void verifyOtp() {
    if (otpController.text.trim().length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter the 6-digit demo OTP')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => WelcomeScreen(
          username: widget.username,
          email: widget.email,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Email Verification')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.mark_email_read_outlined,
                  size: 76, color: calleyBlue),
              const SizedBox(height: 24),
              const Text(
                'Verify Your Email',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: calleyNavy,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Enter the 6-digit code sent to\\n${widget.email}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  letterSpacing: 12,
                  fontWeight: FontWeight.bold,
                ),
                decoration: const InputDecoration(
                  hintText: '------',
                  counterText: '',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Demo screen: any 6 digits will continue',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: primaryButtonStyle(),
                  onPressed: verifyOtp,
                  child: const Text('Verify', style: TextStyle(fontSize: 19)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 4. WELCOME
// -----------------------------------------------------------------------------

class WelcomeScreen extends StatelessWidget {
  final String username;
  final String email;

  const WelcomeScreen({
    super.key,
    required this.username,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.check_circle, size: 100, color: calleyBlue),
              const SizedBox(height: 28),
              const Text(
                'Welcome to Calley!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: calleyNavy,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Hello ${username.isEmpty ? 'there' : username}, your demo account flow is ready.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 17, color: Colors.grey),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: primaryButtonStyle(),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DashboardScreen(
                          username: username,
                          email: email,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Start Calling Now',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: () => showDemoMessage(context, 'WhatsApp link will be connected later.'),
                icon: const Icon(Icons.chat, color: calleyBlue),
                label: const Text('WhatsApp Support'),
              ),
              OutlinedButton.icon(
                onPressed: () => showDemoMessage(context, 'YouTube link will be connected later.'),
                icon: const Icon(Icons.play_circle_outline, color: calleyBlue),
                label: const Text('Watch on YouTube'),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// SAMPLE CALL DATA - TEMPORARY UI DATA, NOT FROM THE API
// -----------------------------------------------------------------------------

enum CallStatus { pending, done, scheduled }

class CallRecord {
  final String name;
  final String phone;
  final String note;
  CallStatus status;

  CallRecord({
    required this.name,
    required this.phone,
    required this.note,
    required this.status,
  });
}

class CallListData {
  final String title;
  final String subtitle;
  final Color color;
  final List<CallRecord> calls;

  CallListData({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.calls,
  });

  int get total => calls.length;
  int get pending => calls.where((c) => c.status == CallStatus.pending).length;
  int get done => calls.where((c) => c.status == CallStatus.done).length;
  int get scheduled =>
      calls.where((c) => c.status == CallStatus.scheduled).length;
}

final List<CallListData> demoCallLists = [
  CallListData(
    title: 'New Leads',
    subtitle: 'New customer enquiries',
    color: const Color(0xFF006BE8),
    calls: [
      CallRecord(name: 'Aarav Sharma', phone: '+91 98765 10001', note: 'Product enquiry', status: CallStatus.pending),
      CallRecord(name: 'Ananya Nair', phone: '+91 98765 10002', note: 'Requested a callback', status: CallStatus.pending),
      CallRecord(name: 'Rahul Menon', phone: '+91 98765 10003', note: 'Interested in demo', status: CallStatus.done),
      CallRecord(name: 'Priya Das', phone: '+91 98765 10004', note: 'Follow up tomorrow', status: CallStatus.scheduled),
      CallRecord(name: 'Vikram Rao', phone: '+91 98765 10005', note: 'New enquiry', status: CallStatus.pending),
    ],
  ),
  CallListData(
    title: 'Follow Up',
    subtitle: 'Customers to contact again',
    color: const Color(0xFF7B61FF),
    calls: [
      CallRecord(name: 'Meera Thomas', phone: '+91 98765 20001', note: 'Asked for details', status: CallStatus.pending),
      CallRecord(name: 'Arjun Kumar', phone: '+91 98765 20002', note: 'Discuss pricing', status: CallStatus.done),
      CallRecord(name: 'Sneha Joseph', phone: '+91 98765 20003', note: 'Call next week', status: CallStatus.scheduled),
      CallRecord(name: 'Kiran Patel', phone: '+91 98765 20004', note: 'Follow-up call', status: CallStatus.pending),
    ],
  ),
  CallListData(
    title: 'Customer Calls',
    subtitle: 'Existing customer contacts',
    color: const Color(0xFF16A675),
    calls: [
      CallRecord(name: 'David George', phone: '+91 98765 30001', note: 'Service feedback', status: CallStatus.done),
      CallRecord(name: 'Nisha Pillai', phone: '+91 98765 30002', note: 'Renewal reminder', status: CallStatus.pending),
      CallRecord(name: 'Joseph Mathew', phone: '+91 98765 30003', note: 'Support follow-up', status: CallStatus.scheduled),
      CallRecord(name: 'Fathima Ali', phone: '+91 98765 30004', note: 'Customer check-in', status: CallStatus.done),
    ],
  ),
];

// -----------------------------------------------------------------------------
// 5. DASHBOARD
// -----------------------------------------------------------------------------

class DashboardScreen extends StatelessWidget {
  final String username;
  final String email;

  const DashboardScreen({
    super.key,
    required this.username,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    final total = demoCallLists.fold<int>(0, (sum, item) => sum + item.total);
    final pending = demoCallLists.fold<int>(0, (sum, item) => sum + item.pending);
    final done = demoCallLists.fold<int>(0, (sum, item) => sum + item.done);
    final scheduled =
        demoCallLists.fold<int>(0, (sum, item) => sum + item.scheduled);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      drawer: CalleyDrawer(username: username, email: email),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, ${username.isEmpty ? 'User' : username}!',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: calleyNavy,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Here is your calling activity',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: SummaryCard(title: 'Total Calls', value: '$total', icon: Icons.call, color: calleyBlue)),
                  const SizedBox(width: 10),
                  Expanded(child: SummaryCard(title: 'Pending', value: '$pending', icon: Icons.pending_actions, color: Colors.orange)),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: SummaryCard(title: 'Done', value: '$done', icon: Icons.check_circle_outline, color: Colors.green)),
                  const SizedBox(width: 10),
                  Expanded(child: SummaryCard(title: 'Scheduled', value: '$scheduled', icon: Icons.schedule, color: Colors.purple)),
                ],
              ),
              const SizedBox(height: 24),
              SectionHeading(
                title: 'Call Statistics',
                action: 'View',
                onAction: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StatisticsScreen(username: username, email: email),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              const WeeklyCallsChart(),
              const SizedBox(height: 24),
              SectionHeading(
                title: 'Calling Lists',
                action: 'View All',
                onAction: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CallingListsScreen(
                        username: username,
                        email: email,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              ...demoCallLists.map(
                (list) => CallListCard(
                  list: list,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CallListDetailsScreen(list: list),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: const Color(0xFFF6F8FC),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback onAction;

  const SectionHeading({
    super.key,
    required this.title,
    required this.action,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
        ),
        TextButton(onPressed: onAction, child: Text(action)),
      ],
    );
  }
}

class CallListCard extends StatelessWidget {
  final CallListData list;
  final VoidCallback onTap;

  const CallListCard({super.key, required this.list, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: const Color(0xFFF7F8FC),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: list.color.withValues(alpha: 0.12),
          child: Icon(Icons.call, color: list.color),
        ),
        title: Text(list.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${list.total} contacts • ${list.pending} pending'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 6. CALLING LISTS
// -----------------------------------------------------------------------------

class CallingListsScreen extends StatelessWidget {
  final String username;
  final String email;

  const CallingListsScreen({
    super.key,
    required this.username,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calling Lists')),
      drawer: CalleyDrawer(username: username, email: email),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Select a list to view its calls',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 14),
          ...demoCallLists.map(
            (list) => CallListCard(
              list: list,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CallListDetailsScreen(list: list),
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

// -----------------------------------------------------------------------------
// 7. CALL LIST DETAILS WITH PENDING / DONE / SCHEDULED TABS
// -----------------------------------------------------------------------------

class CallListDetailsScreen extends StatefulWidget {
  final CallListData list;

  const CallListDetailsScreen({super.key, required this.list});

  @override
  State<CallListDetailsScreen> createState() => _CallListDetailsScreenState();
}

class _CallListDetailsScreenState extends State<CallListDetailsScreen> {
  List<CallRecord> get calls => widget.list.calls;

  List<CallRecord> recordsFor(CallStatus status) {
    return calls.where((record) => record.status == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.list.title),
          bottom: TabBar(
            labelColor: calleyBlue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: calleyBlue,
            tabs: [
              Tab(text: 'Pending (${widget.list.pending})'),
              Tab(text: 'Done (${widget.list.done})'),
              Tab(text: 'Scheduled (${widget.list.scheduled})'),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F8FF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  MiniCount(label: 'Total', count: widget.list.total),
                  MiniCount(label: 'Pending', count: widget.list.pending),
                  MiniCount(label: 'Done', count: widget.list.done),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  CallRecordsTab(
                    records: recordsFor(CallStatus.pending),
                    emptyText: 'No pending calls',
                    actionText: 'Mark done',
                    onAction: (record) {
                      setState(() => record.status = CallStatus.done);
                    },
                  ),
                  CallRecordsTab(
                    records: recordsFor(CallStatus.done),
                    emptyText: 'No completed calls',
                    actionText: 'Undo',
                    onAction: (record) {
                      setState(() => record.status = CallStatus.pending);
                    },
                  ),
                  CallRecordsTab(
                    records: recordsFor(CallStatus.scheduled),
                    emptyText: 'No scheduled calls',
                    actionText: 'Move to pending',
                    onAction: (record) {
                      setState(() => record.status = CallStatus.pending);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MiniCount extends StatelessWidget {
  final String label;
  final int count;

  const MiniCount({super.key, required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$count', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: calleyNavy)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class CallRecordsTab extends StatelessWidget {
  final List<CallRecord> records;
  final String emptyText;
  final String actionText;
  final ValueChanged<CallRecord> onAction;

  const CallRecordsTab({
    super.key,
    required this.records,
    required this.emptyText,
    required this.actionText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inbox_outlined, size: 54, color: Colors.grey),
            const SizedBox(height: 12),
            Text(emptyText, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: records.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final record = records[index];
        return Card(
          elevation: 0,
          color: const Color(0xFFF7F8FC),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: calleyBlue.withValues(alpha: 0.12),
              child: const Icon(Icons.person, color: calleyBlue),
            ),
            title: Text(record.name, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('${record.phone}\n${record.note}'),
            isThreeLine: true,
            trailing: PopupMenuButton<String>(
              tooltip: 'Change call status',
              onSelected: (_) => onAction(record),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'action', child: Text(actionText)),
              ],
            ),
          ),
        );
      },
    );
  }
}

// -----------------------------------------------------------------------------
// 8. STATISTICS
// -----------------------------------------------------------------------------

class StatisticsScreen extends StatelessWidget {
  final String username;
  final String email;

  const StatisticsScreen({
    super.key,
    required this.username,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    final pending = demoCallLists.fold<int>(0, (sum, item) => sum + item.pending);
    final done = demoCallLists.fold<int>(0, (sum, item) => sum + item.done);
    final scheduled =
        demoCallLists.fold<int>(0, (sum, item) => sum + item.scheduled);

    return Scaffold(
      appBar: AppBar(title: const Text('Call Statistics')),
      drawer: CalleyDrawer(username: username, email: email),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Call Overview',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: calleyNavy),
            ),
            const SizedBox(height: 18),
            const WeeklyCallsChart(),
            const SizedBox(height: 24),
            const Text(
              'Call Status',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 210,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 3,
                  centerSpaceRadius: 38,
                  sections: [
                    PieChartSectionData(value: pending.toDouble(), color: Colors.orange, title: '$pending', radius: 55, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    PieChartSectionData(value: done.toDouble(), color: Colors.green, title: '$done', radius: 55, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    PieChartSectionData(value: scheduled.toDouble(), color: Colors.purple, title: '$scheduled', radius: 55, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const StatusLegend(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class WeeklyCallsChart extends StatelessWidget {
  const WeeklyCallsChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: const Color(0xFFF7F8FC),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Calls this week',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 170,
              child: BarChart(
                BarChartData(
                  maxY: 100,
                  minY: 0,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  barGroups: [
                    barGroup(0, 35),
                    barGroup(1, 55),
                    barGroup(2, 42),
                    barGroup(3, 72),
                    barGroup(4, 60),
                    barGroup(5, 85),
                    barGroup(6, 48),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mon', style: TextStyle(color: Colors.grey)),
                Text('Tue', style: TextStyle(color: Colors.grey)),
                Text('Wed', style: TextStyle(color: Colors.grey)),
                Text('Thu', style: TextStyle(color: Colors.grey)),
                Text('Fri', style: TextStyle(color: Colors.grey)),
                Text('Sat', style: TextStyle(color: Colors.grey)),
                Text('Sun', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData barGroup(int x, double value) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value,
          color: calleyBlue,
          width: 18,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }
}

class StatusLegend extends StatelessWidget {
  const StatusLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      alignment: WrapAlignment.center,
      spacing: 18,
      runSpacing: 10,
      children: [
        LegendItem(color: Colors.orange, label: 'Pending'),
        LegendItem(color: Colors.green, label: 'Done'),
        LegendItem(color: Colors.purple, label: 'Scheduled'),
      ],
    );
  }
}

class LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const LegendItem({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 5, backgroundColor: color),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// 9. DRAWER / PROFILE
// -----------------------------------------------------------------------------

class CalleyDrawer extends StatelessWidget {
  final String username;
  final String email;

  const CalleyDrawer({
    super.key,
    required this.username,
    required this.email,
  });

  void openPage(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
              color: calleyBlue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 36, color: calleyBlue),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    username.isEmpty ? 'Calley User' : username,
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    email.isEmpty ? 'user@example.com' : email,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Registered: Demo account',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard_outlined),
              title: const Text('Dashboard'),
              onTap: () => openPage(
                context,
                DashboardScreen(username: username, email: email),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.call_outlined),
              title: const Text('Calling Lists'),
              onTap: () => openPage(
                context,
                CallingListsScreen(username: username, email: email),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: const Text('Statistics'),
              onTap: () => openPage(
                context,
                StatisticsScreen(username: username, email: email),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('About Get Calley'),
              onTap: () {
                Navigator.pop(context);
                showDemoMessage(context, 'Get Calley - Flutter assignment');
              },
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Get Calley • Demo UI',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// COMMON WIDGETS
// -----------------------------------------------------------------------------

ButtonStyle primaryButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: calleyBlue,
    foregroundColor: Colors.white,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}


void showDemoMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
