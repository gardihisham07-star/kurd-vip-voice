import 'package:flutter/material.dart';

void main() => runApp(const KurdVipApp());

class KurdVipApp extends StatefulWidget {
  const KurdVipApp({super.key});
  @override
  State<KurdVipApp> createState() => _KurdVipAppState();
}

class _KurdVipAppState extends State<KurdVipApp> {
  String lang = 'ku';
  void setLang(String value) => setState(() => lang = value);
  @override
  Widget build(BuildContext context) {
    final rtl = lang != 'en';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KURD VIP',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090611),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9B35F5),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: Directionality(
        textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
        child: MainShell(lang: lang, onLanguageChanged: setLang),
      ),
    );
  }
}

const purple = Color(0xFF8B2CF5);
const gold = Color(0xFFFFD36A);
const card = Color(0xFF171027);
const border = Color(0xFF59317F);

String tr(String lang, String key) {
  const words = {
    'ku': {
      'home':'سەرەتا','rooms':'ژوورەکان','messages':'نامەکان','profile':'پرۆفایل',
      'welcome':'بەخێربێیت بۆ KURD VIP','tagline':'هاوڕێی نوێ بدۆزەرەوە، گفتوگۆ بکە',
      'popular':'ژوورە بەناوبانگەکان','top':'بەکارهێنەرانی بەناوبانگ',
      'music':'ژووری میوزیک','vip':'ژووری VIP','games':'ژووری یاری','friends':'ژووری هاوڕێیان',
      'online':'بەشداربووی ئۆنلاین','join':'بچۆ ژوورەوە','seeAll':'هەمووی ببینە',
      'gifts':'گیفتە شاهانەکان','lion':'شێری زێڕین','peacock':'تاووسی شاهانە',
      'panther':'پلەنگی ڕەش','eagle':'هەڵۆی شاهانە','settings':'ڕێکخستن',
      'language':'زمان','admin':'پانێڵی بەڕێوەبەر','edit':'دەستکاریکردنی پرۆفایل',
      'send':'ناردن','type':'نامەکەت بنووسە','demo':'ئەمە تاقیکردنەوەی ناوخۆییە؛ چات و دەنگی ڕاستەقینە هێشتا پەیوەست نەکراوە.',
      'wallet':'جزدان','vipPage':'ئەندامێتی VIP','chooseLang':'زمان هەڵبژێرە',
    },
    'ar': {
      'home':'الرئيسية','rooms':'الغرف','messages':'الرسائل','profile':'الملف الشخصي',
      'welcome':'مرحباً بك في KURD VIP','tagline':'تعرّف على أصدقاء جدد وتحدث',
      'popular':'الغرف الشائعة','top':'الأعضاء المميزون',
      'music':'غرفة الموسيقى','vip':'غرفة VIP','games':'غرفة الألعاب','friends':'غرفة الأصدقاء',
      'online':'متصل الآن','join':'دخول الغرفة','seeAll':'عرض الكل',
      'gifts':'الهدايا الملكية','lion':'الأسد الذهبي','peacock':'الطاووس الملكي',
      'panther':'الفهد الأسود','eagle':'النسر الملكي','settings':'الإعدادات',
      'language':'اللغة','admin':'لوحة الإدارة','edit':'تعديل الملف الشخصي',
      'send':'إرسال','type':'اكتب رسالتك','demo':'هذه نسخة تجريبية محلية؛ الدردشة والصوت الحقيقيان غير متصلين بعد.',
      'wallet':'المحفظة','vipPage':'عضوية VIP','chooseLang':'اختر اللغة',
    },
    'en': {
      'home':'Home','rooms':'Rooms','messages':'Messages','profile':'Profile',
      'welcome':'Welcome to KURD VIP','tagline':'Meet new friends and talk',
      'popular':'Popular Rooms','top':'Top Members',
      'music':'Music Room','vip':'VIP Room','games':'Game Room','friends':'Friends Room',
      'online':'online members','join':'Join Room','seeAll':'See all',
      'gifts':'Royal Gifts','lion':'Golden Lion','peacock':'Royal Peacock',
      'panther':'Black Panther','eagle':'Royal Eagle','settings':'Settings',
      'language':'Language','admin':'Admin Panel','edit':'Edit Profile',
      'send':'Send','type':'Type your message','demo':'Local demo only; real chat and voice are not connected yet.',
      'wallet':'Wallet','vipPage':'VIP Membership','chooseLang':'Choose language',
    },
  };
  return words[lang]?[key] ?? words['en']![key] ?? key;
}

class MainShell extends StatefulWidget {
  final String lang;
  final ValueChanged<String> onLanguageChanged;
  const MainShell({super.key, required this.lang, required this.onLanguageChanged});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  String? activeRoom;
  final messages = <String>[];
  final input = TextEditingController();

