import 'package:flutter/material.dart';
import 'ml_api_service.dart';

void main() => runApp(const MindGardenApp());

const forest = Color(0xFF234B3B);
const sage = Color(0xFF8FAE91);
const cream = Color(0xFFF6F3E9);
const ink = Color(0xFF26372F);

class MindGardenApp extends StatelessWidget {
  const MindGardenApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Mind Garden',
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(seedColor: forest, surface: cream),
      fontFamily: 'Roboto', appBarTheme: const AppBarTheme(backgroundColor: cream, foregroundColor: ink, elevation: 0)),
    home: const WelcomeScreen(),
  );
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Padding(
    padding: const EdgeInsets.all(26), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Spacer(),
      Container(width: 94, height: 94, decoration: BoxDecoration(color: const Color(0xFFE4EBDD), borderRadius: BorderRadius.circular(30)), child: const Icon(Icons.spa_rounded, size: 54, color: forest)),
      const SizedBox(height: 28), const Text('Grow gently.\nLive intentionally.', style: TextStyle(fontSize: 38, height: 1.12, fontWeight: FontWeight.w800, color: forest)),
      const SizedBox(height: 16), const Text('A calmer way to build habits, nurture your goals, and watch your progress bloom.', style: TextStyle(fontSize: 16, height: 1.55, color: Color(0xFF68756B))),
      const Spacer(),
      SizedBox(width: double.infinity, height: 56, child: FilledButton(style: FilledButton.styleFrom(backgroundColor: forest, foregroundColor: Colors.white), onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainShell())), child: const Text('Start growing', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)))),
      const SizedBox(height: 18), const Center(child: Text('SMALL STEPS. MEANINGFUL GROWTH.', style: TextStyle(letterSpacing: 1.5, fontSize: 10, color: sage, fontWeight: FontWeight.w700))),
      const SizedBox(height: 14),
    ]))));
}

class MainShell extends StatefulWidget { const MainShell({super.key}); @override State<MainShell> createState() => _MainShellState(); }
class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomeScreen(), HabitsScreen(), GardenScreen(), InsightsScreen()];
  @override Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: index, children: pages),
    bottomNavigationBar: NavigationBar(backgroundColor: Colors.white, indicatorColor: const Color(0xFFE3EBDD), selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v), destinations: const [
      NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
      NavigationDestination(icon: Icon(Icons.check_circle_outline), selectedIcon: Icon(Icons.check_circle), label: 'Habits'),
      NavigationDestination(icon: Icon(Icons.local_florist_outlined), selectedIcon: Icon(Icons.local_florist), label: 'My Garden'),
      NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Insights'),
    ]));
}

class PageTitle extends StatelessWidget { final String eyebrow, title, subtitle; const PageTitle(this.eyebrow,this.title,this.subtitle,{super.key});
  @override Widget build(BuildContext context)=>Column(crossAxisAlignment: CrossAxisAlignment.start,children:[Text(eyebrow.toUpperCase(),style:const TextStyle(color:sage,fontWeight:FontWeight.w800,letterSpacing:1.6,fontSize:11)),const SizedBox(height:7),Text(title,style:const TextStyle(color:forest,fontWeight:FontWeight.w800,fontSize:29)),const SizedBox(height:6),Text(subtitle,style:const TextStyle(color:Color(0xFF748077),fontSize:14))]); }

