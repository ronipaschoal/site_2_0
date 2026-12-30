# Experiências profissionais

> Documento RAW de referência. O conteúdo registra atividades, tecnologias e contexto em nível amplo; itens marcados como "completar" ou "validar" ainda precisam de confirmação antes de serem usados em materiais públicos.

Registro completo da minha trajetória, sem limite de tamanho. É daqui que sai
a seleção publicada em `lib/pages/cv/cv_data.dart` (site, PDFs e SEO): primeiro
anoto tudo aqui, depois escolho o que entra no CV.

Cada experiência segue o mesmo formato. Seções vazias ficam marcadas com
_(completar)_ até eu lembrar do que colocar.

- **Contexto:** a empresa, o produto, o time e quem usava.
- **Stack:** todas as tecnologias, ferramentas e práticas.
- **O que fiz:** tudo, sem cortar.
- **Resultados e números:** métricas, antes/depois, escala.
- **Notas:** lembranças soltas, aprendizados, histórias para entrevistas.

---

## M-Tech — Especialista Mobile e Desenvolvedor Full Stack

**Período:** Out/2026 - atual · Cliente, atendido como PJ

Projeto sob acordo de confidencialidade: aqui fica só o que está no CV.

### Contexto

Plataforma digital web e mobile para o setor público municipal de São Paulo.
Trabalho em parceria com o tech lead e o time.

### Stack

React Native, Expo, WebView, React, TypeScript, Tailwind, Radix UI, TanStack
Query, Node.js, Fastify, Zod, PostgreSQL, Azure, Bicep, Azure DevOps, Vitest,
Playwright.

### O que fiz

- Evoluo a aplicação mobile multiplataforma em React Native com Expo, cuidando
  da integração entre a parte nativa e o conteúdo web via WebView, do
  armazenamento seguro do token e do uso sem conexão.
- Participei do redesenho do front-end a partir do Figma, com meta de
  acessibilidade WCAG 2.2 AA.
- Desenvolvi, em equipe, uma API REST em Node.js, com autenticação e regras de
  autorização.
- Estruturei pipelines de CI/CD no Azure DevOps e executei, junto ao tech lead,
  a migração da infraestrutura para a Azure, com Bicep.
- Implementei testes automatizados com Vitest e Playwright, com piso de
  cobertura no pipeline.

### Resultados e números

- Erros de tipagem do front-end: de 191 para 0, com verificação no CI.
- Suíte de testes da API: de 153 s para 75 s em medição local.

---

## Mercado Pago — Engenheiro de Software

**Período:** Jul/2025 - Jun/2026

### Contexto

Backoffice de gestão de conteúdo do aplicativo Mercado Pago, utilizado por equipes
internas da Argentina, do Brasil e do México para configurar os shortcuts da
home, o menu e a tab bar. Minha atuação foi concentrada nessa aplicação.

### Stack

React, TypeScript, Formik, Yup, i18n, SCSS, Design Systems internos Andes e
AndesX, framework interno Nordic, Node.js (BFF com Nordic/Express), Go
(arquitetura hexagonal), MySQL, Jest, ESLint, Prettier, GitHub, Fury, Datadog,
Kibana, Grafana, Kanban, Jira, Claude Code, ChatGPT, Cursor.

### O que fiz

- Evoluí o backoffice desenvolvendo funcionalidades para configuração de
  shortcuts da home, menu e tab bar.
- Validei as configurações nos aplicativos de teste Android e iOS.
- Implementei o gerenciamento (CRUD) de banners de campanhas, permitindo
  configurar e disponibilizar conteúdos para exibição no aplicativo, com live
  preview e validação de formulários.
- Estruturei componentes reutilizáveis e organizei a aplicação React,
  utilizando useState e useReducer para gerenciamento de estado e Formik para
  formulários.
- Otimizei a renderização de componentes com useMemo e useCallback, aplicando
  práticas de componentização e reutilização.
- Padronizei o código com ESLint e Prettier.
- Construí interfaces com internacionalização (i18n).
- Integrei o front-end a APIs REST em Go por meio de um BFF em Node.js
  (Nordic, baseado em Express).
