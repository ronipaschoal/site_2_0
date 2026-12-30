import 'package:ronip/models/cv_item_model.dart';

/// Birth year, used to compute the age shown in the résumé header. Only the
/// year is tracked (not the full birth date), so the age simply follows the
/// current calendar year rather than the exact birthday.
const cvBirthYear = 1985;

/// The single contact email shown across the site (résumé and the home
/// page's Contact section) — kept in one place so the two never drift apart.
const contactEmail = 'ronipaschoal@gmail.com';

/// Phone number, printed only on the classic PDF résumé (its layout asks
/// for one); the on-screen résumé and the modern PDF don't show it.
const cvPhone = CvContactItem(
  type: CvContactType.phone,
  text: '(11) 98186-3256',
  url: 'tel:+5511981863256',
);

/// The technology the résumé is pitched at: it names the role, the
/// objective and the header's stack line. `/cv?focus=híbrido` swaps it for
/// another one (see [cvFocusFrom]); the rest of the content is unchanged.
const cvDefaultFocus = 'Flutter';

/// The focus from the `focus` query parameter, or [cvDefaultFocus] when
/// it's missing or blank. Kept as typed; titles go through [cvFocusTitle].
String cvFocusFrom(String? value) {
  final focus = value?.trim() ?? '';
  return focus.isEmpty ? cvDefaultFocus : focus;
}

/// [focus] capitalized, for the role, objective and stack line.
String cvFocusTitle(String focus) =>
    focus[0].toUpperCase() + focus.substring(1);

/// The résumé's role title, for the modern PDF and `tool/seo_content.dart`,
/// which have no BuildContext to read AppLocalizations from. Same copy as
/// `cvRole` in the ARB files, which the on-screen résumé uses; keep them in
/// sync.
String cvRoleFor(String languageCode, {String focus = cvDefaultFocus}) {
  focus = cvFocusTitle(focus);
  return switch (languageCode) {
    'en' => '$focus Mobile Software Developer',
    _ => 'Desenvolvedor de Software Mobile $focus',
  };
}

/// The résumé's content, shared by the on-screen [CvContentWidget] and the
/// PDF export (`CvPdfBuilder`) so both stay in sync from one source.
String cvObjectiveFor(String languageCode, {String focus = cvDefaultFocus}) {
  focus = cvFocusTitle(focus);
  return switch (languageCode) {
    'en' => 'To work as a $focus Mobile Developer, available for remote work.',
    _ => 'Atuar como Desenvolvedor Mobile $focus, com disponibilidade para '
        'trabalho remoto.',
  };
}

/// The header's stack line. Dart only goes with Flutter, so another focus
/// takes the place of both.
String cvStackLineFor({String focus = cvDefaultFocus}) {
  final stack =
      focus == cvDefaultFocus ? 'Flutter · Dart' : cvFocusTitle(focus);
  return '$stack · Android · iOS';
}

/// The résumé's summary. It doesn't follow the focus: the mobile experience
/// reads as cross-platform whatever the résumé is pitched at.
String cvSummaryFor(String languageCode) {
  return switch (languageCode) {
    'en' => "I've been developing software for over 8 years, more than 5 of "
        'them in cross-platform mobile with Flutter, Dart and React '
        'Native. I take Android, iOS and SmartPOS apps from MVP to store '
        'release, with MVVM, Offline First and native feature '
        'integration. At TOTVS, I helped structure the mobile team and '
        'adopt Flutter, and built libraries for the Design System and for '
        'payment terminal integration. I currently work as a mobile '
        'specialist and full stack developer, with React, Node.js and '
        'Azure, and use Claude Code to speed up deliveries with testing '
        'and code review.',
    _ => 'Desenvolvo software há mais de 8 anos, mais de 5 deles em mobile '
        'multiplataforma com Flutter, Dart e React Native. Levo '
        'aplicativos Android, iOS e SmartPOS do MVP à publicação nas '
        'lojas, com MVVM, Offline First e integração com recursos '
        'nativos. Na TOTVS, participei da estruturação da equipe mobile e '
        'da adoção do Flutter, e criei bibliotecas de Design System e de '
        'integração com máquinas de pagamento. Hoje atuo como '
        'especialista mobile e full stack, com React, Node.js e Azure, e '
        'uso Claude Code para acelerar entregas com testes e revisão de '
        'código.',
  };
}

