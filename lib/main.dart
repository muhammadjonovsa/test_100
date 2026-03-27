import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const QuizScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Question {
  final String savol;
  final List<String> variantlar;
  final String togriJavob;

  Question({
    required this.savol,
    required this.variantlar,
    required this.togriJavob,
  });
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentIndex = 0;
  int score = 0;
  String? selectedAnswer;
  List<String>? shuffledOptions;

  final List<Question> questions = [
    Question(
      savol: "Psixologik xizmat qanday maqsadda amalga oshiriladi?",
      variantlar: [
        "Shaxsning ijtimoiy va psixologik muammolarini hal qilish",
        "Boshqa mutaxassislarga yordam berish",
        "Qo‘llanmalarni to‘plash",
        "Shaxsning darajasini aniqlash",
      ],
      togriJavob: "Shaxsning ijtimoiy va psixologik muammolarini hal qilish",
    ),
    Question(
      savol: "Psixologik xizmat qanday turlarga bo‘linadi?",
      variantlar: [
        "Konsultativ, psixoterapevtik, psixologik diagnostika",
        "Ijtimoiy va tibbiy",
        "Texnologik va gumanitar",
        "Talabalar va yoshlar",
      ],
      togriJavob: "Konsultativ, psixoterapevtik, psixologik diagnostika",
    ),
    Question(
      savol: "Psixokorreksiya – bu …?",
      variantlar: [
        "Bu inson psixologiyasidagi yoki hulqidagi kamchiliklarni mahsus psixologik vositalar yordamida psixologik ta’sir ko‘rsatishga yo‘naltirilgan tadbirlar sistemasi",
        "Bu baxtsiz hodisalar oqibatida orttirilgan jismoniy kamchiliklarni to‘g‘rilashga yo‘naltirilgan tadbirlar sistemasi",
        "Bu ahloqni tuzatish muassasalaridagi o‘smirlarning xulq-atvorini to‘g‘rilashga yo‘naltirilgan tadbirlar sistemasi",
        "To‘g‘ri javob yo‘q",
      ],
      togriJavob: "Bu inson psixologiyasidagi yoki hulqidagi kamchiliklarni mahsus psixologik vositalar yordamida psixologik ta’sir ko‘rsatishga yo‘naltirilgan tadbirlar sistemasi",
    ),
    Question(
      savol: "Psixologik xizmatda konsultativ yordam qanday funksiyani bajaradi?",
      variantlar: [
        "Mijozga eng yaxshi qarorlarni topishga yordam berish",
        "Shaxsning tartibini belgilovchi sharoit yaratish",
        "Yangiliklar yaratish",
        "Umumiy bilimlar berish",
      ],
      togriJavob: "Mijozga eng yaxshi qarorlarni topishga yordam berish",
    ),
    Question(
      savol: "Mijozning psixoemosional holatiga qanday ta’sir ko‘rsatish mumkin?",
      variantlar: [
        "Psixoterapevtik yordam orqali",
        "Qo‘llanmalar orqali",
        "Har kuni telefon orqali",
        "Faqat tabiiy davolash usullari bilan",
      ],
      togriJavob: "Psixoterapevtik yordam orqali",
    ),
    Question(
      savol: "Psixologik diagnostikadan foydalanish maqsadi qanday?",
      variantlar: [
        "Mijozning shaxsiy xususiyatlarini tushunish",
        "Mijozнинг jismoniy holatini aniqlash",
        "Ijtimoiy muammolarni hal qilish",
        "Aybdorlik hissidan qochish",
      ],
      togriJavob: "Mijozning shaxsiy xususiyatlarini tushunish",
    ),
    Question(
      savol: "“Aktiv tinglash” qanday usulni anglatadi?",
      variantlar: [
        "Mijozning so‘zlariga to‘liq e’tibor berish",
        "Mijozning fikrlariga izoh berish",
        "Mijozni tanqid qilish",
        "Mijozga tez javob berish",
      ],
      togriJavob: "Mijozning so‘zlariga to‘liq e’tibor berish",
    ),
    Question(
      savol: "Psixologik xizmatlarda maxfiylikning ahamiyati qanday?",
      variantlar: [
        "Mijozning shaxsiy ma’lumotlari xavfsizligi va ishonchini saqlash",
        "Har kimga mijoz haqida ma’lumot berish",
        "Mijozning nomini jamoatga oshkor qilish",
        "Mijozga ixtiyoriy ma’lumot berish",
      ],
      togriJavob: "Mijozning shaxsiy ma’lumotlari xavfsizligi va ishonchini saqlash",
    ),
    Question(
      savol: "Psixologik xizmat qanday usullarni o‘z ichiga oladi?",
      variantlar: [
        "Psixoterapiya, treninglar, test",
        "Tabiiy davolash",
        "Kitob o‘qish",
        "Internet orqali muammolarni hal qilish",
      ],
      togriJavob: "Psixoterapiya, treninglar, test",
    ),
    Question(
      savol: "Gumanistik yo‘nalish asoschisi?",
      variantlar: [
        "Maslou",
        "Adler",
        "Ayzenk",
        "Lazarus",
      ],
      togriJavob: "Maslou",
    ),
    Question(
      savol: "Mijoz bilan ishlashda psixologning asosiy vazifasi nima?",
      variantlar: [
        "Mijozning shaxsini tushunish va muammosini hal qilish",
        "Mijozga psixologik bilimlar berish",
        "Mijozni tanqid qilish",
        "Mijozni jamoaga tanishtirish",
      ],
      togriJavob: "Mijozning shaxsini tushunish va muammosini hal qilish",
    ),
    Question(
      savol: "Psixologik yordam qaysi hollarda ko‘rsatilishi mumkin?",
      variantlar: [
        "Ijtimoiy muammolar va stressda",
        "Faqat psixologning xohishiga ko‘ra",
        "Faqat bolalar uchun",
        "O‘quvchilarga bilim berish",
      ],
      togriJavob: "Ijtimoiy muammolar va stressda",
    ),
    Question(
      savol: "Konsultativ psixologik xizmatlar qanday ko‘nikmalarni talab etadi?",
      variantlar: [
        "Mijozga so‘z bergan holda, uni to‘g‘ri tushunish",
        "Mijozga psixologik bilimlar berish",
        "Ma’noni aniqlashtirish va tushuntirishga mo‘ljallangan umumlashtirish",
        "To‘g‘ri javob yo‘q",
      ],
      togriJavob: "Mijozga so‘z bergan holda, uni to‘g‘ri tushunish",
    ),
    Question(
      savol: "Qaysi yo‘nalishda mijozning o‘z harakatlari va hulqi ustidan nazorati - bu mijozga ta’sir etishning asosiy metodi bo‘lib hisoblanadi?",
      variantlar: [
        "Bixevioristik yo‘nalish",
        "Psixodinamik yo‘nalishda",
        "Klientga yo‘naltirilgan yo‘nalishda",
        "Konsultativ yo‘nalishda",
      ],
      togriJavob: "Bixevioristik yo‘nalish",
    ),
    Question(
      savol: "Psixologik yordam ko‘rsatishda qanday etik prinsiplar muhim?",
      variantlar: [
        "Maxfiylik va ishonch",
        "Yangi resurslarni izlash",
        "Muammo yechimining taklifi",
        "Muloqatda to‘siqlarni yengish",
      ],
      togriJavob: "Maxfiylik va ishonch",
    ),
    Question(
      savol: "Psixologik diagnostika qachon amalga oshiriladi?",
      variantlar: [
        "Mijozning yoki shaxsning muammosini aniqlash uchun",
        "Psixodinamik yo‘nalishda muammosini aniqlash uchun",
        "Bixevioristik yo‘nalishda muammosini aniqlash uchun",
        "Barcha javoblar to‘g‘ri",
      ],
      togriJavob: "Mijozning yoki shaxsning muammosini aniqlash uchun",
    ),
    Question(
      savol: "Psixologik xizmat qaysi yoshdagi shaxslar uchun ko‘rsatiladi?",
      variantlar: [
        "Har qanday yoshdagi",
        "3-7 yoshdagi",
        "8-13 yoshdagi",
        "14-18 yoshdagi",
      ],
      togriJavob: "Har qanday yoshdagi",
    ),
    Question(
      savol: "Psixologik treninglarda ishlash uchun qanday yordam berish mumkin?",
      variantlar: [
        "Yangi ko‘nikmalarni o‘rgatish",
        "Yangi resurslarni izlash",
        "Muammo yechimining taklifi",
        "Muloqatda to‘siqlarni yengish",
      ],
      togriJavob: "Yangi ko‘nikmalarni o‘rgatish",
    ),
    Question(
      savol: "Test va diagnostikadan qanday usullarda foydalaniladi?",
      variantlar: [
        "Psixometriya va anketa metodlari",
        "Kuzatish va anketa metodlari",
        "Psixometriya va suhbat metodlari",
        "Kuzatish va psixometriya metodlari",
      ],
      togriJavob: "Psixometriya va anketa metodlari",
    ),
    Question(
      savol: "Amerika maktablarida aqliy taraqqiyot koeffitsentini aniqlash keng tarqalib, bu esa keyinchalik qaysi xizmatning rivojlanishiga olib keldi?",
      variantlar: [
        "“Gaydens” xizmati",
        "Kognitiv psixoterapiya xizmati",
        "Aholiga xizmat qilish",
        "Maslahat berish xizmati",
      ],
      togriJavob: "“Gaydens” xizmati",
    ),
    Question(
      savol: "Psixologik xizmatlarning qaysi turi insonlar orasida ijtimoiy muammolarni hal qilishga yordam beradi?",
      variantlar: [
        "Konsultativ psixologik xizmatlar",
        "Davolash psixologiyasi",
        "Tahlil va tahdid psixologi",
        "Rivojlanish psixologi",
      ],
      togriJavob: "Konsultativ psixologik xizmatlar",
    ),
    Question(
      savol: "Psixologik xizmat AQSHda nechinchi yillardan boshlab rivojlana boshladi?",
      variantlar: [
        "1800 yillar",
        "1890 yillar",
        "1950 yillar",
        "1960 yillar",
      ],
      togriJavob: "1800 yillar",
    ),
    Question(
      savol: "“Psixologik diagnostika” nimani anglatadi?",
      variantlar: [
        "Shaxsning psixologiyasini va muammolarini aniqlash",
        "Psixologning bilimlarini oshirish",
        "Mutaxassisning professional qobiliyatlarini baholash",
        "Oiladagi avlodlarni o‘rganish",
      ],
      togriJavob: "Shaxsning psixologiyasini va muammolarini aniqlash",
    ),
    Question(
      savol: "Qaysi fan rivojlanayotgan va o‘sayotgan shaxsning barcha biologik va ijtimoiy xususiyatlarini o‘rganadi?",
      variantlar: [
        "Pedologiya",
        "Oila psixologiyasi",
        "Ijtimoiy psixologiya",
        "Psixologik maslahat",
      ],
      togriJavob: "Pedologiya",
    ),
    Question(
      savol: "Psixologik xizmat faoliyatining asosiy qoidalari haqidagi Nizom qaysi ta’lim muassasalarida psixologik xizmat faoliyatini tashkil etish tartibini belgilaydi?",
      variantlar: [
        "Umumiy o‘rta va o‘rta maxsus ta’lim muassasalari",
        "Oliy ta’lim muassasalari",
        "O‘rta maxsus ta’lim muassasalari",
        "Barcha ta’lim muassasalari",
      ],
      togriJavob: "Umumiy o‘rta va o‘rta maxsus ta’lim muassasalari",
    ),
    Question(
      savol: "Psixologik xizmat faoliyatining qaysi yo‘nalishida pedagogik jamoa, sinf rahbarlari va ota-onalarning psixologik savodxonligini oshirish maqsad qilinadi?",
      variantlar: [
        "Psixologik ma’rifat va tashviqot",
        "Psixologik korreksiya",
        "Psixologik profilaktika",
        "Psixologik maslahat",
      ],
      togriJavob: "Psixologik ma’rifat va tashviqot",
    ),
    Question(
      savol: "Umumiy o‘rta va o‘rta maxsus davlat ta’lim muassasalarida psixologik xizmat faoliyatini tashkil etish to‘g‘risida nizom nechinchi yil qabul qilingan?",
      variantlar: [
        "2019 yil 12 iyul",
        "2020 yil 10 may",
        "2017 yil 8 dekabr",
        "2015 yil 1 oktabr",
      ],
      togriJavob: "2019 yil 12 iyul",
    ),
    Question(
      savol: "Psixologik xizmat faoliyatining asosiy yo‘nalishlari qanday?",
      variantlar: [
        "Psixologik-pedagogik tashxis, profilaktika, korreksiya",
        "Psixologik mashqlar, individual maslahat, kasb tanlash",
        "Psixologik konsultasiya, pedagogik trening, ijtimoiy moslashuv",
        "Psixologik diagnostika, korresiya, profilaktika",
      ],
      togriJavob: "Psixologik-pedagogik tashxis, profilaktika, korreksiya",
    ),
    Question(
      savol: "Psixologik xizmatning qaysi yo‘nalishi o‘quvchilarga kasb va ta’lim muassasasini tanlashga yordam beradi?",
      variantlar: [
        "Kasb-hunarga yo‘naltirish",
        "Psixologik maslahat",
        "Psixologik profilaktika",
        "Psixologik korreksiya",
      ],
      togriJavob: "Kasb-hunarga yo‘naltirish",
    ),
    Question(
      savol: "Psixologik xizmat faoliyatida pedagog xodimlar bilan birgalikda qanday ishlar amalga oshiriladi?",
      variantlar: [
        "O‘quvchilarning psixologik holati va ijtimoiy moslashuvini kuzatish",
        "O‘quvchilarga sport bilan shug‘ullanishni o‘rgatish",
        "Korreksion mashg‘ulotlar o‘tkazish",
        "O‘quvchilar၏ shaxsiy salohiyatini baholash",
      ],
      togriJavob: "O‘quvchilarning psixologik holati va ijtimoiy moslashuvini kuzatish",
    ),
    Question(
      savol: "Psixologik xizmat faoliyatiga mas’ul bo‘lgan odam kim?",
      variantlar: [
        "Psixologik xizmat rahbari",
        "Pedagogika mutaxassisi",
        "Ta’lim muassasasi rahbari",
        "Tibbiyot mutaxassisi",
      ],
      togriJavob: "Psixologik xizmat rahbari",
    ),
    Question(
      savol: "Umumiy o‘rta va o‘rta maxsus davlat ta’lim muassasalarida psixologik xizmat faoliyatini tashkil etishning aniq maqsadi qanday?",
      variantlar: [
        "O‘quvchilarнинг ma’naviy va aqliy rivojlanishini ta’minlash",
        "O‘quvchilarнинг kasbiy qobiliyatlarini to‘g‘ri yo‘naltirish",
        "Ta’lim jarayonini samarali tashkil etish",
        "Pedagogik jamoalarda sog‘lom muhit yaratish",
      ],
      togriJavob: "O‘quvchilarning ma’naviy va aqliy rivojlanishini ta’minlash",
    ),
    Question(
      savol: "Psixologik xizmat faoliyatini tashkil etishda pedagoglar va ota-onalar bilan qanday aloqalar o‘rnatish kerak?",
      variantlar: [
        "Oilaviy munosabatlar, shaxsiy gigiena va sog‘lom turmushga oid maslahatlar berish orqali",
        "Ota-onalarni tanishtirish orqali",
        "Ta’lim muassasasidagi mavjud qoidalar asosida",
        "Yoshlar bilan ishlashni tashkil qilish orqali",
      ],
      togriJavob: "Oilaviy munosabatlar, shaxsiy gigiena va sog‘lom turmushga oid maslahatlar berish orqali",
    ),
    Question(
      savol: "Umumiy o‘rta va o‘rta maxsus davlat ta’lim muassasalarida psixologik xizmat kadrlarining ish rejasi qaysi organ tomonidan tasdiqlanadi?",
      variantlar: [
        "Pedagogik kengash",
        "O‘zbekiston Respublikasi Xalq ta’limi vazirligi",
        "Respublika tashxis markazi",
        "Ta’lim muassasasi rahbariyati",
      ],
      togriJavob: "Pedagogik kengash",
    ),
    Question(
      savol: "Professional psixologнинг axborot saqlash bilan bog‘liq bo‘lgan asosiy qoidalaridan biri?",
      variantlar: [
        "Konfidensiallik (maxfiylik)",
        "Paradoks",
        "Konfrontatsiya",
        "Qayta shakllantirish",
      ],
      togriJavob: "Konfidensiallik (maxfiylik)",
    ),
    Question(
      savol: "Psixologik xizmatнинг qaysi yo‘nalishida ijtimoiy muammolarga asoslangan tadbirlar o‘tkaziladi?",
      variantlar: [
        "Psixologik profilaktika",
        "Psixologik korreksiya",
        "Kognitiv psixologiya",
        "Psixologik maslahat",
      ],
      togriJavob: "Psixologik profilaktika",
    ),
    Question(
      savol: "Professional psixologlarga maqsad qo‘yish qay tarzda amalga oshiriladi?",
      variantlar: [
        "Professional psixolog-consultant mijozga ma’lum maqsadlarga ularning o‘zlari etishishlariga yordam berishga harakat qiladi",
        "Professional psixolog-consultant maslahatda umuman maqsad qo‘ymaydi",
        "Professional psixolog-consultant mijozga o‘zining shaxsiy maqsadlarini singdirishga harakat qiladi, mijoz istaklarini inobatga olmaydi",
        "To‘g‘ri javob yo‘q",
      ],
      togriJavob: "Professional psixolog-consultant mijozga ma’lum maqsadlarga ularning o‘zlari etishishlariga yordam berishga harakat qiladi",
    ),
    Question(
      savol: "Umumiy o‘rta va o‘rta maxsus davlat ta’lim muassasalarida psixologik xizmatni qanday shart-sharoitlarda tashkil etish talab etiladi?",
      variantlar: [
        "Psixologik xizmat rahbarinin nazoratida",
        "Ota-onalar va pedagoglar bilan hamkorlik orqali",
        "Ta’lim muassasasinin ustavi asosida",
        "Psixologik xizmat uchun o‘rnatilgan maxsus ta’lim dasturlari orqali",
      ],
      togriJavob: "Psixologik xizmat rahbarining nazoratida",
    ),
    Question(
      savol: "1970 yilda Frantsiyada qanday guruhlar psixologik xizmatning asosiy turini tashkil etadi?",
      variantlar: [
        "Psixologik-pedagogik yordam guruhlari",
        "Ijtimoiy guruhlar",
        "Psixoanalitik guruhlar",
        "Ma’naviy-ma’rifiy guruhlar",
      ],
      togriJavob: "Psixologik-pedagogik yordam guruhlari",
    ),
    Question(
      savol: "Psixologik xizmat ko‘rsatishнинг barcha tarmoqlarida psixologik ta’sirning qanday vositalari farqlanadi?",
      variantlar: [
        "Verbal, noverbal, paralingvistik",
        "Ochiq va yopiq",
        "Faol va passiv",
        "Ob’ektiv va sub’ektiv",
      ],
      togriJavob: "Verbal, noverbal, paralingvistik",
    ),
    Question(
      savol: "Psixologik xizmatнинг muayyan maqsadlarga erishishga qaratilgan holda qanday natijalar ko‘rsatiladi?",
      variantlar: [
        "Individual ishlash, kuchaytirish va qo‘llab-quvvatlash",
        "Jamoaviy ishlar va muammolarni hal qilish",
        "Yoshlarga turli uslublarda faoliyat ko‘rsatish",
        "Barcha javoblar to‘g‘ri",
      ],
      togriJavob: "Individual ishlash, kuchaytirish va qo‘llab-quvvatlash",
    ),
    Question(
      savol: "Kichik maktab yoshida o‘quv faoliyatining shakllanishi uchun qanday psixologik jarayonlar muhim?",
      variantlar: [
        "Ixtiyoriylik va aqliy faoliyatga ehtiyoj",
        "Emotsional holat",
        "Ijtimoiy faoliyat",
        "Jismoniy rivojlanish",
      ],
      togriJavob: "Ixtiyoriylik va aqliy faoliyatga ehtiyoj",
    ),
    Question(
      savol: "O‘qituvchilar, maktab psixologlari va ota-onalar bilan o‘zaro ta’sirni qanday tartibda amalga oshirish kerak?",
      variantlar: [
        "Maktab psixologlari bilan hamkorlikda",
        "Faqat o‘qituvchilar bilan",
        "O‘quvchilarni o‘zgartirish uchun alohida ishlash",
        "Faqat ota-onalar bilan",
      ],
      togriJavob: "Maktab psixologlari bilan hamkorlikda",
    ),
    Question(
      savol: "Umumiy o‘rta va o‘rta maxsus davlat ta’lim muassasalarida o‘quvchilarнинг qobiliyat va moyilliklarini aniqlashda qaysi tadqiqot usullari qo‘llaniladi?",
      variantlar: [
        "Psixologik diagnostika va individual ishlar",
        "Faqat psixologik testlar",
        "Psixologik maslahatlar",
        "O‘quvchilarнинг sinfdan tashqari faoliyatini o‘rganish",
      ],
      togriJavob: "Psixologik diagnostika va individual ishlar",
    ),
    Question(
      savol: "Konsultatsiyada psixolog va mijozнинг nisbatan effektiv pozitsiyasi nima hisoblanadi?",
      variantlar: [
        "Tenglik",
        "Pastdan yuqoriga",
        "Yuqoridan pastga",
        "To‘g‘ri javob yo‘q",
      ],
      togriJavob: "Tenglik",
    ),
    Question(
      savol: "Kichik maktab yoshidagi bolalarda o‘qish ko‘nikmalarining rivojlanishi uchun qaysi psixologik omil muhim?",
      variantlar: [
        "O‘qish uchun zarur ko‘nikmalarni rivojlantirish",
        "O‘qish faoliyatiga nisbatan ijtimoiy yondashuv",
        "Jismoniy rivojlanish",
        "O‘qish jarayoninin ixtiyoriyligi",
      ],
      togriJavob: "O‘qish uchun zarur ko‘nikmalarni rivojlantirish",
    ),
    Question(
      savol: "Psixolog mehribonlik uylarida qanday asosiy psixologik muammolarni hal qilishga e’tibor qaratadi?",
      variantlar: [
        "Ota-onasiz qolgan bolalarning psixologik holatini yaxshilash",
        "Faol aqliy mashqlarni o‘tkazish",
        "Bolalarning jismoniy rivojlanishini qo‘llab-quvvatlash",
        "O‘quvchilarнинг akademik ko‘rsatkichlarini oshirish",
      ],
      togriJavob: "Ota-onasiz qolgan bolalarning psixologik holatini yaxshilash",
    ),
    Question(
      savol: "Psixologнинг mehribonlik uylaridagi faoliyatida qanday xususiyatlar muhim?",
      variantlar: [
        "Psixologik muvozanatni saqlash",
        "O‘quv faoliyatini boshqarish",
        "Ota-onalar bilan aloqalarni o‘rnatish",
        "Barcha javoblar to‘g‘ri",
      ],
      togriJavob: "Psixologik muvozanatni saqlash",
    ),
    Question(
      savol: "Mehribonlik uyida psixologning psixologik yordam (xizmat) berishdagi asosiy vazifasi nima?",
      variantlar: [
        "Bolalarning aqliy va hissiy rivojlanishini qo‘llab-quvvatlash",
        "Bolalarning jismoniy rivojlanishini nazorat qilish",
        "O‘quvchilarнинг akademik darajasini oshirish",
        "Ota-onalar bilan ishlash",
      ],
      togriJavob: "Bolalarning aqliy va hissiy rivojlanishini qo‘llab-quvvatlash",
    ),
    Question(
      savol: "Psixologнинг pedagogik jamoa bilan o‘zaro munosabati qanday bo‘lishi kerak?",
      variantlar: [
        "Psixologнинг maslahatlari va yordamlarini jamoa tomonidan qabul qilinishi kerak",
        "Jamoaga yangi darsliklar taqdim etish",
        "Tushunmovchiliklar va nizolarni bartaraf qilish",
        "Faqat ilmiy tahlil qilish",
      ],
      togriJavob: "Psixologнинг maslahatlari va yordamlarini jamoa tomonidan qabul qilinishi kerak",
    ),
    Question(
      savol: "Psixologik muammolarni keltirib chiqaruvchi omillar va shart-sharoitlarning oldini olish hamda ularni bartaraf etishga doir chora-tadbirlar bu…?",
      variantlar: [
        "Psixologik profilaktika",
        "Psixologik ko‘rik",
        "Psixologik reabilitatsiya",
        "Psixologik korrektsiya",
      ],
      togriJavob: "Psixologik profilaktika",
    ),
    Question(
      savol: "Psixolog maktabda yengib o‘tishi kerak bo‘lgan birinchi to‘siq- bu...?",
      variantlar: [
        "Maktabning pedagogik jamoasiga qo‘shila olishdir",
        "Ota-onalarni tanishtirish jarayoni",
        "Ta’lim muassasasidagi mavjud qoidalarga amal qilish",
        "Yoshlar bilan ishlashni tashkil qilish",
      ],
      togriJavob: "Maktabнинг pedagogik jamoasiga qo‘shila olishdir",
    ),
    Question(
      savol: "Aholiga psixologik yordam ko‘rsatish muddatlari to‘g‘ri berilgan qatorni ko‘rsating?",
      variantlar: [
        "Shoshilinch, bir martalik, qisqa muddatli va uzoq muddatli bo‘lishi mumkin",
        "Onlayn va offlayn tarzda",
        "1 oy",
        "1 oydan 3 oygacha",
      ],
      togriJavob: "Shoshilinch, bir martalik, qisqa muddatli va uzoq muddatli bo‘lishi mumkin",
    ),
    Question(
      savol: "Psixolog ma’muriyatga maktabdagi ilk qadamlardanoq uning faoliyat doirasiga nimalar kirmasligini tushuntirishi kerak?",
      variantlar: [
        "Mo‘jizalar ko‘rsatish uning qo‘lidan kelmasligini tushuntirishi lozim",
        "Jamoaga yangi darsliklar taqdim etishini",
        "Tushunmovchiliklar va nizolarni keltirib chiqarishni oldini olishni",
        "Faqat ilmiy tahlil qilish",
      ],
      togriJavob: "Mo‘jizalar ko‘rsatish uning qo‘lidan kelmasligini tushuntirishi lozim",
    ),
    Question(
      savol: "Kimga psixologik yordam uning qonuniy vakilinin roziligi bilan ko‘rsatiladi?",
      variantlar: [
        "Voyaga yetmagan shaxsga",
        "5-sinf o‘quvchisiga",
        "O‘n to‘rt yoshga to‘lmagan shaxsga",
        "Nogironligi bor shaxsga",
      ],
      togriJavob: "Voyaga yetmagan shaxsga",
    ),
    Question(
      savol: "Maktabgacha yoshdagi bolalar bilan olib boriladigan rivojlantiruvchi ishlar qaysi qatorda to‘g‘ri ko‘rsatilgan?",
      variantlar: [
        "Ta’lim - tarbiya jarayoni asosan didaktik o‘yinlar, turli xil amaliy va tasviriy faoliyat shakllarida o‘tkazilishi maqsadga muvofiqdir",
        "An’anaviy maktab darsi shaklida o‘tkazilishi maqsadga muvofiqdir",
        "Psixologнинг ishi o‘qitish, balki rivojlantirish emas",
        "Barcha javoblar to‘g‘ri",
      ],
      togriJavob: "Ta’lim - tarbiya jarayoni asosan didaktik o‘yinlar, turli xil amaliy va tasviriy faoliyat shakllarida o‘tkazilishi maqsadga muvofiqdir",
    ),
    Question(
      savol: "Aholiga psixologik yordam ko‘rsatish to‘g‘risidagi qonun nechta bob va nechta moddadan iborat?",
      variantlar: [
        "4 ta bob va 23 modda",
        "5 ta bob va 24 modda",
        "7 ta bob va 44 modda",
        "3 ta bob va 15 modda",
      ],
      togriJavob: "4 ta bob va 23 modda",
    ),
    Question(
      savol: "Maktabdagi amaliyotchi psixolog o‘z faoliyatini kimlar bilan yaqin aloqada amalga oshiradi?",
      variantlar: [
        "Pedagogik jamoa va ota-onalar bilan",
        "Mijozlar bilan",
        "Faqat o‘quvchilar bilan",
        "Ota-onalar bilan",
      ],
      togriJavob: "Pedagogik jamoa va ota-onalar bilan",
    ),
    Question(
      savol: "Psixologik yordamнинг turlari va shakllari “Aholiga psixologik yordam ko‘rsatish to‘g‘risida” gi qonунning nechinchi moddasida ko‘rsatilgan?",
      variantlar: [
        "6-modda",
        "7-modda",
        "11-modda",
        "12-modda",
      ],
      togriJavob: "6-modda",
    ),
    Question(
      savol: "Psixologga mijoz ichki dunyosiga kirib borish, o‘zini mijoz o‘rniga qo‘yib ko‘rish imkonini beradigan kasbiy sifat bu…?",
      variantlar: [
        "Empatiya",
        "Qiziqish",
        "Mas’uliyat",
        "O‘zini boshqarish",
      ],
      togriJavob: "Empatiya",
    ),
    Question(
      savol: "Kelajak yo‘nalishi-bu…?",
      variantlar: [
        "Har bir bola individualligini rivojlantirishga, jamiyatda yaratuvchanlik hayotiga psixologik tayyorlikni shakllantirish",
        "O‘quvchilar ta’lim-tarbiyasidagi qiyinchiliklar, ular xulq-atvoridagi, muloqotdagi va shaxsi shakllanishidagi muammolarni hal qilish",
        "Bolalarning jismoniy rivojlanishini nazorat qilish, jamiyatda yaratuvchanlik hayotiga psixologik tayyorlikni shakllantirish",
        "O‘quvchilarнинг akademik darajasini oshirish, muloqotdagi va shaxsi shakllanishidagi muammolarni hal qilish",
      ],
      togriJavob: "Har bir bola individualligini rivojlantirishga, jamiyatda yaratuvchanlik hayotiga psixologik tayyorlikni shakllantirish",
    ),
    Question(
      savol: "Psixologik xizmatni 3 nuqtayi nazardan qarab chiqish mumkin… Faqat mana shu nuqtayi nazarlarning birligigina psixologik xizmatni… tashkil etadi.",
      variantlar: [
        "Predmetini",
        "Jarayonni",
        "Shaklni",
        "G‘oyani",
      ],
      togriJavob: "Predmetini",
    ),
    Question(
      savol: "Psixologik xizmatning asosiy mazmuni -bu…?",
      variantlar: [
        "Sog‘lom shaxsning o‘sishini ta’minlash, shaxs rivojlanishidagi turli qiyinchiliklani korreksiya qilish (tuzatish), kasb tanlash muammolarini o‘rganish va hal qilishga turtki berishdir.",
        "O‘quvchilar ta’lim-tarbiyasidagi qiyinchiliklar, ular xulq-atvoridagi, muloqotdagi va shaxsi shakllanishidagi muammolarni hal qilish",
        "Bolalarning jismoniy rivojlanishini nazorat qilish, jamiyatda yaratuvchanlik hayotiga psixologik tayyorlikni shakllantirish",
        "O‘quvchilarнинг akademik darajasini oshirish, muloqotdagi va shaxsi shakllanishidagi muammolarni hal qilish",
      ],
      togriJavob: "Sog‘lom shaxsning o‘sishini ta’minlash, shaxs rivojlanishidagi turli qiyinchiliklani korreksiya qilish (tuzatish), kasb tanlash muammolarini o‘rganish va hal qilishga turtki berishdir.",
    ),
    Question(
      savol: "Psixologнинг o‘quvchilar bilan shaxsiy aloqasi yo‘q bo‘lsa, ular qanday fikrda bo‘lishi mumkin?",
      variantlar: [
        "Psixologga bizning muammolar kerak emas, u faqat tajriba o‘tkazish uchun kerak",
        "Psixolog o‘quvchilarga yordam beradi",
        "O‘quvchilar psixologni o‘z faoliyatida yordamchi sifatida ko‘rishadi",
        "Psixolog har doim o‘quvchilarga yordam berishga majbur",
      ],
      togriJavob: "Psixologga bizning muammolar kerak emas, u faqat tajriba o‘tkazish uchun kerak",
    ),
    Question(
      savol: "Psixolog kadrlarning huquqlari to‘g‘ri ko‘rsatilgan qatorni belgilang?",
      variantlar: [
        "Ta’lim muassasasini boshqarishda qatnashish",
        "Ta’lim muassasasinin ichki tartib-qoidalariga rioya qilish",
        "Salomatligi jihatidan imkoniyati cheklangan o‘quvchilarni psixologik qo‘llab-quvvatlash",
        "Yetim va ota-ona qaramog‘idan mahrum bo‘lgan bolalarning psixologik reabilitatsiyasini ta’minlash",
      ],
      togriJavob: "Ta’lim muassasasini boshqarishda qatnashish",
    ),
    Question(
      savol: "Individual maslahatlarni muvaffaqiyatli o‘tkazish uchun psixologda quyidagilardan qaysi xususiyat bo‘lishi kerak?",
      variantlar: [
        "Xotirjam, muvozanatli bo‘lish",
        "Har doim qattiq va qat’iyatli bo‘lish",
        "Yaxshi aktyorlik qobiliyatiga ega bo‘lish",
        "Yuqori energiya bilan guruhda ishlashga tayyor bo‘lish",
      ],
      togriJavob: "Xotirjam, muvozanatli bo‘lish",
    ),
    Question(
      savol: "Agar psixolog o‘zini “qattiq qo‘l” uslubida ishlashga majbur bo‘lsa, bu qanday natijalarga olib kelishi mumkin?",
      variantlar: [
        "Psixolog o‘zini aybdor his qiladi va charchaydi",
        "Psixolog biron-bir salbiy natija sezmaydi",
        "Psixologнинг charchoq darajasi oshadi, vaqti-vaqti bilan yengillik seziladi",
        "Psixolog o‘zini kuchli his qiladi va muvaffaqiyatga erishadi",
      ],
      togriJavob: "Psixolog o‘zini aybdor his qiladi va charchaydi",
    ),
    Question(
      savol: "Psixologik texnikani tanlashda qaysi omil hisobga olinishi kerak?",
      variantlar: [
        "Psixologнинг o‘ziga xos kasbiy qobiliyatlari va qiziqishlari",
        "Qaysi texnika zamonaviy ekanligini bilish",
        "Boshqa psixologlar tomonidan qo‘llanilgan texnikalar",
        "Faqat ma’ruzalar va treninglar",
      ],
      togriJavob: "Psixologнинг o‘ziga xos kasbiy qobiliyatlari va qiziqishlari",
    ),
    Question(
      savol: "Quyidagi xususiyatlardan qaysi biri psixologlarning maslahat berish turlaridan emas?",
      variantlar: [
        "Ta’lim siyosatini ishlab chiqish bo‘yicha maslahat",
        "O‘qituvchilar uchun guruhiy maslahat",
        "Ishlab chiqish bo‘yicha maslahat",
        "Ota-onalar uchun maslahat",
      ],
      togriJavob: "Ta’lim siyosatini ishlab chiqish bo‘yicha maslahat",
    ),
    Question(
      savol: "Ta’lim muassasasida psixologik xizmat muassasa rahbarinin buyrug‘iga muvofiq o‘quvchilar sonidan kelib chiqib nechta shtat birligidan iborat tarkibda tashkil etiladi?",
      variantlar: [
        "1-3 ta shtat",
        "2 ta shtat",
        "1 ta shtat",
        "2-4 shtat",
      ],
      togriJavob: "1-3 ta shtat",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadCurrentQuestion();
  }

  void _loadCurrentQuestion() {
    shuffledOptions = List<String>.from(questions[currentIndex].variantlar);
    shuffledOptions!.shuffle();
    selectedAnswer = null;
  }

  void _onAnswerSelected(String option) {
    if (selectedAnswer != null) return; 

    setState(() {
      selectedAnswer = option;
    });

    if (option == questions[currentIndex].togriJavob) {
      score++;
    }

    // Increased delay to 1200ms
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      if (currentIndex < questions.length - 1) {
        setState(() {
          currentIndex++;
          _loadCurrentQuestion();
        });
      } else {
        _showResultDialog();
      }
    });
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('✅ Test yakunlandi!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Sizning natijangiz:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              '$score / ${questions.length}',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: score >= questions.length * 0.7 ? Colors.green : Colors.orange,
              ),
            ),
            Text(
              'To‘g‘ri javoblar soni: $score ta',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                currentIndex = 0;
                score = 0;
                _loadCurrentQuestion();
              });
            },
            child: const Text('Qayta boshlash', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Test'),
        centerTitle: true,
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Savol ${currentIndex + 1} / ${questions.length}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$score ball',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: (currentIndex + 1) / questions.length,
              backgroundColor: Colors.grey[300],
              color: Colors.blue[700],
            ),
            const SizedBox(height: 30),

            Text(
              currentQuestion.savol,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 40),

            if (shuffledOptions != null)
              ...shuffledOptions!.asMap().entries.map((entry) {
                final int idx = entry.key;
                final String option = entry.value;
                final String label = String.fromCharCode(65 + idx); 
                
                final bool isSelected = selectedAnswer == option;
                final bool isCorrect = option == currentQuestion.togriJavob;
                final bool isWrong = isSelected && !isCorrect;

                Color borderColor = Colors.grey[400]!;
                Color bgColor = Colors.white;
                Color circleColor = Colors.blue[100]!;
                IconData? icon;

                if (selectedAnswer != null) {
                  if (isCorrect) {
                    borderColor = Colors.green;
                    bgColor = Colors.green[50]!;
                    circleColor = Colors.green;
                    icon = Icons.check_circle;
                  } else if (isWrong) {
                    borderColor = Colors.red;
                    bgColor = Colors.red[50]!;
                    circleColor = Colors.red;
                    icon = Icons.cancel;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: InkWell(
                    onTap: () => _onAnswerSelected(option),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: borderColor,
                          width: (isSelected || (selectedAnswer != null && isCorrect)) ? 3 : 2,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        color: bgColor,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: circleColor,
                            ),
                            child: Center(
                              child: Text(
                                label,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: (isSelected || (selectedAnswer != null && isCorrect)) ? Colors.white : Colors.blue[900],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              option,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: (isSelected || (selectedAnswer != null && isCorrect)) ? FontWeight.w600 : FontWeight.normal,
                              ),
                            ),
                          ),
                          if (icon != null)
                            Icon(icon, color: circleColor, size: 28),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Javobni tanlashingiz bilan keyingi savolga o‘tiladi',
                style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }
}