class HomeScreen extends StatelessWidget { const HomeScreen({super.key});
 @override Widget build(BuildContext context)=>SafeArea(child:ListView(padding:const EdgeInsets.fromLTRB(22,18,22,28),children:[
  Row(children:[const CircleAvatar(backgroundColor:Color(0xFFE3EBDD),child:Icon(Icons.spa,color:forest)),const SizedBox(width:10),const Expanded(child:Text('Mind Garden',style:TextStyle(color:forest,fontWeight:FontWeight.w800,fontSize:18))),IconButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const ProfileScreen())),icon:const Icon(Icons.account_circle_outlined,color:forest,size:28))]),
  const SizedBox(height:25),const Text('Good morning,',style:TextStyle(color:Color(0xFF78847A),fontSize:16)),const Text('let’s help you bloom.',style:TextStyle(color:forest,fontWeight:FontWeight.w800,fontSize:28)),const SizedBox(height:20),
  Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:forest,borderRadius:BorderRadius.circular(24)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Row(children:[Icon(Icons.wb_sunny_outlined,color:Color(0xFFE4D9B8)),SizedBox(width:8),Text('YOUR DAILY GROWTH',style:TextStyle(color:Color(0xFFD5E1D3),fontSize:11,letterSpacing:1.4,fontWeight:FontWeight.bold))]),const SizedBox(height:14),const Text('You’re showing up for yourself.',style:TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.w700)),const SizedBox(height:7),const Text('Every little action is a seed. Keep going.',style:TextStyle(color:Color(0xFFD5E1D3))),const SizedBox(height:18),ClipRRect(borderRadius:BorderRadius.circular(20),child:const LinearProgressIndicator(value:.65,minHeight:9,backgroundColor:Color(0xFF557365),color:Color(0xFFC5D5B9)),),const SizedBox(height:8),const Text('65% of today completed',style:TextStyle(color:Color(0xFFD5E1D3),fontSize:12))])),
  const SizedBox(height:24),const SectionHeading('Today’s habits','3 of 5 complete'),const SizedBox(height:10),const HabitTile(title:'Drink 8 glasses of water',detail:'Stay hydrated',icon:Icons.water_drop,done:true),const HabitTile(title:'Read for 20 minutes',detail:'Feed your curiosity',icon:Icons.menu_book,done:true),const HabitTile(title:'Take a mindful walk',detail:'Move with intention',icon:Icons.directions_walk,done:false),
  const SizedBox(height:22),const SectionHeading('Your garden','A little progress every day'),const SizedBox(height:10),Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:const Color(0xFFE6EDDF),borderRadius:BorderRadius.circular(22)),child:const Row(children:[Text('🌱',style:TextStyle(fontSize:46)),SizedBox(width:14),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('Your garden is growing',style:TextStyle(color:forest,fontWeight:FontWeight.w800,fontSize:16)),SizedBox(height:5),Text('Complete habits to help your plants flourish.',style:TextStyle(color:Color(0xFF657569),fontSize:13))]))]))
 ])); }

class SectionHeading extends StatelessWidget {final String title,sub;const SectionHeading(this.title,this.sub,{super.key});@override Widget build(BuildContext context)=>Row(children:[Expanded(child:Text(title,style:const TextStyle(fontSize:19,fontWeight:FontWeight.w800,color:forest))),Text(sub,style:const TextStyle(color:Color(0xFF849087),fontSize:11))]);}

class HabitTile extends StatefulWidget {final String title,detail;final IconData icon;final bool done;const HabitTile({super.key,required this.title,required this.detail,required this.icon,required this.done});@override State<HabitTile> createState()=>_HabitTileState();}
class _HabitTileState extends State<HabitTile>{late bool checked;@override void initState(){super.initState();checked=widget.done;}@override Widget build(BuildContext context)=>Container(margin:const EdgeInsets.only(bottom:9),padding:const EdgeInsets.all(13),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17)),child:Row(children:[Container(width:42,height:42,decoration:BoxDecoration(color:const Color(0xFFEAF0E6),borderRadius:BorderRadius.circular(13)),child:Icon(widget.icon,color:forest)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(widget.title,style:TextStyle(fontWeight:FontWeight.w700,color:ink,decoration:checked?TextDecoration.lineThrough:null)),Text(widget.detail,style:const TextStyle(color:Color(0xFF8A958C),fontSize:12))])),Checkbox(value:checked,activeColor:forest,onChanged:(v)=>setState(()=>checked=v??false))]));}

class HabitsScreen extends StatelessWidget {const HabitsScreen({super.key});@override Widget build(BuildContext context)=>SafeArea(child:ListView(padding:const EdgeInsets.all(22),children:[const PageTitle('Build your rhythm','Daily habits','Consistency is kinder than perfection.'),const SizedBox(height:22),const SectionHeading('Your routine','Today'),const SizedBox(height:12),...const [HabitTile(title:'Drink 8 glasses of water',detail:'Wellness · Every day',icon:Icons.water_drop,done:true),HabitTile(title:'Read 20 minutes',detail:'Learning · Every day',icon:Icons.menu_book,done:true),HabitTile(title:'Walk 6,000 steps',detail:'Movement · Every day',icon:Icons.directions_walk,done:false),HabitTile(title:'Sleep before 11 PM',detail:'Rest · Weekdays',icon:Icons.bedtime,done:false),HabitTile(title:'Write a gratitude note',detail:'Mindfulness · Every day',icon:Icons.edit_note,done:true)],const SizedBox(height:16),FilledButton.icon(style:FilledButton.styleFrom(backgroundColor:forest,padding:const EdgeInsets.all(16)),onPressed:()=>showDialog(context:context,builder:(_)=>const AlertDialog(title:Text('New habit'),content:Text('Your habit planner is ready to personalize. Add a habit in the full project setup.'),)),icon:const Icon(Icons.add),label:const Text('Create a habit'))]));}