const cvContactList = [
  CvContactItem(
    type: CvContactType.email,
    text: contactEmail,
    url: 'mailto:$contactEmail?subject=Contato via CV',
  ),
  CvContactItem(
    type: CvContactType.linkedin,
    text: 'linkedin.com/in/roni-paschoal',
    url: 'https://www.linkedin.com/in/roni-paschoal/',
  ),
  CvContactItem(
    type: CvContactType.github,
    text: 'github.com/ronipaschoal',
    url: 'https://github.com/ronipaschoal/',
  ),
  CvContactItem(
    type: CvContactType.website,
    text: 'ronipaschoal.com.br',
    url: 'https://ronipaschoal.com.br/',
  ),
];

const cvSkillGroupOrder = ['mobile', 'architecture', 'fullstack', 'tools'];

// Grouped by kind: packages the apps depend on sit under "mobile", workflow
// tools under "tools" — shared by the résumé and its modern PDF; the home
// bento uses the condensed [cvHomeSkillGroups].
const cvSkillGroups = <String, List<String>>{
  'mobile': [
    'Flutter',
    'Dart',
    'React Native',
    'Expo',
    'Android',
    'iOS',
    'SmartPOS',
    'BLoC/Cubit',
    'Dio',
    'http',
    'get_it',
    'GoRouter',
    'Platform Channels',
    'Offline First',
    'SQLite',
    'SharedPreferences',
    'Deep Linking',
    'WebView',
  ],
  'architecture': [
    'MVVM',
    'Clean Architecture',
    'Repository Pattern',
    'SOLID',
    'Design Patterns',
    'Dependency Injection',
    'Dependency Inversion',
    'DTOs',
    'Value Objects',
    'REST',
    'Unit Testing',
    'Widget Testing',
    'Design Systems',
  ],
  'fullstack': [
    'TypeScript',
    'React',
    'Node.js',
    'Angular',
    'AngularJS',
    'Go',
  ],
  'tools': [
    'Git',
    'GitHub',
    'GitHub Actions',
    'Azure',
    'Azure DevOps',
    'CI/CD',
    'Fastlane',
    'Flavors',
    'Firebase',
    'Claude Code',
    'ChatGPT',
    'Cursor',
    'GitHub Copilot',
    'Prompt Engineering',
    'App Store',
    'Google Play',
    'TestFlight',
  ],
};

/// The home bento's condensed take on [cvSkillGroups] — each fact tile holds
/// a single short line, so it keeps only the headline items.
const cvHomeSkillGroups = <String, List<String>>{
  'mobile': ['Flutter', 'Dart', 'BLoC', 'Dio', 'get_it'],
  'fullstack': ['TypeScript', 'React', 'Node.js', 'Angular', 'Go'],
  'tools': ['Git', 'GitHub', 'GitHub Actions', 'CI/CD', 'Claude'],
};

const cvLanguageList = [
  CvLanguageItem(
    language: {'pt': 'Inglês', 'en': 'English'},
    level: {'pt': 'Nível intermediário', 'en': 'Intermediate proficiency'},
    usage: {
      'pt': 'Leitura, escrita e participação passiva em reuniões',
      'en': 'Reading, writing and passive participation in meetings',
    },
  ),
];

/// A one-line description of the company, keyed by
/// [CvExperienceItem.company] — shown in italics under the company heading
/// on screen and in both PDFs, for employers a recruiter may not know.
const cvCompanyDescriptions = {
  'Setfin': {
    'pt': 'Fintech especializada em soluções de gestão financeira para '
        'microempreendedores.',
    'en': 'Fintech specialized in financial management solutions for '
        'micro-entrepreneurs.',
  },
};

