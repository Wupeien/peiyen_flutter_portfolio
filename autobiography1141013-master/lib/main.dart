import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// 初始化AudioPlayer並設置循環播放模式
final player = AudioPlayer()..setReleaseMode(ReleaseMode.loop);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 應用標題
      title: '吳培恩的個人檔案',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 底部導航欄的頁面列表
  final tabs = [
    Screen1(),
    const Screen2(),
    const Screen3(),
    const Screen4(),
  ];

  int previousIndex = 0;
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // AppBar標題
        title: const Text("吳培恩的個人檔案"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        // 修改底部導航欄背景色為淺綠色像草地
        backgroundColor: Colors.lightGreen.shade300,
        selectedItemColor: Colors.white,
        selectedFontSize: 18,
        unselectedFontSize: 14,
        iconSize: 30,
        currentIndex: currentIndex,
        items: [
          // 第一個 Tab: 自我介紹
          BottomNavigationBarItem(
            icon: currentIndex == 0
                ? Image.asset('assets/a1.png', width: 40, height: 40)
                : Image.asset('assets/a11.png', width: 30, height: 30),
            label: "自我介紹",
          ),
          // 第二個 Tab: 大學歷程
          BottomNavigationBarItem(
            icon: currentIndex == 1
                ? Image.asset('assets/a2.png', width: 40, height: 40)
                : Image.asset('assets/a21.png', width: 30, height: 30),
            label: "大學歷程",
          ),
          // 第三個 Tab: 學習計畫
          BottomNavigationBarItem(
            icon: currentIndex == 2
                ? Image.asset('assets/a3.jpg', width: 40, height: 40)
                : Image.asset('assets/a31.jpg', width: 30, height: 30),
            label: "學習計畫",
          ),
          // 第四個 Tab: 專業方向
          BottomNavigationBarItem(
            icon: currentIndex == 3
                ? Image.asset('assets/a4.png', width: 40, height: 40)
                : Image.asset('assets/a41.png', width: 30, height: 30),
            label: "專業方向",
          ),
        ],
        onTap: (index) {
          setState(() {
            previousIndex = currentIndex;
            currentIndex = index;

            // 處理音頻播放邏輯
            player.stop();
            String audioFile;
            switch (index) {
              case 0:
                audioFile = "1.mp3";
                break;
              case 1:
                audioFile = "2.mp3";
                break;
              case 2:
                audioFile = "3.mp3";
                break;
              case 3:
                audioFile = "4.mp3";
                break;
              default:
                return;
            }
            player.play(AssetSource(audioFile));
          });
        },
      ),
    );
  }
}

// ----------------------------------------------------
// Screen1: 自我介紹
// ----------------------------------------------------

class Screen1 extends StatelessWidget {
  Screen1({super.key});

  final String s1 = "我是吳培恩，目前是資工系三年級的學生。"
      "我在高中時發現數位邏輯非常有趣，對數學也蠻擅長的，所以便在高三統測後決定走向資訊工程系，對邏輯以及運算方面更有長進。"
      "除了專業學習外，我的課外活動有許多：我喜很歡彈奏鋼琴和吉他，讓我感到平靜而且紓壓；同時，我也很喜歡運動，特別是羽球，和騎車。在休閒沒事的時候就會和朋友相約去打羽球，藉著運動保持健康和正常的體態，也會一起騎車想受熱血青春的感覺。";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // 標題
          const Padding(
            padding: EdgeInsets.fromLTRB(30, 20, 30, 20),
            child: Text(
              "關於我 (About Me)",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepPurple),
            ),
          ),
          // 自傳部分
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.fromLTRB(30, 0, 30, 30),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 3),
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [
                BoxShadow(color: Color.fromARGB(255, 179, 179, 179), offset: Offset(6, 6)),
              ],
            ),
            child: Text(
              s1,
              style: const TextStyle(fontSize: 18, height: 1.5),
            ),
          ),
          const SizedBox(height: 25),
          // 興趣愛好 Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // 圖片 1: 羽球 (可點擊，跳轉到 mybadminton.jpg)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ImageViewerScreen(
                        imagePath: 'assets/mybadminton.jpg', // 修正為 .jpg
                        title: '打羽球的照片',
                      ),
                    ),
                  );
                },
                child: _buildInterestContainer(context, 'assets/badminton.png', '羽球'),
              ),
              // 圖片 2: 鋼琴 (可點擊，跳轉到 mypiano.jpg)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ImageViewerScreen(
                        imagePath: 'assets/mypiano.jpg', // 修正為 .jpg
                        title: '彈鋼琴的照片',
                      ),
                    ),
                  );
                },
                child: _buildInterestContainer(context, 'assets/piano.jpg', '音樂'),
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // 輔助函數：建立興趣愛好圖片容器
  Widget _buildInterestContainer(BuildContext context, String assetPath, String label) {
    return Column(
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.amber, width: 3, style: BorderStyle.solid),
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(image: AssetImage(assetPath), fit: BoxFit.cover),
            boxShadow: const [
              BoxShadow(color: Colors.grey, blurRadius: 4, offset: Offset(2, 2)),
            ],
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
        )
      ],
    );
  }
}

