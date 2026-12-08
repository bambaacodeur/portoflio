import 'package:flutter/material.dart';

import 'content.dart';

/// French version of the portfolio content. Same entries, same order as the
/// English lists in content.dart; technology names stay as they are.

const String headlineFr =
    'Ingénieur logiciel | Développeur Fullstack Java | Senior AI Scientist (Geek)';

const List<String> aboutParagraphsFr = [
  'Passionné de technologie depuis mon plus jeune âge, je suis ingénieur logiciel spécialisé dans les backends Java et les applications web et mobiles fullstack, du mobile money et de la banque jusqu’aux systèmes d’information de santé.',
  'Ma mission : transformer des idées complexes en solutions numériques élégantes et performantes. Je suis convaincu que la technologie doit servir l’humain et améliorer notre quotidien.',
];

const List<SkillGroup> skillGroupsFr = [
  SkillGroup('Langages & Frontend', Icons.web, [
    'Java',
    'Python',
    'Flutter',
    'Angular',
    'React JS',
    'Node JS',
  ]),
  SkillGroup('Backend & Architecture', Icons.hub, [
    'Spring Boot',
    'Spring Cloud',
    'JHipster',
    'Microservices',
    'API REST',
    'Kafka',
    'Resilience4j',
    'Keycloak',
    'Apigee',
  ]),
  SkillGroup('Paiements & API', Icons.payments, [
    'Orange Money',
    'Wave',
    'Mobile money',
    'OpenAPI',
    'API TM Forum',
    'WSO2 APIM',
  ]),
  SkillGroup('Données & Recherche', Icons.storage, [
    'PostgreSQL',
    'MySQL',
    'MongoDB',
    'Elasticsearch',
    'Redis',
    'MinIO',
  ]),
  SkillGroup('DevOps & Cloud', Icons.cloud, [
    'Docker',
    'OpenShift',
    'Jenkins',
    'SonarQube',
    'Bitbucket Pipelines',
    'AWS',
    'Maven',
  ]),
  SkillGroup('IA & Interopérabilité', Icons.psychology, [
    'Spring AI',
    'RAG',
    'Ollama',
    'pgvector',
    'FHIR R4',
    'HL7 / IHE',
  ]),
];