/// The working arrangement behind a company's roles when it wasn't direct
/// employment (outsourced contract, client served as a contractor), keyed by [CvExperienceItem.company] — shown in italics before
/// the role on screen and in both PDFs.
const cvCompanyContractors = {
  'M-Tech': {
    'pt': 'Cliente, em contrato de prestação de serviços',
    'en': 'Client, under a service agreement',
  },
  'TOTVS': {
    'pt': 'Contratado pela TO-Brasil',
    'en': 'Hired through TO-Brasil',
  },
};

const cvExperienceList = [
  CvExperienceItem(
    company: 'M-Tech',
    period: 'Out/2026 - atual',
    role: {
      'pt': 'Especialista Mobile e Desenvolvedor Full Stack | PJ',
      'en': 'Mobile Specialist and Full Stack Developer | Contractor',
    },
    summary: {
      'pt': 'Atuo como especialista mobile e desenvolvedor full stack em uma '
          'plataforma digital web e mobile para o setor público municipal '
          'de São Paulo, sob acordo de confidencialidade. Utilizo React '
          'Native, Expo, React, TypeScript, Node.js, PostgreSQL e Azure, em '
          'parceria com o tech lead e o time.',
      'en': 'Working as a mobile specialist and full stack developer on a web '
          'and mobile digital platform for the municipal public sector in '
          'São Paulo, under a confidentiality agreement. Using React '
          'Native, Expo, React, TypeScript, Node.js, PostgreSQL and Azure, '
          'in partnership with the tech lead and the team.',
    },
    description: {
      'pt': 'Evoluo a aplicação mobile multiplataforma em React Native com '
          'Expo, cuidando da integração entre a parte nativa e o conteúdo '
          'web via WebView, do armazenamento seguro do token e do uso sem '
          'conexão. Participei do redesenho do front-end a partir do Figma, '
          'com meta de acessibilidade WCAG 2.2 AA, utilizando React, '
          'TypeScript, Tailwind, Radix UI e TanStack Query. Reduzi os erros '
          'de tipagem do front-end de 191 para 0, com verificação no CI. '
          'Desenvolvi, em equipe, uma API REST em Node.js com Fastify, Zod '
          'e PostgreSQL, com autenticação e regras de autorização. '
          'Estruturei pipelines de CI/CD no Azure DevOps e executei, junto '
          'ao tech lead, a migração da infraestrutura para a Azure, com '
          'Bicep. Implementei testes automatizados com Vitest e Playwright, '
          'com piso de cobertura no pipeline, e reduzi o tempo da suíte da '
          'API de 153 s para 75 s em medição local.',
      'en': 'Evolving the cross-platform mobile application in React Native '
          'with Expo, handling the integration between the native side and '
          'web content through a WebView, secure token storage and offline '
          'use. Took part in the front-end redesign from Figma, targeting '
          'WCAG 2.2 AA accessibility, using React, TypeScript, Tailwind, '
          'Radix UI and TanStack Query. Reduced front-end type errors from '
          '191 to 0, with type checking in CI. Built, as part of the team, '
          'a REST API in Node.js with Fastify, Zod and PostgreSQL, with '
          'authentication and authorization rules. Structured CI/CD '
          'pipelines on Azure DevOps and carried out, together with the '
          'tech lead, the infrastructure migration to Azure, using Bicep. '
          'Implemented automated tests with Vitest and Playwright, with a '
          'coverage floor in the pipeline, and cut the API test suite time '
          'from 153 s to 75 s in local measurements.',
    },
  ),
  CvExperienceItem(
    company: 'Mercado Pago',
    period: 'Jul/2025 - Jun/2026',
    role: {
      'pt': 'Engenheiro de Software',
      'en': 'Software Engineer',
    },
    summary: {
      'pt': 'Atuei na evolução do backoffice de gestão de conteúdo do Mercado '
          'Pago, utilizado por equipes internas da Argentina, Brasil e '
          'México, desenvolvendo funcionalidades em React e TypeScript para '
          'configuração de shortcuts da home, menu e tab bar, validadas nos '
          'apps de teste Android e iOS. Utilizei '
          'Formik, Yup, i18n, SCSS e os Design Systems Andes e AndesX, além '
          'de Claude Code, ChatGPT e Cursor no desenvolvimento, geração de '
          'testes e investigação de bugs.',
      'en': 'Worked on evolving the Mercado Pago content management '
          'backoffice, used by internal teams in Argentina, Brazil and '
          'Mexico, building features in React and TypeScript to configure the '
          'home shortcuts, menu and tab bar, validated in the Android and iOS '
          'test apps. Used Formik, Yup, i18n, SCSS and '
          'the Andes and AndesX Design Systems, along with Claude Code, '
          'ChatGPT and Cursor for development, test generation and bug '
          'investigation.',
    },
    description: {
      'pt': 'Implementei o gerenciamento de banners de campanhas, com live '
          'preview e validação de formulários. Desenvolvi componentes '
          'reutilizáveis e otimizei a renderização com useMemo e useCallback, '
          'utilizando useState e useReducer para gerenciamento de estado. '
          'Integrei o front-end a APIs REST em Go via BFF Node.js '
          '(Nordic/Express) e desenvolvi endpoints com arquitetura hexagonal e '
          'MySQL. Elevei a cobertura de testes do front-end de 0% para mais de '
          '80%, utilizando Jest e mocks, e padronizei o código com ESLint e '
          'Prettier. Entreguei via CI/CD (GitHub e Fury) e acompanhei '
          'aplicações com Datadog, Kibana e Grafana. Colaborei em pair '
          'programming, code reviews e refatorações, promovendo a troca de '
          'conhecimentos e boas práticas. Configurei o CLAUDE.md do projeto e '
          'desenvolvi um plugin para Claude Code que automatiza a atualização '
          'de URLs dos shortcuts.',
      'en': 'Built the campaign banner management, with live preview and form '
          'validation. Developed reusable components and optimized rendering '
          'with useMemo and useCallback, using useState and useReducer for '
          'state management. Integrated the front end with Go REST APIs '
          'through a Node.js BFF (Nordic/Express) and built endpoints with '
          'hexagonal architecture and MySQL. Raised front-end test coverage '
          'from 0% to over 80% using Jest and mocks, and standardized the '
          'code with ESLint and Prettier. Shipped through CI/CD (GitHub and '
          'Fury) and '
          'tracked the applications with Datadog, Kibana and Grafana. '
          'Collaborated through pair programming, code reviews and '
          'refactoring, encouraging knowledge sharing and good practices. Set '
          'up the project’s CLAUDE.md and built a Claude Code plugin that '
          'automates updating the shortcuts URLs.',
    },
  ),
  CvExperienceItem(
    company: 'TOTVS',
    period: 'Mar/2022 - Abr/2025',
    role: {
      'pt': 'Desenvolvedor Mobile Sênior - Flutter',
      'en': 'Senior Mobile Developer - Flutter',
    },
    summary: {
      'pt': 'Atuei na plataforma mobile de produtos para hotelaria e food '
          'service, desenvolvendo os aplicativos Minha Comanda Eletrônica e '
          'Minha Governança Hoteleira para Android, iOS e SmartPOS. Fui '
          'convidado, junto com outro desenvolvedor, a estruturar a equipe '
          'mobile, que chegou a 3 desenvolvedores. Utilizei Flutter, Dart, '
          'BLoC/Cubit, arquitetura em camadas, Repository Pattern e GetIt.',
      'en': 'Worked on the mobile platform for hospitality and food service '
          'products, building the Minha Comanda Eletrônica and Minha '
          'Governança Hoteleira apps for Android, iOS and SmartPOS. Was '
          'invited, along with another developer, to build the mobile team, '
          'which grew to 3 developers. Used Flutter, Dart, BLoC/Cubit, '
          'layered architecture, the Repository Pattern and GetIt.',
    },
    description: {
      'pt': 'Participei da avaliação comparativa entre Flutter, React Native, '
          'Ionic e Xamarin, que resultou na adoção do Flutter, e migrei '
          'aplicações existentes de Ionic. Contribuí para a definição da '
          'arquitetura, das bibliotecas e dos padrões técnicos da '
          'plataforma mobile, em alinhamento com outras equipes da '
          'organização. Implementei funcionalidades Offline First com '
          'detecção de conectividade e sincronização posterior de pedidos, '
          'utilizando Hive, SQLite e SharedPreferences. Integrei APIs REST '
          'com Dio e comunicação em tempo real via SignalR para '
          'notificações de pagamento. Desenvolvi uma biblioteca '
          'compartilhada de componentes e tokens do Design System '
          'corporativo, reutilizada entre as aplicações. Criei uma '
          'biblioteca Flutter de integração com diferentes modelos de '
          'SmartPOS, abstraindo particularidades de hardware via Platform '
          'Channels e MethodChannel. Integrei os adquirentes Cielo, Adyen, '
          'Getnet, PagSeguro, Rede e SafraPay, com Pix, TEF, leitura NFC e '
          'impressão de comprovantes e relatórios, com ambientes e builds '
          'por adquirente via flavors e dart-define. Implementei '
          'monitoramento com Datadog e internacionalização em português, '
          'inglês e espanhol. Otimizei o CI/CD no Azure DevOps com análise '
          'estática, lint customizado e Git Hooks. Publiquei e mantive os '
          'aplicativos na Google Play, na App Store e em diferentes modelos '
          'de SmartPOS.',
      'en': 'Took part in the comparative evaluation of Flutter, React '
          'Native, Ionic and Xamarin, which led to the adoption of Flutter, '
          'and migrated existing apps from Ionic. Contributed to defining '
          'the architecture, libraries and technical standards of the '
          'mobile platform, aligned with other teams across the '
          'organization. Implemented Offline First features with '
          'connectivity detection and later order synchronization, using '
          'Hive, SQLite and SharedPreferences. Integrated REST APIs with '
          'Dio and real-time communication via SignalR for payment '
          'notifications. Built a shared library of components and tokens '
          'for the corporate Design System, reused across the applications. '
          'Created a Flutter library to integrate with different SmartPOS '
          'models, abstracting away hardware specifics via Platform '
          'Channels and MethodChannel. Integrated the Cielo, Adyen, Getnet, '
          'PagSeguro, Rede and SafraPay acquirers, with Pix, TEF, NFC '
          'reading and printing of receipts and reports, with per-acquirer '
          'environments and builds via flavors and dart-define. Implemented '
          'monitoring with Datadog and internationalization in Portuguese, '
          'English and Spanish. Optimized CI/CD on Azure DevOps with static '
          'analysis, a custom lint and Git Hooks. Published and maintained '
          'the apps on Google Play, the App Store and different SmartPOS '
          'models.',
    },
  ),
  CvExperienceItem(
    company: 'TOTVS',
    period: 'Dez/2021 - Fev/2022',
    role: {
      'pt': 'Desenvolvedor Front-End Pleno',
      'en': 'Mid-Level Front-End Developer',
    },
    summary: {
      'pt': 'Atuei no desenvolvimento e na manutenção de uma SPA Angular de '
          'grande porte para hotelaria, utilizando RxJS, NgRx, Reactive '
          'Forms e lazy loading, com pair programming, code review e apoio '
          'do GitHub Copilot.',
      'en': 'Worked on the development and maintenance of a large Angular SPA '
          'for the hospitality industry, using RxJS, NgRx, Reactive Forms '
          'and lazy loading, with pair programming, code review and support '
          'from GitHub Copilot.',
    },
    description: {
      'pt': 'Integrei APIs REST com autenticação JWT e componentes dos Design '
          'Systems PO UI e PrimeNG. Implementei testes unitários e E2E com '
          'Jasmine, Karma, Jest e Cypress. Otimizei pipelines de CI/CD no '
          'Azure DevOps com análise estática, cache de dependências e '
          'execução incremental de tarefas via Nx.',
      'en': 'Integrated REST APIs with JWT authentication and components from '
          'the PO UI and PrimeNG Design Systems. Implemented unit and E2E '
          'tests with Jasmine, Karma, Jest and Cypress. Optimized CI/CD '
          'pipelines on Azure DevOps with static analysis, dependency '
          'caching and incremental task execution via Nx.',
    },
  ),
  CvExperienceItem(
    company: 'Setfin',
    period: 'Set/2022 - Out/2023',
    role: {
      'pt': 'Desenvolvedor de Software - Flutter | Freelance',
      'en': 'Software Developer - Flutter | Freelance',
    },
    summary: {
      'pt': 'Desenvolvi de forma autônoma uma aplicação mobile para gestão '
          'financeira e fiscal de MEIs, da definição da arquitetura e do '
          'MVP, publicado na Google Play, até a segunda versão, que chegou '
          'também à App Store. Utilizei Flutter, Dart, BLoC/Cubit e '
          'Provider.',
      'en': 'Independently built a mobile app for the financial and tax '
          'management of MEIs (Brazilian micro-entrepreneurs), from '
          'defining the architecture and the MVP, published on Google Play, '
          'to the second version, which also reached the App Store. Used '
          'Flutter, Dart, BLoC/Cubit and Provider.',
    },
    description: {
      'pt': 'Estruturei o app de forma modular feature-first, com princípios '
          'de inversão de dependência. Integrei APIs REST com autenticação '
          'JWT, refresh token e persistência local. Implementei o fluxo de '
          'onboarding para upload de certificados digitais A1 (.pfx/.p12), '
          'utilizados na emissão de NF-e e NFS-e. Criei um Design System '
          'próprio, com tokens e componentes reutilizáveis baseados no '
          'Material Design. Implementei a navegação com GoRouter e deep '
          'linking e o gerenciamento de ambientes via dart-define. '
          'Automatizei os builds e a distribuição iOS com GitHub Actions e '
          'Fastlane, incluindo publicação no TestFlight.',
      'en': 'Structured the app as modular feature-first, with dependency '
          'inversion principles. Integrated REST APIs with JWT '
          'authentication, refresh token and local persistence. Implemented '
          'the onboarding flow for uploading A1 digital certificates '
          '(.pfx/.p12), used to issue NF-e and NFS-e invoices. Created an '
          'in-house Design System, with tokens and reusable components '
          'based on Material Design. Implemented navigation with GoRouter '
          'and deep linking, and environment management via dart-define. '
          'Automated iOS builds and distribution with GitHub Actions and '
          'Fastlane, including publishing to TestFlight.',
    },
  ),
  CvExperienceItem(
    company: 'Setfin',
    period: 'Set/2021 - Ago/2022',
    role: {
      'pt': 'Desenvolvedor Front-End - React | Freelance',
      'en': 'Front-End Developer - React | Freelance',
    },
    summary: {
      'pt': 'Desenvolvi de forma autônoma a aplicação web da Setfin, da '
          'arquitetura à implementação do MVP, atuando no front-end com '
          'React, Next.js e TypeScript e no back-end com Node.js, NestJS, '
          'TypeORM e PostgreSQL.',
      'en': 'Independently built Setfin’s web application, from the '
          'architecture to the MVP implementation, working on the front end '
          'with React, Next.js and TypeScript and on the back end with '
          'Node.js, NestJS, TypeORM and PostgreSQL.',
    },
    description: {
      'pt': 'Estruturei uma arquitetura modular e um Design System próprio '
          'com 24 componentes reutilizáveis. Gerenciei o estado com Redux '
          'Toolkit e Context API e integrei APIs REST com Axios e '
          'autenticação JWT. Configurei CI/CD com GitHub Actions e Docker, '
          'com deploy em Kubernetes (GKE).',
      'en': 'Structured a modular architecture and an in-house Design System '
          'with 24 reusable components. Managed state with Redux Toolkit '
          'and Context API and integrated REST APIs with Axios and JWT '
          'authentication. Set up CI/CD with GitHub Actions and Docker, '
          'deploying to Kubernetes (GKE).',
    },
  ),
  CvExperienceItem(
    company: 'Ilog Tecnologia',
    period: 'Dez/2020 - Dez/2021',
    role: {
      'pt': 'Desenvolvedor Front End',
      'en': 'Front-End Developer',
    },
    summary: {
      'pt': 'Atuei no desenvolvimento e na manutenção de aplicações web com '
          'AngularJS, entregando novas funcionalidades e melhorias '
          'contínuas.',
      'en': 'Worked on the development and maintenance of web applications '
          'with AngularJS, delivering new features and continuous '
          'improvements.',
    },
    description: {
      'pt': 'Introduzi React com TypeScript em uma arquitetura de Micro '
          'Frontends, contribuindo para a evolução da estrutura front-end. '
          'Desenvolvi interfaces personalizadas para clientes.',
      'en': 'Introduced React with TypeScript into a Micro Frontends '
          'architecture, contributing to the evolution of the front-end '
          'structure. Built custom interfaces for clients.',
    },
  ),
  CvExperienceItem(
    company: 'Realiplasticos',
    period: 'Ago/2016 - Mar/2020',
    role: {
      'pt': 'Designer',
      'en': 'Designer',
    },
    summary: {
      'pt': 'Atuei na comunicação visual e na presença digital da empresa, do '
          'site institucional aos materiais de marketing e à apresentação '
          'dos produtos em 3D.',
      'en': 'Worked on the company’s visual communication and digital '
          'presence, from its website to marketing materials and 3D product '
          'presentation.',
    },
    description: {
      'pt': 'Desenvolvi e mantive o site institucional em PHP, com melhorias '
          'de interface e conteúdo e otimização para mecanismos de busca '
          '(SEO). Produzi renderizações 3D de produtos, além de mockups e '
          'protótipos com impressão 3D (FDM).',
      'en': 'Built and maintained the company website in PHP, with interface '
          'and content improvements and search engine optimization (SEO). '
          'Produced 3D product renderings, as well as mockups and '
          'prototypes with 3D printing (FDM).',
    },
  ),
  CvExperienceItem(
    company: 'Comptask Soluções Digitais',
    period: 'Jun/2014 - Jul/2016',
    role: {
      'pt': 'Desenvolvedor Full Stack',
      'en': 'Full Stack Developer',
    },
    summary: {
      'pt': 'Atuei em múltiplos projetos, desenvolvendo sistemas web e '
          'aplicativos mobile híbridos, incluindo APIs e publicação nas '
          'lojas, utilizando PhoneGap, AngularJS, PHP, CodeIgniter, MySQL e '
          'SQLite.',
      'en': 'Worked on multiple projects, building web systems and hybrid '
          'mobile apps, including APIs and publishing to the app stores, '
          'using PhoneGap, AngularJS, PHP, CodeIgniter, MySQL and SQLite.',
    },
    description: {
      'pt': 'Desenvolvi a v2 de uma aplicação web mobile multiplataforma, da '
          'concepção à publicação nas lojas Apple e Google. Desenvolvi uma '
          'aplicação desktop em C# integrada a um dispositivo de '
          'monitoramento pulmonar por tomografia por impedância elétrica '
          '(EIT), com leitura de dados em tempo real e testes unitários.',
      'en': 'Built version 2 of a cross-platform mobile web app, from concept '
          'to publishing on the Apple and Google stores. Built a C# desktop '
          'application integrated with a lung monitoring device using '
          'Electrical Impedance Tomography (EIT), with real-time data '
          'reading and unit tests.',
    },
  ),
];