// ----------------------------------------------------
// ImageViewerScreen: 顯示單張大圖的新頁面
// ----------------------------------------------------
class ImageViewerScreen extends StatelessWidget {
  final String imagePath;
  final String title;

  const ImageViewerScreen({super.key, required this.imagePath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Stack(
        children: [
          Center(
            child: Image.asset(imagePath, fit: BoxFit.contain), // 顯示指定圖片
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: FloatingActionButton.extended(
              onPressed: () {
                Navigator.pop(context); // 返回上一頁
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text("返回"),
              backgroundColor: Colors.blueAccent.withOpacity(0.8),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}


// ----------------------------------------------------
// Screen2: 大學歷程
// ----------------------------------------------------

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              '🎓 大學精彩歷程 💡', // 標題更改
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
          ),
          const Divider(height: 30, thickness: 2, color: Colors.blueAccent),

          // 大一歷程
          _buildExperienceSection(context, '大一：探索與志工服務', Icons.school, [
            '參與「唱詩分享社」：透過社團活動，培養團隊合作和表達能力。',
            '台北國際滑冰大賽志工：體驗大型活動的運作，學習服務精神與溝通協調。',
            '紮實的程式設計基礎：奠定資工領域的核心能力。',
          ], Colors.lightBlue),

          const SizedBox(height: 20),

          // 大二歷程
          _buildExperienceSection(context, '大二：跨域實作與技能深化', Icons.code, [
            '跨校區選修實作課程：學習「車床」技術，了解機械加工基礎。',
            '跨校區選修實作課程：學習「3D繪圖」實作，將虛擬設計具體化。',
            '核心課程學習：深入掌握資料結構、微處理機等資工核心知識。',
          ], Colors.teal),

          const SizedBox(height: 20),

          // 大三歷程 (現階段)
          _buildExperienceSection(context, '大三：專題與應用實戰', Icons.construction, [
            '專題製作課程：正在積極製作專題，將所學應用於實務項目，提升解決問題能力。',
            '演算法與作業系統：強化專業深度，準備迎戰畢業與未來挑戰。',
            '實習規劃：準備履歷與作品集，尋找業界實習機會。',
          ], Colors.orange),
        ],
      ),
    );
  }

  // 輔助函式 (使用 withOpacity 避免 shade 錯誤)
  Widget _buildExperienceSection(BuildContext context, String title, IconData icon, List<String> details, Color color) {
    return Card(
      elevation: 4,
      color: color.withOpacity(0.1),
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: Icon(icon, color: color, size: 30),
        title: Text(
            title,
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color.withOpacity(0.9)
            )
        ),
        children: details.map((detail) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 16, 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.star, size: 16, color: color.withOpacity(0.7)),
              const SizedBox(width: 8),
              Expanded(child: Text(detail, style: const TextStyle(fontSize: 16, height: 1.5))),
            ],
          ),
        )).toList(),
      ),
    );
  }
}