- Desenvolvi endpoints em Go com arquitetura hexagonal, MySQL e testes
  unitários.
- Elevei a cobertura de testes do front-end de 0% para mais de 80%, utilizando
  Jest e mocks.
- Entregas via CI/CD com GitHub e Fury; monitoramento com Datadog, Kibana e
  Grafana.
- Colaborei em pair programming, code reviews e refatorações do front-end,
  promovendo a troca de conhecimento e a disseminação de boas práticas no time,
  em um fluxo Kanban com Jira.
- Utilizei Claude Code, ChatGPT e Cursor para apoiar o desenvolvimento, gerar
  testes e investigar bugs.
- Configurei o CLAUDE.md do projeto e desenvolvi um plugin para Claude Code
  que automatiza a atualização de URLs dos shortcuts do aplicativo.

### Resultados e números

- Cobertura de testes do front-end: de 0% para mais de 80%.
- _(completar: tempo economizado com o plugin, quantidade de banners ou
  campanhas, tamanho do time...)_

### Notas

- _(completar: o CI/CD no Fury já existia ou foi configurado por mim? Até
  confirmar, o CV usa "Entreguei via CI/CD", e não "Automatizei".)_

---

## TOTVS — Desenvolvedor Mobile Sênior - Flutter

**Período:** Ago/2022 - Abr/2025 · Contratado pela TO-Brasil

### Contexto

Plataforma mobile de produtos para hotelaria e food service. Fui convidado,
junto com outro desenvolvedor, a participar da estruturação da equipe mobile,
que chegou a contar com 3 desenvolvedores.

### Stack

Flutter, Dart, BLoC/Cubit, MVVM, arquitetura em camadas, Repository Pattern,
GetIt, Hive, SQLite, SharedPreferences, Dio, SignalR, Platform Channels,
MethodChannel, flavors, dart-define, Datadog, i18n (pt, en, es), Azure DevOps,
análise estática, lint customizado, Git Hooks.

### O que fiz

- Fui convidado, junto com outro desenvolvedor, a participar da estruturação
  da equipe mobile, contribuindo para a formação do time e suas definições
  técnicas.
- Participei da avaliação comparativa entre Flutter, React Native, Ionic e
  Xamarin, que resultou na adoção do Flutter.
- Contribuí para a definição da linguagem, arquitetura, bibliotecas e padrões
  técnicos da plataforma mobile, em alinhamento com outras equipes da organização.
- Desenvolvi e evoluí os aplicativos Minha Comanda Eletrônica e Minha
  Governança Hoteleira para Android, iOS e SmartPOS.
- Migrei aplicações existentes de Ionic para Flutter.
- Implementei funcionalidades Offline First com detecção de conectividade e
  sincronização posterior de pedidos (Hive, SQLite, SharedPreferences).
- Integrei APIs REST com Dio e comunicação em tempo real via SignalR para
  notificações de pagamento.
- Desenvolvi uma biblioteca compartilhada de componentes e tokens do Design
  System corporativo, reutilizada entre as aplicações (2 apps).
- Criei uma biblioteca Flutter de integração com diferentes modelos de
  SmartPOS, abstraindo particularidades de hardware via Platform Channels e
  MethodChannel.
- Integrei os adquirentes Cielo, Adyen, Getnet, PagSeguro, Rede e SafraPay,
  com Pix, TEF, leitura NFC e impressão de comprovantes e relatórios.
- Implementei monitoramento com Datadog e internacionalização em português,
  inglês e espanhol.
- Configurei ambientes e builds por adquirente via flavors e dart-define.
- Otimizei o CI/CD no Azure DevOps com análise estática, lint customizado e
  Git Hooks.
- Publiquei e mantive os aplicativos na Google Play, na App Store e em
  diferentes modelos de SmartPOS.

### Resultados e números