const cvProjectList = [
  CvProjectItem(
    title: 'Rppay',
    tech: [
      'Flutter',
      'Feature-First',
      'MVVM',
      'BLoC/Cubit',
      'Repository Pattern',
      'SOLID',
      'CI/CD',
    ],
    url: 'https://github.com/ronipaschoal/rppay',
    description: {
      'pt': 'App fictício de pagamentos (estudo de arquitetura Flutter): '
          'Feature-First, MVVM, BLoC/Cubit, Repository Pattern, '
          'Injeção de Dependência e SOLID. Navegação dinâmica via API mock, '
          'WebView com pacote próprio, testes unitários e de widget, CI/CD '
          '(GitHub Actions) e IA (Claude Code, Gemini).',
      'en': 'Fictional payments app (Flutter architecture study): layered '
          'Feature-First, MVVM, BLoC/Cubit, Repository Pattern, Dependency '
          'Injection and SOLID. Dynamic navigation from a mock '
          'API, WebView via an in-house package, unit and widget tests, '
          'GitHub Actions CI/CD and AI (Claude Code, Gemini).',
    },
    shortDescription: {
      'pt': 'Desenvolvimento de aplicação fictícia de pagamentos para estudo '
          'de arquitetura em Flutter, utilizando Dart, MVVM, BLoC/Cubit, SOLID, '
          'WebView via biblioteca própria e testes automatizados',
      'en': 'Development of a fictional payments app to study Flutter '
          'architecture, using Dart, MVVM, BLoC/Cubit, SOLID principles, '
          'WebView via an in-house library and automated testing',
    },
  ),
  CvProjectItem(
    title: 'Portfólio Pessoal',
    tech: [
      'Flutter Web',
      'BLoC/Cubit',
      'go_router',
      'i18n',
      'Accessibility',
      'CI/CD',
    ],
    url: 'https://github.com/ronipaschoal/site_2_0',
    description: {
      'pt': 'Site pessoal e portfólio em produção com Flutter Web e Dart: '
          'BLoC/Cubit, go_router, i18n (PT/EN), tema claro/escuro e currículo '
          'em PDF. Acessibilidade WCAG (leitores de tela, teclado, contraste '
          'AA) no pacote próprio a11y_kit, com testes de widget e '
          'acessibilidade e CI/CD no GitHub Actions.',
      'en': 'Personal site and portfolio in production with Flutter Web and '
          'Dart: BLoC/Cubit, go_router, i18n (PT/EN), light/dark theme and PDF '
          'résumé. WCAG accessibility (screen readers, keyboard, AA contrast) '
          'in the in-house a11y_kit package, with widget and accessibility '
          'tests and GitHub Actions CI/CD.',
    },
    shortDescription: {
      'pt': 'Desenvolvimento de site e portfólio pessoal em Flutter Web e '
          'Dart, com recursos de acessibilidade, internacionalização e testes '
          'automatizados',
      'en': 'Development of a personal website and portfolio in Flutter Web '
          'and Dart, with accessibility, internationalization and automated '
          'testing',
    },
  ),
];