const List<Experience> experiencesFr = [
  Experience(
    period: 'Novembre 2025 – Aujourd’hui',
    role: 'Développeur Backend Java / Fullstack',
    company: 'EYONE MEDICAL',
    summary:
        'Conception et développement de la plateforme SI Médical (système d’information hospitalier) et des services d’interopérabilité des données de santé, dans une architecture microservices.',
    bullets: [
      'Dossier Patient Informatisé (DPI) de l’État du Sénégal : développement et évolution des services backend pour le ministère de la Santé (MSAS).',
      'Microservices Spring Boot pour la facturation, le règlement, les patients, les dossiers médicaux, les produits / actes médicaux et les honoraires.',
      'Paiements mobile money (Wave, Orange Money) : initiation du paiement depuis la facturation et la caisse, mise à jour des statuts via Kafka (PENDING, COMPLETED, FAILED, REFUNDED), vérification du statut côté serveur par jeton sur la page de retour, API exposée via WSO2 APIM.',
      'Parcours assurance / tiers payant (ICAMO, Eyassur, Passport).',
      'API d’interopérabilité FHIR R4 (YONEWI) intégrée à OpenIMIS, avec indexation Elasticsearch et cache Redis.',
      'Interopérabilité nationale en santé selon le cadre CISIS : profils FHIR R4 et transactions IHE (PIX/PIXm, PDQm, MHD, QEDm) pour le dossier patient unique partagé (DPUP).',
      'Plateforme événementielle de migration de données (Télémigration) entre SIMedical, Eyassur et Passport via Kafka.',
      'Contribution à EYONE Framework, des starters Spring Boot partagés (Kafka, Elasticsearch, Redis, MinIO, WebClient, JOLT, sécurité).',
      'Fonctionnalités frontend sur l’application Angular et CI/CD avec Jenkins, Bitbucket Pipelines et Docker.',
    ],
    highlights: [
      Highlight(
        title: 'DPI – Dossier Patient Informatisé de l’État du Sénégal',
        period: '2025 – Aujourd’hui',
        context:
            'Dossier patient informatisé de l’État du Sénégal, pour le ministère de la Santé (MSAS), construit sur les microservices SI Médical : administration, patients, dossiers médicaux, produits et actes médicaux, facturation et règlement.',
        stack: 'Java · Spring Boot · PostgreSQL · Kafka · MinIO · WSO2 APIM',
        results: [
          'Réponses plus légères et écrans plus rapides aux heures de pointe.',
          'Nouveaux fichiers patients enregistrés sur un stockage objet plutôt que sur un disque partagé.',
          'Suivi des stocks par entrepôt, avec des exports prêts à l’emploi.',
        ],
      ),
      Highlight(
        title: 'CISIS – Interopérabilité nationale en santé (DPUP)',
        period: '2025 – Aujourd’hui',
        context:
            'Interopérabilité nationale en santé selon le cadre CISIS : profils FHIR R4 et transactions IHE (PIX/PIXm, PDQm, MHD, QEDm) pour le dossier patient unique partagé (DPUP).',
        stack: 'Java · Spring Boot · FHIR R4 · HL7 · IHE · HAPI FHIR',
      ),
      Highlight(
        title: 'Connect-AMO – Assurance maladie obligatoire (ICAMO)',
        period: '2026',
        context:
            'Intégration du SI Médical à Connect-AMO, la plateforme de l’ICAMO (assurance maladie obligatoire au Sénégal) : l’assuré est identifié avant la création de la prestation, puis les prestations, factures et pièces justificatives sont transmises à l’assureur.',
        stack: 'Java · Spring Boot · FHIR R4 · OpenIMIS · Kafka · Angular',
        results: [
          'Assurés identifiés avant la prestation, y compris avec leur passeport médical.',
          'Identifiants Connect-AMO du patient enregistrés et réutilisés pour les prestations suivantes.',
        ],
      ),
    ],
    tags: [
      'Java 21',
      'Spring Boot 3',
      'Kafka',
      'Elasticsearch',
      'Redis',
      'MinIO',
      'FHIR R4',
      'Angular',
      'Docker',
      'Jenkins',
    ],
  ),
  Experience(
    period: 'Août 2023 – Août 2025',
    role: 'Développeur Backend Java',
    company: 'SONATEL ORANGE',
    summary:
        'Développement et évolution d’applications backend Java et de microservices dans une architecture SOA.',
    bullets: [
      'Maintenance de niveau 3 et support technique, résolution d’incidents et débogage en production.',
      'Plus de 15 microservices JHipster / Spring Boot derrière les plateformes Orange Money et Maxit : wallet, dépôt / retrait, transferts P2P et internationaux, paiement marchand et de factures, cartes et banque.',
      'Conception et exposition d’API pour les applications B2C/B2B d’Orange (Orange Money, Maxit, Orange & Moi, Kaabu…), les applications internes (HR SelfCare) et les systèmes partenaires, en contract-first avec OpenAPI et des ressources alignées TM Forum (Product Ordering, Product Catalog, Service Ordering, Service Inventory).',
      'Tango SDK : starter Spring Boot interne (Java 21) qui encapsule le cœur transactionnel d’Orange Money : P2P, dépôt / retrait, paiement marchand, PinPad, correction et remboursement de transactions.',
      'Résilience et performance : circuit breakers Resilience4j, verrous distribués et cache Redis, historique et recherche des transactions avec Elasticsearch, notifications SMS avec relance.',
      'Configuration centralisée multi-environnements (dev, préprod, prod) et realms Keycloak ; CI/CD Jenkins avec quality gates SonarQube.',
      'Collaboration avec les architectes logiciels pour mettre en place de nouvelles interfaces.',
      'Tests unitaires, d’intégration et de non-régression, selon les bonnes pratiques de développement d’API.',
      'Agile/Scrum et SAFe, avec une forte implication dans la livraison continue.',
      'Architectures distribuées : Kafka (streaming), Elastic & ELK (historisation des données, supervision et analyse des logs).',
      'Preuve de concept RAG sur la documentation OpenAPI des API (Spring AI, Ollama, pgvector, Bedrock).',
    ],
    highlights: [
      Highlight(
        title: 'Docubase – Système de gestion et d’indexation documentaire',
        period: '2023',
        context:
            'Un système centralisé qui unifie les bases documentaires de l’écosystème Orange. Chaque système d’information gérait jusque-là son propre référentiel ; l’objectif était une plateforme unique pour accéder aux documents et les gérer (dépôt, téléchargement, recherche), afin d’améliorer la cohérence des données et l’efficacité opérationnelle.',
        responsibilities: [
          'Conception et développement d’API REST pour la recherche, le dépôt et le téléchargement de documents.',
          'Mise en place d’une architecture microservices sécurisée avec Spring Boot et Spring Cloud.',
          'Intégration de Keycloak pour l’authentification et les autorisations.',
          'Documentation et tests des API avec Postman, exposition via Apigee.',
          'CI/CD avec Jenkins et OpenShift ; planification des sprints dans Jira, code source sur Bitbucket.',
        ],
        stack:
            'JHipster · Spring Boot · Spring Cloud · Java 11 · Keycloak · Apigee · Postman · Jenkins · OpenShift · Jira · Bitbucket',
        results: [
          'Bases documentaires centralisées, auparavant réparties sur plusieurs systèmes.',
          'Intégration simplifiée avec les autres systèmes grâce à des API standardisées et sécurisées.',
          'Meilleure traçabilité et gouvernance des documents entre les départements.',
        ],
      ),
      Highlight(
        title:
            'Orange Money Package – Refonte des transferts wallet et de la facturation',
        period: '2024 – 2025',
        context:
            'Modernisation de l’écosystème Mobile Money par la refonte des transferts wallet et de la facturation. Fonctionnalité clé : les packages de transactions. Par exemple, un package à 75 XOF permet jusqu’à 10 000 XOF de transferts sans frais ; pour un transfert de 15 000 XOF, les 10 000 premiers XOF restent gratuits et les frais standard s’appliquent aux 5 000 XOF restants.',
        responsibilities: [
          'Conception et développement du microservice des transferts P2P, des transferts internationaux, des annulations et des frais par package.',
          'Refonte du module de facturation, avec la facturation interne et partenaires unifiée dans un seul microservice.',
          'Cache Redis pour les données transactionnelles à fort volume ; Elasticsearch pour la recherche, la supervision et l’analyse.',
          'Sécurité Keycloak, API exposées via Apigee et documentées avec Swagger, Redoc et Postman.',
        ],
        stack:
            'Java 21 · Spring Boot · Spring Cloud · JHipster · Redis · Elasticsearch · Keycloak · Apigee · Swagger · Maven',
        results: [
          'Tarification dynamique par package en production pour les utilisateurs Orange Money.',
          'Facturation partenaires et logique transactionnelle centralisées dans un seul microservice.',
          'Sécurité et intégrité transactionnelle renforcées par un contrôle d’accès fin.',
        ],
      ),
      Highlight(
        title: 'Orange Bank – Tik Tak (service de crédit mobile)',
        period: '2024 – 2025',
        context:
            'Crédit mobile instantané pour les clients Orange Money éligibles selon leur scoring financier, demandé et reçu directement depuis le wallet. Les API couvrent tout le cycle du crédit : demande de prêt, autorisation par la banque partenaire, consentement du client, validation et décaissement.',
        responsibilities: [
          'Conception et développement des API backend pour tout le parcours de demande et de validation du crédit.',
          'Intégration des parcours d’autorisation et de consentement client dans l’écosystème Orange Money.',
          'Développement des API bancaires associées : OTP, épargne, relevés et inscription des clients.',
          'Travail avec les architectes et les équipes sécurité sur la conformité bancaire et réglementaire.',
          'Tests unitaires, d’intégration et de non-régression ; CI/CD et supervision sur OpenShift.',
        ],
        stack:
            'Java 21 · Spring Boot · Spring Cloud · JHipster · Keycloak · Apigee · Redis · Elasticsearch · Maven',
        results: [
          'Délai de traitement d’un prêt réduit de plusieurs heures à quelques secondes.',
          'Parcours entièrement automatisé : scoring, autorisation, consentement, validation.',
          'Accès au crédit pour les personnes non ou peu bancarisées.',
        ],
      ),
      Highlight(
        title: 'BNPL – Buy Now Pay Later pour Orange Money',
        period: '2024 – 2025',
        context:
            'Prêt instantané pour les clients Orange Money en manque de solde : les clients éligibles achètent tout de suite (forfaits Illimix et Illiflex, paiement de factures, paiement marchand) et remboursent plus tard. Disponible sur USSD (#144#) et dans l’application Max it, avec un scoring d’éligibilité par un partenaire et un remboursement par prélèvement automatique.',
        responsibilities: [
          'Développement des API BNPL exposées via l’API Management à l’USSD et à Max it : souscription du client, offres, éligibilité, demande, validation et détail du prêt.',
          'Mise en place des parcours de crédit pour chaque cas d’usage : forfaits Illimix et Illiflex, paiement de factures et paiement marchand.',
          'Intégration du remboursement par mandats de prélèvement (Autodebit) : création et statut du mandat, ordres de prélèvement, remboursement anticipé et notifications de paiement.',
          'Intégration de la plateforme partenaire de scoring et de gestion des prêts, avec les callbacks de confirmation de prêt et de paiement.',
        ],
        stack:
            'Java 21 · Spring Boot · Spring Cloud · Keycloak · Apigee · Postman',
      ),
    ],
    tags: [
      'Java 11',
      'Java 21',
      'Spring Boot',
      'Spring Cloud',
      'JHipster',
      'API REST',
      'Kafka',
      'Elasticsearch',
      'Redis',
      'Resilience4j',
      'OpenAPI',
      'Keycloak',
      'OpenShift',
      'Apigee',
      'Maven',
    ],
  ),
  Experience(
    period: 'Août 2023 – Août 2025',
    role: 'Développeur Fullstack',
    company: 'COOPÉRATIVE SONATEL BAMBILOR',
    summary:
        'Conception et développement d’une plateforme web intégrée pour gérer les ressources humaines, les terrains et les parcelles, suivre les cotisations et automatiser l’attribution des parcelles.',
    tags: ['PHP', 'Symfony 5', 'Python'],
  ),
  Experience(
    period: 'Septembre 2022 – Juillet 2023',
    role: 'Développeur Fullstack – Freelance',
    company: 'OMVG',
    summary: 'Étude et développement d’un système d’information géographique.',
    tags: ['Python', 'Django', 'API REST', 'PostgreSQL', 'Leaflet', 'QGIS'],
  ),
  Experience(
    period: 'Novembre 2021 – Juin 2022',
    role: 'Développeur Fullstack',
    company: 'SONATEL ORANGE',
    summary:
        'Étude et développement d’une architecture microservices avec JHipster pour la fusion des applications MYSMC et SELF-SERVICE.',
    tags: [
      'Java 11',
      'JHipster',
      'Spring Boot',
      'Spring Cloud',
      'API REST',
      'OpenShift',
      'Apigee',
      'Maven',
    ],
  ),
];