- Participação na estruturação de uma equipe mobile que chegou a 3 desenvolvedores.
- Adoção do Flutter como plataforma para a evolução dos aplicativos mobile.
- Desenvolvimento e evolução de dois aplicativos para Android, iOS e SmartPOS.
- Biblioteca compartilhada de Design System reutilizada em 2 aplicações.
- _(completar: quantidade de modelos SmartPOS, integrações e versões publicadas, se houver números que possam ser divulgados)_

### Notas

- No CV, o período publicado começa em Mar/2022, e não em Ago/2022: a
  diferença é intencional.
- Evitar dizer que ocupava formalmente o papel de referência técnica. O ponto importante é que fui convidado, junto com outro desenvolvedor, para participar da estruturação da equipe e das definições técnicas.
- Minha contribuição incluiu a avaliação das tecnologias, a adoção do Flutter e a definição de arquitetura, bibliotecas e padrões.

---

## TOTVS — Desenvolvedor Front-End Pleno

**Período:** Dez/2021 - Ago/2022 · Contratado pela TO-Brasil

### Contexto

SPA Angular de grande porte para hotelaria.

No CV, o período publicado termina em Fev/2022, e não em Ago/2022: a
diferença é intencional.

### Stack

Angular, RxJS, NgRx, Reactive Forms, lazy loading, JWT, PO UI, PrimeNG,
Jasmine, Karma, Jest, Cypress, Azure DevOps, Nx, GitHub Copilot.

### O que fiz

- Desenvolvi e mantive funcionalidades em uma SPA Angular de grande porte,
  utilizando RxJS, NgRx, Reactive Forms e lazy loading.
- Integrei APIs REST com autenticação JWT e componentes dos Design Systems
  PO UI e PrimeNG.
- Implementei testes unitários e E2E com Jasmine, Karma, Jest e Cypress.
- Otimizei pipelines de CI/CD no Azure DevOps com cache de dependências e
  execução incremental de tarefas via Nx.
- Apliquei boas práticas de desenvolvimento, análise estática, pair
  programming e code review, com apoio do GitHub Copilot.

### Resultados e números

- _(completar)_

### Notas

- _(completar)_

---

## Setfin — Desenvolvedor de Software - Flutter | Freelance

**Período:** Set/2022 - Out/2023

### Contexto

Fintech especializada em soluções de gestão financeira para
microempreendedores. App mobile para gestão financeira e fiscal de MEIs,
desenvolvido de forma autônoma.

### Stack

Flutter, Dart, BLoC/Cubit, Provider, feature-first, inversão de dependência,
JWT, refresh token, GoRouter, deep linking, dart-define, Material Design,
GitHub Actions, Fastlane, TestFlight.

### O que fiz

- Desenvolvi a aplicação da definição da arquitetura e do MVP até a segunda
  versão, publicada na Google Play e na App Store.
- Estruturei o app de forma modular feature-first, com BLoC/Cubit, Provider e
  princípios de inversão de dependência.
- Integrei APIs REST com autenticação JWT, refresh token e persistência local.
- Implementei o fluxo de onboarding para upload de certificados digitais A1
  (.pfx/.p12), utilizados na emissão de NF-e e NFS-e.
- Criei um Design System próprio, com tokens e componentes reutilizáveis
  baseados no Material Design.
- Implementei a navegação com GoRouter e deep linking e o gerenciamento de
  ambientes via dart-define.
- Automatizei os builds e a distribuição iOS com GitHub Actions e Fastlane,
  incluindo publicação no TestFlight.

### Resultados e números

- Aplicação publicada na Google Play e, na segunda versão, também na Apple App Store.
- _(completar: número de usuários, downloads, clientes ou funcionalidades, se houver dados disponíveis)_

### Notas

- Snapshot técnico registrado durante a evolução do projeto: Flutter 3.10.2, Dart >= 3.0 e versão do aplicativo 1.1.79.
- O projeto tinha aproximadamente 316 arquivos Dart no snapshot registrado; validar se esse número ainda representa a versão que se deseja documentar.
- Aplicativo em português do Brasil (pt_BR) e com orientação de tela retrato.
- Validar quais pacotes e responsabilidades devem constar na stack final: bloc, equatable, provider, go_router, uni_links e http.

---