class GardenScreen extends StatelessWidget {const GardenScreen({super.key});@override Widget build(BuildContext context)=>SafeArea(child:ListView(padding:const EdgeInsets.all(22),children:[const PageTitle('Your living progress','My Garden','Each completed habit helps your garden grow.'),const SizedBox(height:18),Container(height:220,decoration:BoxDecoration(borderRadius:BorderRadius.circular(25),gradient:const LinearGradient(colors:[Color(0xFFE4EDDF),Color(0xFFD2E1D0)])),child:const Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Text('🌳',style:TextStyle(fontSize:100)),Text('A garden in progress',style:TextStyle(color:forest,fontSize:17,fontWeight:FontWeight.w800)),Text('Your consistency is taking root.',style:TextStyle(color:Color(0xFF68796D)))]))),const SizedBox(height:20),const SectionHeading('Garden collection','3 plants'),const SizedBox(height:10),const PlantCard(emoji:'🌿',name:'The Resilient Fern',desc:'Your wellness habits'),const PlantCard(emoji:'🌻',name:'The Sunny Bloom',desc:'Your learning habits'),const PlantCard(emoji:'🌱',name:'The New Sprout',desc:'Your newest routine') ]));}
class PlantCard extends StatelessWidget {final String emoji,name,desc;const PlantCard({super.key,required this.emoji,required this.name,required this.desc});@override Widget build(BuildContext context)=>Container(margin:const EdgeInsets.only(bottom:10),padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17)),child:Row(children:[Text(emoji,style:const TextStyle(fontSize:35)),const SizedBox(width:14),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(name,style:const TextStyle(color:forest,fontWeight:FontWeight.w800)),Text(desc,style:const TextStyle(color:Color(0xFF859087),fontSize:12))]),const Spacer(),const Icon(Icons.chevron_right,color:sage)]));}

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});
  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  final fields = <String, TextEditingController>{
    'prev_week_rate': TextEditingController(text: '0.70'),
    'prev_avg_sleep': TextEditingController(text: '7'),
    'prev_avg_steps': TextEditingController(text: '7000'),
    'prev_avg_exercise': TextEditingController(text: '30'),
    'prev_avg_caffeine': TextEditingController(text: '150'),
    'prev_avg_mood': TextEditingController(text: '3'),
    'prev_avg_productivity': TextEditingController(text: '7'),
    'prev_rate_mean3': TextEditingController(text: '0.65'),
    'prev_rate_mean_all': TextEditingController(text: '0.60'),
    'sleep_hours': TextEditingController(text: '7'),
    'screen_time_hours': TextEditingController(text: '4'),
    'steps': TextEditingController(text: '7000'),
    'exercise_minutes': TextEditingController(text: '30'),
    'caffeine_mg': TextEditingController(text: '150'),
    'bedtime_num': TextEditingController(text: '5'),
  };

  bool loading = false;
  String? error;
  Map<String, dynamic>? adherenceResult;
  Map<String, dynamic>? productivityResult;

  double value(String key) => double.parse(fields[key]!.text.trim());

  Future<void> runPredictions() async {
    FocusScope.of(context).unfocus();
    setState(() { loading = true; error = null; });
    try {
      final a = await MlApiService.predictAdherence(
        prevWeekRate: value('prev_week_rate'),
        prevAvgSleep: value('prev_avg_sleep'),
        prevAvgSteps: value('prev_avg_steps'),
        prevAvgExercise: value('prev_avg_exercise'),
        prevAvgCaffeine: value('prev_avg_caffeine'),
        prevAvgMood: value('prev_avg_mood'),
        prevAvgProductivity: value('prev_avg_productivity'),
        prevRateMean3: value('prev_rate_mean3'),
        prevRateMeanAll: value('prev_rate_mean_all'),
      );
      final p = await MlApiService.predictProductivity(
        sleepHours: value('sleep_hours'),
        screenTimeHours: value('screen_time_hours'),
        steps: value('steps'),
        exerciseMinutes: value('exercise_minutes'),
        caffeineMg: value('caffeine_mg'),
        bedtimeNum: value('bedtime_num'),
      );
      if (!mounted) return;
      setState(() { adherenceResult = a; productivityResult = p; });
    } catch (e) {
      if (!mounted) return;
      setState(() { error = 'Could not get predictions. Check that the ML server is running and the phone can reach it.\\n$e'; });
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Widget numberField(String key, String label, {String? hint}) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: TextField(
      controller: fields[key],
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label, helperText: hint,
        filled: true, fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
      ),
    ),
  );

  Widget section(String title, String subtitle, List<Widget> children) => Container(
    padding: const EdgeInsets.all(16),
    margin: const EdgeInsets.only(bottom: 14),
    decoration: BoxDecoration(color: const Color(0xFFE7EDE1), borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(color: forest, fontSize: 17, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(subtitle, style: const TextStyle(color: Color(0xFF657569), fontSize: 12)),
      const SizedBox(height: 14), ...children,
    ]),
  );

  Widget resultCard(String title, String valueText, String detail) => Container(
    width: double.infinity, margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(color: Color(0xFF748077), fontSize: 12)),
      const SizedBox(height: 5),
      Text(valueText, style: const TextStyle(color: forest, fontSize: 25, fontWeight: FontWeight.w800)),
      Text(detail, style: const TextStyle(color: Color(0xFF748077), fontSize: 12)),
    ]),
  );

  @override
  void dispose() {
    for (final c in fields.values) { c.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: ListView(padding: const EdgeInsets.all(22), children: [
      const PageTitle('Understand your patterns', 'Your insights', 'Get predictions from the trained Mind Garden models.'),
      const SizedBox(height: 18),
      section('Habit adherence model', 'Enter the previous-week and historical averages. Rates are fractions from 0 to 1.', [
        numberField('prev_week_rate', 'Previous week adherence rate', hint: '0.70 means 70%'),
        numberField('prev_avg_sleep', 'Previous average sleep (hours)'),
        numberField('prev_avg_steps', 'Previous average steps'),
        numberField('prev_avg_exercise', 'Previous average exercise (minutes)'),
        numberField('prev_avg_caffeine', 'Previous average caffeine (mg)'),
        numberField('prev_avg_mood', 'Previous average mood (dataset scale)'),
        numberField('prev_avg_productivity', 'Previous average productivity (dataset scale)'),
        numberField('prev_rate_mean3', 'Mean adherence over last 3 weeks', hint: '0 to 1'),
        numberField('prev_rate_mean_all', 'Mean adherence over all history', hint: '0 to 1'),
      ]),
      section('Productivity model', 'Enter today’s lifestyle measurements. Use the bedtime_num encoding from your training notebook.', [
        numberField('sleep_hours', 'Sleep (hours)'),
        numberField('screen_time_hours', 'Screen time (hours)'),
        numberField('steps', 'Steps'),
        numberField('exercise_minutes', 'Exercise (minutes)'),
        numberField('caffeine_mg', 'Caffeine (mg)'),
        numberField('bedtime_num', 'Bedtime numeric value', hint: 'Must use the same conversion as the notebook'),
      ]),
      SizedBox(width: double.infinity, child: FilledButton.icon(
        style: FilledButton.styleFrom(backgroundColor: forest, padding: const EdgeInsets.all(16)),
        onPressed: loading ? null : runPredictions,
        icon: loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.auto_awesome),
        label: Text(loading ? 'Analyzing...' : 'Generate AI predictions'),
      )),
      if (error != null) ...[
        const SizedBox(height: 12),
        Text(error!, style: const TextStyle(color: Colors.red, fontSize: 12)),
      ],
      if (adherenceResult != null && productivityResult != null) ...[
        const SizedBox(height: 20),
        const Text('Your model results', style: TextStyle(color: forest, fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        resultCard('Predicted next-week habit adherence', '${adherenceResult!['percentage']}%', 'Linear Regression model'),
        resultCard('Predicted productivity level', '${productivityResult!['prediction']}', 'XGBoost classification model'),
        Text('Class probabilities: ${(productivityResult!['probabilities'] as Map).entries.map((e) => '${e.key}: ${(e.value * 100).toStringAsFixed(1)}%').join(' · ')}',
          style: const TextStyle(color: Color(0xFF748077), fontSize: 12)),
      ],
      const SizedBox(height: 14),
      const Text('Predictions are estimates from the supplied measurements and the trained models; they are not medical advice.', style: TextStyle(color: Color(0xFF89948B), fontSize: 11)),
    ]),
  );
}

class MetricCard extends StatelessWidget{final String value,label;const MetricCard({super.key,required this.value,required this.label});@override Widget build(BuildContext context)=>Expanded(child:Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(value,style:const TextStyle(color:forest,fontWeight:FontWeight.w800,fontSize:27)),Text(label,style:const TextStyle(color:Color(0xFF859087),fontSize:12))])));}
class BarDay extends StatelessWidget{final String day;final double amount;const BarDay(this.day,this.amount,{super.key});@override Widget build(BuildContext context)=>Column(mainAxisAlignment:MainAxisAlignment.end,children:[Container(width:22,height:100*amount,decoration:BoxDecoration(color:sage,borderRadius:BorderRadius.circular(8))),const SizedBox(height:7),Text(day,style:const TextStyle(color:Color(0xFF859087),fontSize:11))]);}
class ProfileScreen extends StatelessWidget{const ProfileScreen({super.key});@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Your profile')),body:const Padding(padding:EdgeInsets.all(22),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[CircleAvatar(radius:34,backgroundColor:Color(0xFFE3EBDD),child:Icon(Icons.person,color:forest,size:35)),SizedBox(height:18),Text('Your Mind Garden',style:TextStyle(fontSize:24,color:forest,fontWeight:FontWeight.w800)),SizedBox(height:8),Text('A personal space to nurture your routines, goals, and wellbeing.',style:TextStyle(color:Color(0xFF718076),height:1.5))])));}
