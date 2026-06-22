// [1단계] 앱을 만드는 데 필요한 구글의 기본 디자인(Material) 키트를 가져온다.
import 'package:flutter/material.dart';

// [2단계] 앱의 진짜 시작점! 프로그램이 가장 먼저 실행하는 함수(main)이다.
void main() {
  // MyApp이라는 이름의 도면을 가지고 진짜 앱을 구동(run)시킨다.
  runApp(const MyApp());
}

// [3단계] 앱의 전반적인 테마와 뼈대를 설정하는 큰 틀(위젯)이다.
class MyApp extends StatelessWidget {
  // 클래스가 생성될 때 사용하는 고유 식별자(주민등록번호 같은 것)이다.
  const MyApp({super.key});

  // Flutter가 이 틀을 화면에 그릴 때(build) 호출하는 함수이다.
  @override
  Widget build(BuildContext context) {
    // 구글 Material 디자인 기반의 앱을 만들겠다고 선언한다.
    return MaterialApp(
      // 스마트폰 멀티태스킹 창 등에 표시될 앱의 이름이다.
      title: 'Flutter Demo',
      // 앱의 전체적인 색상이나 스타일(테마)을 결정한다.
      theme: ThemeData(
        // 파란색(blue)을 기준 씨앗(Seed)으로 삼아 어울리는 색상들을 자동으로 생성한다.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        // 최신 디자인 가이드라인인 Material 3 버전을 사용하겠다고 설정한다.
        useMaterial3: true,
      ),
      // 앱을 켰을 때 가장 먼저 보여줄 첫 화면(Home)을 지정한다.
      home: const MyHomePage(title: 'Flutter 데모 첫 화면'),
    );
  }
}

// [4단계] 데이터나 화면의 숫자가 '계속 바뀔 수 있는' 동적인 첫 화면이다.
class MyHomePage extends StatefulWidget {
  // 화면을 만들 때 제목(title) 데이터를 필수로 받도록 설정한다.
  const MyHomePage({super.key, required this.title});

  // 위에서 받은 제목 텍스트를 저장해두는 주머니(변수)이다.
  final String title;

  // StatefulWidget은 자신의 상태(State)를 관리할 실무자 클래스를 연결해준다.
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// [5단계] 첫 화면의 실제 데이터 변화와 화면 그리기를 담당하는 실무자 클래스이다.
class _MyHomePageState extends State<MyHomePage> {
  // 화면에 보여줄 카운트 숫자를 저장하는 변수이다. (초기값 0)
  int _counter = 0;

  // 버튼을 눌렀을 때 실행할 함수(기능)를 정의한다.
  void _incrementCounter() {
    // ⭐️ 중요! Flutter에게 "데이터가 바뀌었으니 화면 새로고침해!"라고 신호를 준다.
    setState(() {
      // 카운트 변수의 값을 1 증가시킨다.
      _counter++;
    });
  }

  // 실무자가 실제로 눈에 보이는 화면을 구성하는(build) 구역이다.
  @override
  Widget build(BuildContext context) {
    // Scaffold는 상단바, 본문, 떠 있는 버튼 등 앱의 기본 레이아웃 뼈대를 제공한다.
    return Scaffold(
      // 앱의 맨 윗부분에 들어가는 상단 타이틀 바를 만든다.
      appBar: AppBar(
        // 아까 테마에서 만든 파란색 계열의 색상을 상단바 배경색으로 가져온다.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // 아까 주머니에 저장해둔 제목(title) 텍스트를 상단바에 글자로 띄운다.
        title: Text(widget.title),
        // 상단바의 제목 글자를 가운데 정렬한다.
        centerTitle: true,
      ),
      // 상단바를 제외한 나머지 가운데 본문 영역(body)이다.
      body: Center(
        // 구성요소들을 위에서 아래로 세로 한 줄로 나열하는 기둥(Column)을 세운다.
        child: Column(
          // 세로 기둥 안에 들어갈 자식들을 정가운데(Center)로 모은다.
          mainAxisAlignment: MainAxisAlignment.center,
          // 기둥 안에 들어갈 여러 개의 위젯(글자 등) 목록이다.
          children: <Widget>[
            // 화면에 변하지 않는 고정된 안내 텍스트를 띄운다.
            const Text(
              '버튼을 누른 횟수:',
              // 글씨 크기를 18픽셀로 지정한다.
              style: TextStyle(fontSize: 18),
            ),
            // 계속해서 변하는 카운트(_counter) 숫자를 문자로 출력한다.
            Text(
              '$_counter',
              // 숫자를 크고 아름답게 꾸미는 스타일 설정이다.
              style: const TextStyle(
                fontSize: 48, // 글씨 크기 48픽셀
                fontWeight: FontWeight.bold, // 글씨 두껍게
                color: Colors.blue, // 글씨 색상은 파란색
              ),
            ),
          ],
        ),
      ),
      // 화면 우측 하단에 둥둥 떠 있는 동그란 액션 버튼을 만든다.
      floatingActionButton: FloatingActionButton(
        // 버튼을 터치했을 때, 위에서 만든 _incrementCounter 함수를 실행한다.
        onPressed: _incrementCounter,
        // 버튼을 길게 누르면 뜨는 설명용 툴팁 텍스트이다.
        tooltip: 'Increment',
        // 버튼 정중앙에 더하기(+) 모양의 아이콘을 박아넣는다.
        child: const Icon(Icons.add),
      ),
    );
  }
}
