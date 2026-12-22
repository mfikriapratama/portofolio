/// Seluruh data teks portofolio dipusatkan di file ini agar mudah diperbarui.
library;

import 'shared_string.dart';

enum ContactKind { github, linkedin, email }

enum StatKind { platform, projects, coreTech, release }

enum SkillGroupKind { mobile, stateAndNetworking, backend }

enum ProjectKind {
  ecommerce,
  enterprise,
  umkm,
  attendance,
  productivity,
  fintech,
  logistics,
  banking,
  edtech,
}

enum ProjectStatus {
  dev,
  production,
  productionInternal,
  productionDiscontinued,
  prototype,
  prototypeUat,
}

class ProfileData {
  const ProfileData({
    required this.name,
    required this.initials,
    this.avatarAssetPath,
    required this.role,
    required this.availabilityLabel,
    required this.location,
    required this.summary,
    required this.contacts,
  });

  final String name;
  final String initials;
  final String? avatarAssetPath;
  final String role;
  final String availabilityLabel;
  final String location;
  final String summary;
  final List<ContactLink> contacts;
}

class ContactLink {
  const ContactLink({
    required this.kind,
    required this.label,
    required this.value,
    required this.url,
  });

  final ContactKind kind;
  final String label;
  final String value;
  final String url;
}

class QuickStat {
  const QuickStat({
    required this.kind,
    required this.label,
    required this.value,
    required this.caption,
  });

  final StatKind kind;
  final String label;
  final String value;
  final String caption;
}

class SkillGroup {
  const SkillGroup({
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.skills,
  });

  final SkillGroupKind kind;
  final String title;
  final String subtitle;
  final List<String> skills;
}

class ProjectItem {
  const ProjectItem({
    required this.kind,
    required this.status,
    required this.name,
    required this.category,
    required this.description,
    required this.highlights,
    required this.techBadges,
    this.clientLabel,
    this.clientUrl,
    this.appStoreUrl,
    this.playStoreUrl,
    this.screenshots = const [],
  });

  final ProjectKind kind;
  final ProjectStatus status;
  final String name;
  final String category;
  final String description;
  final List<String> highlights;
  final List<String> techBadges;
  final String? clientLabel;
  final String? clientUrl;
  final String? appStoreUrl;
  final String? playStoreUrl;
  final List<String> screenshots;
}

class ExperienceItem {
  const ExperienceItem({
    required this.period,
    required this.title,
    required this.organization,
    required this.description,
    required this.achievements,
  });

  final String period;
  final String title;
  final String organization;
  final String description;
  final List<String> achievements;
}

class DashboardLabels {
  const DashboardLabels({
    required this.quickStatsTitle,
    required this.techStackTitle,
    required this.techStackSubtitle,
    required this.projectsTitle,
    required this.projectsSubtitle,
    required this.experienceTitle,
    required this.experienceSubtitle,
    required this.footerNote,
  });

  final String quickStatsTitle;
  final String techStackTitle;
  final String techStackSubtitle;
  final String projectsTitle;
  final String projectsSubtitle;
  final String experienceTitle;
  final String experienceSubtitle;
  final String footerNote;
}

abstract final class PortfolioData {
  static const String screenshotBaseUrl =
      'https://cdn.jsdelivr.net/gh/mfikriapratama/portfolio-assets@main';

  static const labels = DashboardLabels(
    quickStatsTitle: 'Ringkasan Utama',
    techStackTitle: 'Tech Stack',
    techStackSubtitle: '',
    // 'Teknologi mobile, state management, dan backend yang digunakan dalam produksi',
    projectsTitle: 'Featured Projects',
    projectsSubtitle: '',
    //'Proyek utama yang mencakup enterprise asset, pemberdayaan UMKM, HR attendance, produktivitas, e-commerce, PPOB, logistik, perbankan syariah, dan EdTech',
    experienceTitle: 'Experience',
    experienceSubtitle:
        'Ringkasan kontribusi pengembangan aplikasi mobile & integrasi sistem',
    footerNote:
        'Dibangun dengan Flutter Web • Muhamad Fikri Adi Pratama • 2026',
  );

