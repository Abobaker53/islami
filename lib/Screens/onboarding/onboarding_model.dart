class OnboardingModel {
  final String image;
  final String title;
  final String desc;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.desc,
  });

}
List<OnboardingModel> onboardingList = [
  OnboardingModel(image: 'assets/images/welcome.png', title: '', desc: ''),
  OnboardingModel(image: 'assets/images/kabba.png', title: 'مرحباً بك في إسلامي', desc: 'نحن سعداء جداً بانضمامك لمجتمعنا'),
  OnboardingModel(image: 'assets/images/Quran.png', title: 'قراءة القرآن', desc: 'اقرأ وربّك الأكرم'),
  OnboardingModel(image: 'assets/images/bearish.png', title: 'التسبيح', desc: 'سبّح اسم ربك الأعلى'),
  OnboardingModel(image: 'assets/images/radio.png', title: 'إذاعة القرآن الكريم', desc: 'يمكنك الاستماع إلى إذاعة القرآن الكريم عبر التطبيق مجاناً وبكل سهولة'),
];