// ----------------------------------------------------
// Screen3: 學習計畫
// ----------------------------------------------------

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              "大學四年精進計畫 🎯",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
          ),
          const Divider(height: 30, thickness: 2, color: Colors.tealAccent),

          // 大一時期計畫
          _buildPlanSection(context, '大一時期 (基礎穩固)', Icons.looks_one, [
            "1. 紮實的程式設計基礎 (C/C++)",
            "2. 學好英文，爭取多益證照",
            "3. 組合語言與硬體概念入門",
            "4. 建立良好的人際關係與社團經驗",
          ], Colors.lightBlue.shade50),

          const SizedBox(height: 20),

          // 大二時期計畫
          _buildPlanSection(context, '大二時期 (核心深化)', Icons.looks_two, [
            "1. 掌握資料結構，理解其優劣勢",
            "2. 深入理解離散數學及線性代數",
            "3. 增進微處理機概念，完成小型嵌入式專案",
          ], Colors.amber.shade50),

          const SizedBox(height: 20),

          // 大三時期計畫 (您的目前階段)
          _buildPlanSection(context, '大三時期 (專業衝刺)', Icons.looks_3, [
            "1. 開始專題製作精進團隊合作能力",
            "2. 深入學習演算法並參加至少一項程式設計競賽",
            "3. 規劃實習，提前接觸業界技術與文化",
          ], Colors.purple.shade50),

          const SizedBox(height: 20),

          // 大四時期計畫 (未來展望)
          _buildPlanSection(context, '大四時期 (畢業/未來展望)', Icons.looks_4, [
            "1. 完成高品質的畢業專題報告及作品集",
            "2. 決定未來方向：準備研究所考試或專注於就業準備",
            "3. 持續精進英文和專業知識，特別關注新興技術 (如 Flutter 或 AI/ML 框架)",
          ], Colors.green.shade50),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // 輔助函數：建立一個有標題和計畫列表的卡片區塊
  Widget _buildPlanSection(BuildContext context, String title, IconData icon, List<String> plans, Color cardColor) {
    return Card(
      elevation: 6,
      color: cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 30, color: Colors.redAccent),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
              ],
            ),
            const Divider(color: Colors.black26),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: plans.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle_outline, size: 18, color: Colors.blue),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          plans[index],
                          style: const TextStyle(fontSize: 18, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// Screen4: 專業方向
// ----------------------------------------------------

class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              '🚀 未來的專業方向與目標 🎯',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.indigo),
            ),
          ),
          const Divider(height: 30, thickness: 2, color: Colors.indigoAccent),

          _buildFutureGoalCard(
            context,
            '軟體開發工程師 (Software Engineer)',
            '專注於應用程式開發或後端系統建構，特別是對使用 C++ 或 Java 進行高效率的系統設計感興趣。',
            Icons.engineering,
            Colors.blue,
          ),
          _buildFutureGoalCard(
            context,
            '全端或前端工程師 (Full-stack/Frontend)',
            '利用在資工系學習的邏輯與演算法基礎，結合 HTML/CSS/JavaScript 或新興框架 (如 Flutter)，投入開發使用者介面友善的 Web 或 App 應用。',
            Icons.web,
            Colors.green,
          ),
          _buildFutureGoalCard(
            context,
            '進階研究 (Graduate School)',
            '考慮畢業後攻讀資訊工程研究所，在特定領域 (例如演算法分析、網路安全或人工智慧) 進行更深入的學術研究。',
            Icons.book,
            Colors.redAccent,
          ),
        ],
      ),
    );
  }

  Widget _buildFutureGoalCard(BuildContext context, String title, String description, IconData icon, Color color) {
    return Card(
      elevation: 6,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Icon(icon, size: 40, color: color),
        title: Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(description, style: const TextStyle(fontSize: 16)),
        ),
        isThreeLine: true,
      ),
    );
  }
}