  // Silakan sesuaikan URL GitHub, LinkedIn, dan alamat Email di bawah ini.
  static const profile = ProfileData(
    name: 'Muhamad Fikri Adi Pratama S.Kom',
    initials: 'MF',
    avatarAssetPath: 'assets/images/profile_photo.jpg',
    role: 'Mobile Application Developer — Flutter, iOS & Android',
    availabilityLabel: 'Mobile App Developer',
    location: 'Halim, Jakarta - Indonesia',
    summary:
        'Memulai karier mobile sejak 2019 sebagai Native Android Developer dan fokus membangun aplikasi dengan Flutter sejak 2021—mulai dari merancang antarmuka iOS dan Android hingga mengawal proses rilisnya ke pengguna. Selain Flutter, Android Native, dan SwiftUI di sisi mobile, saya juga terbiasa turun langsung mengintegrasikan layanan backend dengan Java (Spring Boot & Quarkus), PostgreSQL, dan autentikasi JWT.',
    contacts: [
      ContactLink(
        kind: ContactKind.linkedin,
        label: 'LinkedIn',
        value: 'linkedin.com/in/mfikriapratama',
        url: 'https://linkedin.com/in/mfikriapratama',
      ),
      ContactLink(
        kind: ContactKind.email,
        label: 'Email',
        value: 'tama.fikri@gmail.com',
        url: 'mailto:tama.fikri@gmail.com',
      ),
    ],
  );

  static const quickStats = <QuickStat>[
    QuickStat(
      kind: StatKind.platform,
      label: 'Platform',
      value: 'iOS & Android',
      caption: 'Cross-platform Flutter',
    ),
    QuickStat(
      kind: StatKind.projects,
      label: 'Proyek',
      value: '9 Apps',
      caption: '6 Production (1 discontinued) & 3 Prototype/UAT',
    ),
    QuickStat(
      kind: StatKind.coreTech,
      label: 'Teknologi',
      value: SharedString.flutter,
      caption: 'Didukung Spring Boot, PostgreSQL',
    ),
    QuickStat(
      kind: StatKind.release,
      label: 'Distribusi',
      value: 'End-to-End',
      caption: 'DEV / STG / PRD • Play Store, App Store & TestFlight',
    ),
  ];

  static const skillGroups = <SkillGroup>[
    SkillGroup(
      kind: SkillGroupKind.mobile,
      title: 'Mobile',
      subtitle: 'Pengembangan aplikasi cross-platform & native',
      skills: [
        SharedString.flutter,
        SharedString.dart,
        SharedString.androidNative,
        SharedString.swiftUi,
        SharedString.androidStudio,
        SharedString.xcode,
        'Gradle',
      ],
    ),
    SkillGroup(
      kind: SkillGroupKind.stateAndNetworking,
      title: 'State & Networking',
      subtitle:
          'Manajemen state, penyimpanan lokal, API client & push notification',
      skills: [
        SharedString.riverpod,
        SharedString.blocCubit,
        'GetX',
        SharedString.dio,
        'Hive',
        SharedString.firebaseFcm,
        'REST / JSON-RPC',
      ],
    ),
    SkillGroup(
      kind: SkillGroupKind.backend,
      title: 'Backend & Web',
      subtitle:
          'Layanan REST API, database relasional, keamanan autentikasi & web admin',
      skills: [
        SharedString.javaSpringBoot,
        'Java Quarkus',
        SharedString.postgresSql,
        SharedString.jwt,
        SharedString.zkFramework,
      ],
    ),
  ];