  @override
  void dispose() { input.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final pages = [
      home(l), rooms(l), chat(l), profile(l),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF10091C),
        title: const Row(children: [
          Icon(Icons.workspace_premium, color: gold, size: 29),
          SizedBox(width: 8),
          Text('KURD ', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
          Text('VIP', style: TextStyle(color: gold, fontWeight: FontWeight.w900)),
        ]),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
        ],
      ),
      body: activeRoom == null ? pages[tab] : roomView(l),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        backgroundColor: const Color(0xFF120B20),
        indicatorColor: purple.withOpacity(.3),
        onDestinationSelected: (v) => setState(() { tab = v; activeRoom = null; }),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), label: tr(l,'home')),
          NavigationDestination(icon: const Icon(Icons.groups_outlined), label: tr(l,'rooms')),
          NavigationDestination(icon: const Icon(Icons.chat_bubble_outline), label: tr(l,'messages')),
          NavigationDestination(icon: const Icon(Icons.person_outline), label: tr(l,'profile')),
        ],
      ),
    );
  }

  Widget home(String l) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(20), height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(colors: [Color(0xFF4C1685), Color(0xFF160C2B)]),
          border: Border.all(color: gold.withOpacity(.6)),
        ),
        child: Row(children: [
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('👑 KURD VIP', style: TextStyle(color: gold, fontSize: 25, fontWeight: FontWeight.w900)),
            SizedBox(height: 9),
            Text('Chat • Share • Enjoy', style: TextStyle(fontSize: 13)),
            SizedBox(height: 12),
            Text('🇹🇯  Kurdistan', style: TextStyle(fontSize: 17)),
          ])),
          const Text('🦁', style: TextStyle(fontSize: 75)),
        ]),
      ),
      const SizedBox(height: 23),
      sectionTitle(tr(l,'popular')),
      const SizedBox(height: 12),
      GridView.count(
        crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1.5, mainAxisSpacing: 10, crossAxisSpacing: 10,
        children: [
          roomTile(l,'music','🎙️', '3.5K'),
          roomTile(l,'vip','👑','2.8K'),
          roomTile(l,'games','🎮','1.9K'),
          roomTile(l,'friends','💜','1.7K'),
        ],
      ),
      const SizedBox(height: 22),
      sectionTitle(tr(l,'top')),
      const SizedBox(height: 12),
      const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        Member(emoji:'👸',name:'Queen',level:'Lv.120'),
        Member(emoji:'🤴',name:'King',level:'Lv.115'),
        Member(emoji:'🦅',name:'Hero',level:'Lv.110'),
        Member(emoji:'🌹',name:'Sara',level:'Lv.105'),
      ]),
      const SizedBox(height: 22),
      sectionTitle(tr(l,'gifts')),
      const SizedBox(height: 12),
      Row(children: [
        giftTile(l,'🦁','lion','500'),
        giftTile(l,'🦚','peacock','800'),
        giftTile(l,'🐆','panther','1200'),
        giftTile(l,'🦅','eagle','900'),
      ]),
      const SizedBox(height: 12),
      Text(tr(l,'demo'), style: const TextStyle(color: Colors.white54, fontSize: 12)),
    ],
  );

  Widget roomTile(String l,String key,String emoji,String count) => InkWell(
    onTap: () => setState(() => activeRoom = tr(l,key)),
    child: Container(
      decoration: BoxDecoration(color: card,borderRadius: BorderRadius.circular(17),border: Border.all(color:border)),
      padding: const EdgeInsets.all(13),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(emoji,style: const TextStyle(fontSize: 28)),
        Text(tr(l,key),style: const TextStyle(fontWeight: FontWeight.bold)),
        Text('🟢 $count ${tr(l,'online')}',style: const TextStyle(color: Colors.white60,fontSize: 10)),
      ]),
    ),
  );

  Widget rooms(String l) => ListView(padding: const EdgeInsets.all(16),children: [
    sectionTitle(tr(l,'rooms')),
    const SizedBox(height: 14),
    for(final item in [('music','🎙️','3.5K'),('vip','👑','2.8K'),('games','🎮','1.9K'),('friends','💜','1.7K')])
      Padding(padding: const EdgeInsets.only(bottom: 10),child: roomTile(l,item.$1,item.$2,item.$3)),
  ]);

  Widget chat(String l) => ListView(padding: const EdgeInsets.all(16),children: [
    sectionTitle(tr(l,'messages')), const SizedBox(height: 12),
    for(final item in [('🌹','Sara','Hello!'),('🤴','King','Welcome to the room'),('🦅','Hero','See you soon')])
      Card(color:card,child:ListTile(leading: CircleAvatar(backgroundColor:purple,child:Text(item.$1)),title:Text(item.$2),subtitle:Text(item.$3),trailing:const Icon(Icons.chevron_right))),
    Text(tr(l,'demo'),style:const TextStyle(color:Colors.white54,fontSize:12)),
  ]);

  Widget profile(String l) => ListView(padding: const EdgeInsets.all(16),children: [
    Container(padding: const EdgeInsets.all(22),decoration:BoxDecoration(color:card,borderRadius:BorderRadius.circular(20),border:Border.all(color:border)),
      child: const Column(children:[CircleAvatar(radius:42,backgroundColor:purple,child:Text('👑',style:TextStyle(fontSize:38))),SizedBox(height:12),Text('KURD VIP Member',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),Text('ID: 1000001',style:TextStyle(color:Colors.white54)),SizedBox(height:12),Text('♛ VIP',style:TextStyle(color:gold,fontWeight:FontWeight.bold))])),
    const SizedBox(height:14),
    ListTile(leading:const Icon(Icons.edit,color:gold),title:Text(tr(l,'edit'))),
    ListTile(leading:const Icon(Icons.account_balance_wallet,color:gold),title:Text(tr(l,'wallet'))),
    ListTile(leading:const Icon(Icons.workspace_premium,color:gold),title:Text(tr(l,'vipPage'))),
    ListTile(leading:const Icon(Icons.admin_panel_settings,color:gold),title:Text(tr(l,'admin'))),
    ListTile(leading:const Icon(Icons.settings,color:gold),title:Text(tr(l,'settings')),onTap:()=>showSettings()),
  ]);

  Widget roomView(String l) => ListView(padding: const EdgeInsets.all(16),children: [
    TextButton.icon(onPressed:()=>setState(()=>activeRoom=null),icon:const Icon(Icons.arrow_back),label:Text(tr(l,'rooms'))),
    Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:card,borderRadius:BorderRadius.circular(20),border:Border.all(color:border)),
      child:Column(children:[const Text('🦁',style:TextStyle(fontSize:80)),Text(activeRoom!,style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:12),const Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:[Member(emoji:'🤴',name:'Host',level:''),Member(emoji:'👸',name:'Co-host',level:''),Member(emoji:'🦅',name:'Guest',level:'')]),const SizedBox(height:18),FilledButton.icon(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(tr(l,'demo')))),icon:const Icon(Icons.mic),label:Text(tr(l,'join')))])),
    const SizedBox(height:16),
    Text(tr(l,'messages'),style:const TextStyle(fontWeight:FontWeight.bold,fontSize:18)),
    ...messages.map((m)=>ListTile(title:Text(m))),
    Row(children:[Expanded(child:TextField(controller:input,decoration:InputDecoration(hintText:tr(l,'type'),filled:true,fillColor:card,border:OutlineInputBorder(borderRadius:BorderRadius.circular(14))))),IconButton(onPressed:(){setState((){if(input.text.trim().isNotEmpty){messages.add(input.text.trim());input.clear();}});},icon:const Icon(Icons.send,color:gold))]),
    const SizedBox(height:12),Text(tr(l,'demo'),style:const TextStyle(color:Colors.white54,fontSize:12)),
  ]);

  Widget sectionTitle(String title) => Row(children:[Container(width:4,height:23,decoration:BoxDecoration(color:purple,borderRadius:BorderRadius.circular(4))),const SizedBox(width:9),Text(title,style:const TextStyle(fontSize:19,fontWeight:FontWeight.w800))]);

  Widget giftTile(String l,String emoji,String key,String price) => Expanded(child:Container(margin:const EdgeInsets.symmetric(horizontal:3),padding:const EdgeInsets.symmetric(vertical:12,horizontal:3),decoration:BoxDecoration(color:card,borderRadius:BorderRadius.circular(14),border:Border.all(color:border)),child:Column(children:[Text(emoji,style:const TextStyle(fontSize:29)),const SizedBox(height:5),Text(tr(l,key),textAlign:TextAlign.center,style:const TextStyle(fontSize:10,fontWeight:FontWeight.bold)),Text('🪙 $price',style:const TextStyle(color:gold,fontSize:10))])));

  void showSettings() {
    showModalBottomSheet(context:context,backgroundColor:card, builder:(ctx)=>SafeArea(child:Column(mainAxisSize:MainAxisSize.min,children:[
      Padding(padding:const EdgeInsets.all(16),child:Text(tr(widget.lang,'chooseLang'),style:const TextStyle(fontWeight:FontWeight.bold,fontSize:18))),
      ListTile(leading:const Text('☀️'),title:const Text('کوردی (سۆرانی)'),onTap:(){widget.onLanguageChanged('ku');Navigator.pop(ctx);}),
      ListTile(leading:const Text('🇮🇶'),title:const Text('العربية'),onTap:(){widget.onLanguageChanged('ar');Navigator.pop(ctx);}),
      ListTile(leading:const Text('🇬🇧'),title:const Text('English'),onTap:(){widget.onLanguageChanged('en');Navigator.pop(ctx);}),
      const SizedBox(height:12),
    ])));
  }
}

class Member extends StatelessWidget {
  final String emoji,name,level;
  const Member({super.key,required this.emoji,required this.name,required this.level});
  @override Widget build(BuildContext context)=>Column(children:[
    CircleAvatar(radius:25,backgroundColor:purple,child:Text(emoji,style:const TextStyle(fontSize:23))),
    const SizedBox(height:5),Text(name,style:const TextStyle(fontSize:11,fontWeight:FontWeight.bold)),
    if(level.isNotEmpty)Text(level,style:const TextStyle(fontSize:10,color:gold)),
  ]);
}