## Setfin — Desenvolvedor Front-End - React | Freelance

**Período:** Set/2021 - Ago/2022

### Contexto

Aplicação web da Setfin, desenvolvida de forma autônoma, da arquitetura ao
MVP.

### Stack

React, Next.js, TypeScript, Redux Toolkit, Context API, Axios, JWT, Node.js,
NestJS, TypeORM, PostgreSQL, GitHub Actions, Docker, Kubernetes (GKE).

### O que fiz

- Desenvolvi a aplicação web da arquitetura à implementação do MVP.
- Estruturei uma arquitetura modular e um Design System próprio com 24
  componentes reutilizáveis.
- Gerenciei o estado com Redux Toolkit e Context API e integrei APIs REST com
  Axios e autenticação JWT.
- Desenvolvi o back-end com Node.js, NestJS, TypeORM e PostgreSQL.
- Configurei CI/CD com GitHub Actions e Docker, com deploy em Kubernetes
  (GKE).

### Resultados e números

- Design System com 24 componentes reutilizáveis.
- _(completar)_

### Notas

- _(completar)_

---

## Ilog Tecnologia — Desenvolvedor Front End Pleno

**Período:** Dez/2020 - Dez/2021

### Contexto

_(completar: produto e clientes)_

### Stack

AngularJS, React, TypeScript, SASS, Micro Frontends.

### O que fiz

- Desenvolvi e mantive aplicações web com AngularJS, entregando novas
  funcionalidades e melhorias contínuas.
- Introduzi React com TypeScript em uma arquitetura de Micro Frontends,
  contribuindo para a evolução da estrutura front-end.
- Desenvolvi interfaces personalizadas para clientes.

### Resultados e números

- _(completar)_

### Notas

- _(completar)_

---

## Realiplasticos — Designer

**Período:** Ago/2016 - Mar/2020 · São João da Boa Vista

### Stack

PHP, SEO, modelagem e renderização 3D, impressão 3D (FDM).

### O que fiz

- Desenvolvi e mantive o site institucional em PHP, com melhorias de
  interface e conteúdo e otimização para mecanismos de busca (SEO).
- Criei materiais para marketing digital.
- Fiz renderizações 3D de produtos.
- Produzi mockups e protótipos com impressão 3D (FDM).

### Resultados e números

- _(completar)_

### Notas

- _(completar)_

---

## Comptask Soluções Digitais — Desenvolvedor Full Stack Júnior

**Período:** Jun/2014 - Jul/2016 · São João da Boa Vista

### Stack

PhoneGap, AngularJS, PHP, CodeIgniter, MySQL, SQLite, C#.

### O que fiz

- Atuei em múltiplos projetos e tecnologias.
- Desenvolvi sistemas web e aplicativos mobile híbridos, incluindo APIs e
  publicação nas lojas.
- Desenvolvi a v2 de uma aplicação web mobile multiplataforma, da concepção
  à publicação nas lojas Apple e Google.
- Desenvolvi uma aplicação desktop em C# integrada a um dispositivo de
  monitoramento pulmonar por tomografia por impedância elétrica (EIT), com
  leitura de dados em tempo real e testes unitários.

### Resultados e números

- _(completar)_

### Notas

- _(completar: app de treinamento de corrida, da concepção à publicação nas
  lojas — era aqui?)_

---

## Genesis Network GN1 — Desenvolvedor Full Stack Júnior

**Período:** Abr/2013 - Jun/2014 · São João da Boa Vista

Não está no CV atual.

### Stack

ASP, JavaScript.

### O que fiz

- Iniciei minha trajetória em desenvolvimento web, atuando na construção e
  manutenção de dois sistemas utilizando ASP e JavaScript.
- Atuei no desenvolvimento de soluções web para clientes.

### Notas

- _(completar)_

---

## Realiplasticos — Representante Comercial B2B

**Período:** Jun/2010 - Mar/2012 · São João da Boa Vista

Primeira experiência profissional, fora de tecnologia. Não está no CV atual.

### O que fiz

- Prospecção B2B e expansão de mercado.
- E-mail marketing.