  static final projects = <ProjectItem>[
    ProjectItem(
      kind: ProjectKind.ecommerce,
      status: ProjectStatus.dev,
      name: 'MyHartono',
      category: 'E-Commerce Mobile App',
      description:
          'Aplikasi e-commerce ritel elektronik berbasis Flutter dengan dukungan konfigurasi multi-environment STG/PRD, integrasi notifikasi Firebase/FCM, serta distribusi rilis ke App Store dan TestFlight.',
      highlights: [
        'Setup multi-environment Staging & Production',
        'Integrasi push notification via Firebase/FCM',
        SharedString.qiscussLiveChat,
      ],
      techBadges: [
        SharedString.flutter,
        SharedString.dart,
        'Multi-Env STG/PRD',
        SharedString.firebaseFcm,
        SharedString.qiscussLiveChat,
      ],
      screenshots: List.generate(
        13,
        (i) => '$screenshotBaseUrl/myhartono/myhartono_${i + 1}.png',
      ),
    ),
    ProjectItem(
      kind: ProjectKind.enterprise,
      status: ProjectStatus.productionInternal,
      name: 'iBranch • Infrastructure Branch',
      category: 'Enterprise Asset Management • BTN ITOD',
      description:
          'Aplikasi enterprise yang digunakan oleh Bank BTN Divisi ITOD untuk mengelola aset di setiap kantor cabang—mengintegrasikan registrasi dan standarisasi aset, pemeliharaan aset dan proyek, presensi pengguna, serta pelaporan aktivitas dalam satu platform.',
      highlights: [
        'Asset Management: registrasi aset dan pelaporan standarisasi aset cabang',
        'Maintenance Management: pengelolaan pemeliharaan aset serta maintenance proyek',
        'Attendance & Activity Reporting: presensi pengguna serta riwayat pelaporan aktivitas',
      ],
      techBadges: [
        SharedString.flutter,
        SharedString.dart,
        SharedString.javaSpringBoot,
        SharedString.postgresSql,
        SharedString.restApi,
      ],
      screenshots: List.generate(
        28,
        (i) => '$screenshotBaseUrl/ibranch/ibranch_${i + 1}.PNG',
      ),
    ),
    ProjectItem(
      kind: ProjectKind.umkm,
      status: ProjectStatus.productionInternal,
      name: 'JITU • Jendela Informasi Terpadu UMKM',
      category: 'UMKM Empowerment • BNI CSE',
      description:
          'Aplikasi mobile milik BNI divisi CSE sebagai pusat informasi dan pengelolaan aktivitas program pemberdayaan UMKM—mengintegrasikan pengelolaan UMKM & Rumah BUMN, kunjungan, pelatihan, event, content plan, serta media center sebagai informasi untuk para pengelola.',
      highlights: [
        'UMKM & Rumah BUMN Management: informasi dan pengelolaan aktivitas pemberdayaan',
        'Activity & Content Plan: pencatatan kunjungan, pelatihan, event',
        'Media Center, History & Helpdesk: riwayat aktivitas & layanan bantuan',
      ],
      techBadges: [
        SharedString.flutter,
        SharedString.dart,
        SharedString.javaSpringBoot,
        'React.js',
        'Internal Distribution',
        SharedString.restApi,
      ],
      screenshots: List.generate(
        26,
        (i) => '$screenshotBaseUrl/jitu/jitu_${i + 1}.PNG',
      ),
    ),
    ProjectItem(
      kind: ProjectKind.attendance,
      status: ProjectStatus.production,
      name: 'eAbsensi',
      category: 'HR & Geolocation Attendance',
      description:
          'Aplikasi internal PT Swadharma Duta Data untuk presensi karyawan berbasis geolocation (aplikasi mobile, backend service, dan web admin) yang memvalidasi radius jarak perangkat terhadap koordinat kantor atau titik tugas sebelum presensi diizinkan.',
      highlights: [
        'Aplikasi mobile presensi GPS dengan validasi radius koordinat kantor/tugas',
        'Pengembangan backend service proses bisnis presensi menggunakan Java & Quarkus',
        'Pengembangan web admin berbasis ZK Framework untuk pengelolaan presensi',
      ],
      techBadges: [
        SharedString.flutter,
        SharedString.dart,
        SharedString.riverpod,
        SharedString.dio,
        SharedString.java,
        SharedString.quarkus,
        SharedString.zkFramework,
      ],
      screenshots: List.generate(
        8,
        (i) => '$screenshotBaseUrl/eabsensi/eabsensi_${i + 1}.PNG',
      ),
      appStoreUrl: 'https://apps.apple.com/id/app/eabsensi-v2/id6747309418',
    ),
    ProjectItem(
      kind: ProjectKind.productivity,
      status: ProjectStatus.productionInternal,
      name: 'Action — Activity Monitoring Application',
      category: 'Workforce Productivity • Internal App',
      description:
          'Aplikasi internal PT Swadharma Duta Data berbasis web dan mobile untuk mencatat serta memantau aktivitas harian karyawan pada proyek aktif maupun calon proyek, dilengkapi fitur Feed aktivitas satu minggu terakhir.',
      highlights: [
        'Pencatatan daily activity terhubung dengan proyek aktif & prospective projects',
        'Fitur Feed aktivitas harian pengguna dengan filter 7 hari terakhir',
        'Integrasi lintas platform: mobile (Flutter), backend (Quarkus), dan web admin (ZK)',
      ],
      techBadges: [
        SharedString.flutter,
        SharedString.dart,
        SharedString.riverpod,
        SharedString.dio,
        SharedString.java,
        SharedString.quarkus,
        SharedString.zkFramework,
      ],
    ),
    ProjectItem(
      kind: ProjectKind.fintech,
      status: ProjectStatus.productionDiscontinued,
      name: 'IKI — PPOB & Digital Transaction',
      category: 'PPOB & Payment App • Native Android',
      description:
          'Aplikasi mobile native Android dari PT Multiaccess Indonesia (Bekasi, 2019) untuk layanan pembayaran PPOB dan transaksi digital dengan konsep serupa aplikasi dompet digital seperti DANA. Sudah pernah rilis ke production dan kini sudah tidak beredar.',
      highlights: [
        'Pengembangan pure front-end native Android menggunakan Android Studio',
        'Implementasi tampilan dan alur transaksi digital serta layanan PPOB',
        'Integrasi REST API dari sisi client untuk pemrosesan transaksi',
      ],
      techBadges: [
        SharedString.androidNative,
        SharedString.androidStudio,
        SharedString.restApi,
        'PPOB',
      ],
    ),
    ProjectItem(
      kind: ProjectKind.logistics,
      status: ProjectStatus.prototypeUat,
      name: 'Waroong – Mobile Application',
      category: 'POS, Order & Delivery Management',
      description:
          'Aplikasi mobile berbasis Flutter untuk mendukung operasional Point of Sale (POS), pemesanan, dan pengelolaan aktivitas pengiriman dengan integrasi backend Odoo. Dilengkapi fitur pencetakan struk via printer thermal Bluetooth serta akses informasi transaksi dan aktivitas operasional driver.',
      highlights: [
        'Pengembangan modul navigasi utama: Home, Transaction, Activity, dan Profile',
        'Fitur POS dengan dukungan cetak struk menggunakan printer thermal Bluetooth',
        'Integrasi Odoo JSON-RPC API untuk data transaksi dan aktivitas driver',
        'Autentikasi session & API Key dengan konfigurasi environment DEV, STG, dan PRD',
      ],
      techBadges: [
        SharedString.flutter,
        SharedString.dart,
        SharedString.riverpod,
        'POS',
        'Bluetooth Thermal Printer',
        'Odoo JSON-RPC',
        'Session & Cookie',
        'DEV/STG/PRD',
      ],
      clientLabel: 'the-alamui.com',
      clientUrl: 'https://www.the-alamui.com',
      screenshots: List.generate(
        20,
        (i) => '$screenshotBaseUrl/waroong/waroong_${i + 1}.png',
      ),
    ),
    ProjectItem(
      kind: ProjectKind.banking,
      status: ProjectStatus.prototype,
      name: 'Bale Syariah',
      category: 'Mobile Banking (POC)',
      description:
          'Pengembangan prototipe (POC) fitur keamanan PIN dan tarik tunai (cash withdrawal) menggunakan SwiftUI di sisi iOS, terintegrasi dengan layanan backend Java Spring Boot, PostgreSQL, dan JWT.',
      highlights: [
        'Alur verifikasi PIN & transaksi cash withdrawal (SwiftUI)',
        'Integrasi REST API aman berbasis JWT authentication',
        'Pengelolaan data transaksional dengan Spring Boot & PostgreSQL',
      ],
      techBadges: [
        SharedString.swiftUi,
        SharedString.xcode,
        SharedString.javaSpringBoot,
        SharedString.postgresSql,
        SharedString.jwt,
      ],
      screenshots: List.generate(
        9,
        (i) => '$screenshotBaseUrl/bsn/bsn_${i + 1}.png',
      ),
    ),
    ProjectItem(
      kind: ProjectKind.edtech,
      status: ProjectStatus.prototype,
      name: 'ShumiPlay',
      category: 'EdTech • Japanese Learning App',
      description:
          'Aplikasi pembelajaran bahasa Jepang berbasis Flutter (personal project) yang menyediakan materi kosakata, pola kalimat, latihan, dan kuis—dilengkapi tulisan Jepang, cara baca, terjemahan bahasa Indonesia, serta aset audio.',
      highlights: [
        'Halaman pola kalimat, latihan, dan kuis (SentencePatternPage, PracticePage, QuizPage)',
        'Data kosakata kata benda & kata kerja lengkap dengan cara baca, arti, dan referensi audio',
        'Pembentukan soal kuis dinamis dengan pilihan jawaban acak dari data kosakata',
      ],
      techBadges: [
        SharedString.flutter,
        SharedString.dart,
        'Structured Vocabulary Data',
        'Audio & Character Assets',
      ],
      screenshots: List.generate(
        11,
        (i) => '$screenshotBaseUrl/shumiapp/shumiapp_${i + 1}.png',
      ),
    ),
  ];