const List<Education> educationFr = [
  Education(
    Icons.school,
    'Master en génie logiciel',
    'Institut Supérieur d’Informatique de Dakar (ISI)',
    '2022 – 2024',
    'Spécialisation en architecture logicielle, développement web avancé et systèmes distribués.',
  ),
  Education(
    Icons.menu_book,
    'Licence en informatique',
    'Institut AMDI',
    '2019 – 2022',
    'Formation complète en programmation, algorithmique et systèmes d’information.',
  ),
];

const List<Project> projectsFr = [
  Project(
    title: 'SI Médical – Système d’information hospitalier',
    context: 'EYONE MEDICAL · 2025 – Aujourd’hui',
    icon: Icons.local_hospital,
    description:
        'Plateforme microservices pour cliniques et hôpitaux : patients, dossiers médicaux, actes et produits médicaux, facturation, règlement, honoraires et gestion du tiers payant (assurances), avec paiements Wave / Orange Money.',
    tags: ['Java 21', 'Spring Boot', 'Kafka', 'MinIO', 'Angular'],
  ),
  Project(
    title: 'YONEWI – API d’interopérabilité FHIR',
    context: 'EYONE MEDICAL · 2025 – Aujourd’hui',
    icon: Icons.health_and_safety,
    description:
        'Service d’interopérabilité FHIR R4 pour l’assurance maladie (ICAMO), intégré à OpenIMIS : patients, régimes et contrats d’assurance, avec indexation Elasticsearch et cache Redis.',
    tags: ['FHIR R4', 'OpenIMIS', 'Elasticsearch', 'Redis', 'Docker'],
  ),
  Project(
    title: 'EYONE Télémigration',
    context: 'EYONE MEDICAL · 2026',
    icon: Icons.sync_alt,
    description:
        'Plateforme événementielle qui échange et migre les données médicales entre SIMedical, Eyassur (assurance) et Passport via des messages Kafka, exposée par des API REST sécurisées.',
    tags: ['Spring Boot 3.5', 'Spring Cloud Stream', 'Kafka', 'JWT'],
  ),
  Project(
    title: 'EYONE Framework',
    context: 'EYONE MEDICAL · 2026',
    icon: Icons.widgets,
    description:
        'Framework Java modulaire de starters Spring Boot réutilisables, partagés par tous les services médicaux : Kafka, Elasticsearch, Redis, MinIO, WebClient réactif, transformations JOLT, authentification et utilitaires.',
    tags: ['Java', 'Spring Boot Starters', 'Maven', 'Kafka', 'Redis'],
  ),
  Project(
    title: 'SI Médical ePayment',
    context: 'EYONE MEDICAL · 2026',
    icon: Icons.payments,
    description:
        'Page publique de retour de paiement pour Wave et Orange Money : suivi du statut du paiement, thème par client (Eyone, MSAS, CBAO) et conception mobile d’abord, sans aucune étape de build.',
    tags: ['HTML5', 'CSS3', 'JavaScript', 'Nginx', 'Docker'],
  ),
  Project(
    title: 'ENEXA / StationPilot',
    context: 'SaaS · 2026',
    icon: Icons.local_gas_station,
    description:
        'SaaS multi-sociétés pour gérer les stations-service et leur bouclage journalier, avec un sous-domaine et une identité visuelle par société, des menus selon les rôles et une sécurité JWT.',
    tags: ['Java 25', 'Spring Boot 4', 'Angular', 'PostgreSQL', 'Dokploy'],
  ),
  Project(
    title: 'Orange Money Package',
    context: 'SONATEL ORANGE · 2024 – 2025',
    icon: Icons.account_balance_wallet,
    description:
        'Refonte des transferts wallet et de la facturation : transferts P2P et internationaux, annulations et packages de transactions sans frais, avec un microservice unifié de facturation partenaires.',
    tags: ['Java 21', 'Spring Cloud', 'Redis', 'Elasticsearch', 'Apigee'],
  ),
  Project(
    title: 'Orange Bank – Tik Tak',
    context: 'SONATEL ORANGE · 2024 – 2025',
    icon: Icons.credit_score,
    description:
        'Crédit mobile instantané pour les clients Orange Money : API de demande de prêt, d’autorisation bancaire, de consentement client et de décaissement, qui ramènent le traitement de plusieurs heures à quelques secondes.',
    tags: ['Java 21', 'Spring Boot', 'Keycloak', 'OpenShift'],
  ),
  Project(
    title: 'Buy Now Pay Later',
    context: 'SONATEL ORANGE · 2024 – 2025',
    icon: Icons.shopping_cart_checkout,
    description:
        'Prêt instantané pour les clients Orange Money en manque de solde, qui peuvent continuer à utiliser les services Orange Money tout de suite (forfaits Illimix, paiements marchands, paiement de factures…) et rembourser plus tard.',
    tags: ['Java 21', 'Spring Boot', 'Spring Cloud', 'Keycloak', 'Apigee'],
  ),
  Project(
    title: 'Tango SDK',
    context: 'SONATEL ORANGE · 2024 – 2025',
    icon: Icons.extension,
    description:
        'Starter Spring Boot interne utilisé par les équipes API pour intégrer le cœur transactionnel d’Orange Money : P2P, dépôt / retrait, paiement marchand, PinPad, correction et remboursement de transactions, avec une application de démo et une collection Postman.',
    tags: ['Java 21', 'Spring Boot 3', 'Maven', 'SonarQube', 'Jenkins'],
  ),
  Project(
    title: 'RAG sur la documentation des API',
    context: 'SONATEL ORANGE · 2024 – 2025',
    icon: Icons.smart_toy,
    description:
        'Preuve de concept d’un assistant à génération augmentée par la recherche, qui répond aux questions sur la documentation OpenAPI des API Orange, avec des modèles locaux et cloud.',
    tags: ['Spring AI', 'Ollama', 'pgvector', 'Bedrock', 'Docker'],
  ),
  Project(
    title: 'Docubase',
    context: 'SONATEL ORANGE · 2023',
    icon: Icons.folder_copy,
    description:
        'Système centralisé de gestion et d’indexation documentaire qui unifie les référentiels documentaires de l’écosystème Orange : API sécurisées de recherche, de dépôt et de téléchargement, avec reconnaissance optique de caractères (OCR).',
    tags: ['JHipster', 'Spring Cloud', 'Keycloak', 'Apigee', 'Jenkins'],
  ),
  Project(
    title: 'Plateforme de gestion de coopérative',
    context: 'COOPÉRATIVE SONATEL BAMBILOR',
    icon: Icons.landscape,
    description:
        'Plateforme web de gestion des membres, des terrains et des parcelles, du suivi des cotisations et de l’attribution automatique des parcelles pour une coopérative d’habitat.',
    tags: ['PHP', 'Symfony 5', 'Python'],
  ),
  Project(
    title: 'OMVG – Système d’information géographique',
    context: 'Freelance · 2022 – 2023',
    icon: Icons.map,
    description:
        'Étude et développement d’un SIG web pour l’OMVG, pour visualiser et gérer les données géographiques sur des cartes interactives.',
    tags: ['Django', 'PostgreSQL', 'Leaflet', 'QGIS'],
  ),
  Project(
    title: 'Gandoo – Chatbot RH',
    context: 'Projet personnel',
    icon: Icons.support_agent,
    description:
        'Chatbot d’IA générative (LLM + Spring AI) qui répond aux questions RH et accompagne l’intégration des nouvelles recrues.',
    tags: ['Spring AI', 'LLM', 'Java', 'Spring Boot'],
  ),
  Project(
    title: 'Covoiturage',
    context: 'Projet personnel',
    icon: Icons.directions_car,
    description:
        'Application de covoiturage pour publier et réserver des trajets, avec itinéraires sur carte et comptes utilisateurs sécurisés.',
    tags: ['Angular', 'Spring Boot', 'Spring Security', 'MySQL', 'Leaflet'],
  ),
];