const cvCertificationList = [
  CvCertificationItem(
    title: 'Engenharia de Prompt',
    issuer: 'Rocketseat',
    date: 'Abr/2026',
  ),
  CvCertificationItem(
    title: 'TDC São Paulo: Trilha Flutter',
    issuer: 'Globalcode',
    date: 'Set/2024',
  ),
  CvCertificationItem(
    title: 'Flutter: Desvendando Arquiteturas',
    issuer: 'Alura',
    date: 'Jul/2024',
  ),
  CvCertificationItem(
    title: 'Flutter: Teste de Unidade',
    issuer: 'Flutterando',
    date: 'Jan/2024',
  ),
  CvCertificationItem(
    title: 'TDC Innovation: Trilha Flutter',
    issuer: 'Globalcode',
    date: 'Jun/2023',
  ),
  CvCertificationItem(
    title: 'Formação Dart',
    issuer: 'Alura',
    date: 'Jan/2023',
  ),
  CvCertificationItem(
    title: 'Treinamento Flutter para Empresas (TOTVS)',
    issuer: 'FTeam',
    date: 'Dez/2022',
  ),
];

const cvEducationList = [
  CvEducationItem(
    institution: 'USP',
    course: 'MBA em Engenharia de Software',
    period: 'Previsão de conclusão: 10/2028',
  ),
  CvEducationItem(
    institution: 'IFSP',
    course:
        'Especialização em Desenvolvimento de Aplicações para Dispositivos Móveis',
    period: '2019',
  ),
  CvEducationItem(
    institution: 'IFSP',
    course: 'Tecnologia em Sistemas para Internet',
    period: '2016',
  ),
  CvEducationItem(
    institution: 'IFSP',
    course: 'Técnico em Desenvolvimento de Sistemas',
    period: '2013',
  ),
  CvEducationItem(
    institution: 'UFRJ',
    course: 'Bacharel em Design e Artes Aplicadas',
    period: '2009',
  ),
];