  static const experiences = <ExperienceItem>[
    ExperienceItem(
      period: 'E-Commerce',
      title: 'Pengembangan MyHartono',
      organization: 'Flutter • iOS & Android',
      description:
          'Mengelola siklus pengembangan aplikasi e-commerce lintas platform dari implementasi fitur hingga distribusi ke pengguna.',
      achievements: [
        'Menerapkan pemisahan environment Staging (STG) dan Production (PRD) agar proses QA dan rilis tetap terisolasi dan aman.',
        'Mengintegrasikan Firebase Cloud Messaging (FCM) untuk notifikasi promo, status pesanan, dan engagement pengguna.',
        'Menangani proses build dan distribusi iOS menggunakan Xcode ke TestFlight serta App Store.',
      ],
    ),
    ExperienceItem(
      period: 'POC / Prototype • Banking',
      title: 'Fitur PIN & Cash Withdrawal — Bale Syariah',
      organization: 'SwiftUI • Spring Boot • PostgreSQL • JWT',
      description:
          'Membangun prototipe (POC) fitur perbankan syariah untuk memvalidasi alur keamanan, validasi token, dan integrasi transaksi.',
      achievements: [
        'Merancang antarmuka dan alur fitur PIN serta cash withdrawal secara native menggunakan SwiftUI.',
        'Menghubungkan aplikasi iOS dengan backend Java Spring Boot, database PostgreSQL, dan proteksi endpoint berbasis JWT.',
      ],
    ),
    ExperienceItem(
      period: 'Prototype / UAT • Logistics',
      title: 'Flutter Mobile Developer — Waroong Mobile Application',
      organization:
          'the-alamui.com (Client) • Flutter • Riverpod • Odoo JSON-RPC',
      description:
          'Mengembangkan aplikasi mobile operasional pemesanan dan pengiriman yang terintegrasi dengan backend Odoo serta manajemen sesi terautentikasi.',
      achievements: [
        'Membangun modul navigasi dan halaman inti aplikasi meliputi Home, Transaction, Activity, dan Profile.',
        'Mengintegrasikan layanan Odoo JSON-RPC API serta HTTP/REST untuk sinkronisasi data transaksi dan aktivitas driver.',
        'Mengimplementasikan autentikasi berbasis session & API Key beserta konfigurasi multi-environment Development, Staging, dan Production.',
      ],
    ),
    ExperienceItem(
      period: 'Production (Internal) • Enterprise (Bank BTN)',
      title: 'Mobile / Fullstack Developer — iBranch (Infrastructure Branch)',
      organization:
          'Bank BTN (Client) • Flutter • Spring Boot • PostgreSQL • Docker',
      description:
          'Mengembangkan platform enterprise pengelolaan aset kantor cabang Bank BTN yang mengintegrasikan manajemen aset, pemeliharaan proyek, presensi pengguna, dan pelaporan riwayat aktivitas.',
      achievements: [
        'Membangun modul Asset & Maintenance Management untuk registrasi, standarisasi aset cabang, serta pengelolaan pemeliharaan aset dan proyek.',
        'Mengimplementasikan fitur Attendance Management beserta laporan presensi dan riwayat aktivitas operasional terintegrasi.',
        'Mengembangkan serta mengintegrasikan layanan REST API menggunakan Java Spring Boot, Spring Data JPA, Spring Security, PostgreSQL, dan Docker.',
      ],
    ),
    ExperienceItem(
      period: 'Production (Internal) • BNI – CSE',
      title: 'Pengembangan Aplikasi JITU — Jendela Informasi Terpadu UMKM',
      organization: 'BNI – Divisi CSE • Flutter • Java Spring Boot • React.js',
      description:
          'Mengembangkan aplikasi mobile dan ekosistem platform pemberdayaan UMKM milik BNI Divisi CSE untuk pengelolaan aktivitas Rumah BUMN, kegiatan, content plan, dan publikasi.',
      achievements: [
        'Membangun modul UMKM & Rumah BUMN Management serta Activity Management untuk pencatatan kunjungan, pelatihan, dan event.',
        'Mengimplementasikan fitur Content Plan (termasuk Instagram Story), Media Center, History, dan Helpdesk.',
        'Berintegrasi lintas stack menggunakan Mobile App Flutter, Backend Java Spring Boot, dan Web React.js untuk distribusi internal.',
      ],
    ),
    ExperienceItem(
      period: 'Production • HR & Attendance',
      title: 'Mobile & Backend Developer — eAbsensi',
      organization: 'Flutter • Riverpod • Java Quarkus • ZK Framework',
      description:
          'Mengembangkan sistem presensi karyawan berbasis geolocation yang terdiri dari aplikasi mobile, layanan backend, dan web admin dengan validasi radius lokasi.',
      achievements: [
        'Membangun aplikasi mobile presensi berbasis GPS menggunakan Flutter, Riverpod, dan Dio untuk validasi jarak terhadap koordinat kantor atau lokasi tugas.',
        'Mengembangkan layanan backend proses bisnis presensi menggunakan Java dan Quarkus.',
        'Mengembangkan web admin berbasis ZK Framework untuk mendukung pengelolaan sistem presensi.',
      ],
    ),
    ExperienceItem(
      period: 'Production (Internal) • PT Swadharma Duta Data',
      title: 'Mobile & Backend Developer — Action Activity Monitoring',
      organization: 'PT Swadharma Duta Data • Flutter • Quarkus • ZK Framework',
      description:
          'Mengembangkan aplikasi internal untuk pencatatan dan pemantauan aktivitas harian karyawan berbasis proyek aktif maupun calon proyek secara lintas platform.',
      achievements: [
        'Mengembangkan fitur pencatatan daily activity yang terhubung dengan proyek aktif dan calon proyek (prospective projects).',
        'Mengimplementasikan fitur Feed untuk menampilkan aktivitas harian pengguna dengan filter satu minggu terakhir.',
        'Membangun integrasi antara aplikasi mobile (Flutter, Riverpod, Dio), backend service (Java & Quarkus), serta web admin (ZK Framework).',
      ],
    ),
    ExperienceItem(
      period: '2019 (1 Tahun) • Bekasi',
      title: 'Android Developer — Aplikasi IKI (PPOB)',
      organization:
          'PT Multiaccess Indonesia • Native Android • Android Studio',
      description:
          'Mengembangkan aplikasi mobile native Android berbasis PPOB dan transaksi digital (dengan alur transaksi serupa aplikasi pembayaran digital seperti DANA), fokus pada front-end dan integrasi API.',
      achievements: [
        'Membangun antarmuka dan alur pengguna front-end native Android menggunakan Android Studio untuk fitur transaksi dan PPOB.',
        'Mengintegrasikan layanan API dari sisi mobile client untuk memproses transaksi pengguna.',
      ],
    ),
  ];
}
