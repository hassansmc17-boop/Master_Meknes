/**
 * Données réelles pour le Portail Master PINEP - ENS Meknès
 * Semestre 1 (Temps Aménagé - Session d'Automne)
 * Les emails des professeurs sont laissés vides (en attente de communication officielle).
 */

const defaultMasterData = {
  info: {
    title: "Master PINEP - ENS Meknès",
    fullTitle: "Master Pédagogie Innovante de l'Enseignement Primaire",
    type: "Temps Aménagé - Mode Hybride (Présentiel & En ligne)",
    university: "Université Moulay Ismaïl - École Normale Supérieure de Meknès",
    academicYear: "2026 - 2027",
    semester: "Semestre 1 (Session d'automne)",
    mainRoom: "Salle C6 (Bâtiment ENS Meknès)"
  },
  announcements: [
    {
      id: "ann-0",
      title: "📚 Bibliothèque Complète S1 Mise à Jour (09/12/2026) — +35 Documents Classés !",
      date: "2026-12-09",
      badge: "Bibliothèque Complète",
      badgeColor: "emerald",
      content: "Tous les cours, fiches de révision, corrigés et livres de référence (Sciences 1, Psychologie de l'Enfant — Papalia 356p & Pr. Salah, Développement Cognitif — 73 slides Pr. Bourray, Littérature d'Enfance, Anglais & Corrigés, Python 100p + Corrigé TD2, et Calendrier 2026-2027) sont organisés et téléchargeables dans 'Cours & TD'."
    },
    {
      id: "ann-1",
      title: "📌 Planning des Exposés & Travaux Dirigés (TD)",
      date: "2026-11-14",
      badge: "Pédagogie",
      badgeColor: "emerald",
      content: "La répartition des sujets d'exposés par groupe pour les modules de Didactique et Psychologie de l'enfant est disponible dans l'onglet 'Exposés'."
    },
    {
      id: "ann-2",
      title: "📝 Évaluations & Examens de fin de Semestre 1",
      date: "2026-11-14",
      badge: "Examens",
      badgeColor: "rose",
      content: "Les dates prévisionnelles et les modalités d'évaluation (Épreuves écrites, QCM et Mini-projets de programmation) sont affichées dans l'onglet 'Examens'."
    },
    {
      id: "ann-3",
      title: "👥 Annuaire de la promotion 2026-2027",
      date: "2026-11-14",
      badge: "Promotion",
      badgeColor: "amber",
      content: "Retrouvez la liste des étudiants inscrits pour faciliter la formation des binômes de travail et des groupes d'exposé."
    }
  ],
  schedule: [
    {
      id: "sch-1",
      day: "Vendredi",
      dayIndex: 5,
      time: "18H00 - 21H00",
      module: "Langues étrangères",
      code: "M101",
      professor: "Pr. LAABIDI Abdelfattah",
      mode: "in-person",
      location: "Salle C6",
      meetingLink: "",
      notes: "Séance du vendredi soir. Amélioration des compétences linguistiques appliquées à l'enseignement.",
      semester: "S1"
    },
    {
      id: "sch-2",
      day: "Samedi",
      dayIndex: 6,
      time: "09H00 - 12H30",
      module: "Sciences 1 : concepts pour l'éveil scientifique",
      code: "M102",
      professor: "Pr. EL ALAOUI Lamiae",
      mode: "in-person",
      location: "Salle C6",
      meetingLink: "",
      notes: "Démarche d'investigation et transposition didactique en sciences expérimentales.",
      semester: "S1"
    },
    {
      id: "sch-3",
      day: "Samedi",
      dayIndex: 6,
      time: "12H30 - 15H30",
      module: "Littérature d'enfance et de jeunesse",
      code: "M103",
      professor: "Pr. BOUAZZA Mohammed",
      mode: "in-person",
      location: "Salle C6",
      meetingLink: "",
      notes: "Analyse d'albums jeunesse et scénarisation d'activités de lecture.",
      semester: "S1"
    },
    {
      id: "sch-4",
      day: "Samedi",
      dayIndex: 6,
      time: "15H30 - 18H30",
      module: "Algorithmes et Programmation de base de Python",
      code: "M104",
      professor: "Pr. CHADLI Adil",
      mode: "in-person",
      location: "Salle C6",
      meetingLink: "",
      notes: "TP sur ordinateurs portables : Variables, structures alternatives et boucles en Python.",
      semester: "S1"
    },
    {
      id: "sch-5",
      day: "Dimanche",
      dayIndex: 7,
      time: "09H00 - 12H30",
      module: "Introduction à la psychologie de l'enfant",
      code: "M105",
      professor: "Pr. SALAH Hamza",
      mode: "in-person",
      location: "Salle C6",
      meetingLink: "",
      notes: "Théories du développement de Piaget, Wallon et Vygotsky.",
      semester: "S1"
    },
    {
      id: "sch-6",
      day: "Dimanche",
      dayIndex: 7,
      time: "12H30 - 15H30",
      module: "Développement cognitif et mécanismes d'acquisition des langues chez l'enfant",
      code: "M106",
      professor: "Pr. Mouhcine SAIDI AMRANI",
      mode: "in-person",
      location: "Salle C6",
      meetingLink: "",
      notes: "Bilinguisme précoce et plasticité cérébrale chez l'apprenant du primaire.",
      semester: "S1"
    },
    {
      id: "sch-7",
      day: "Dimanche",
      dayIndex: 7,
      time: "15H30 - 18H30",
      module: "Soft Skills",
      code: "M107",
      professor: "Pr. NABIH Mohammed",
      mode: "in-person",
      location: "Salle C6",
      meetingLink: "",
      notes: "Communication interpersonnelle, posture professionnelle et gestion du stress.",
      semester: "S1"
    }
  ],
  modules: [
    {
      id: "mod-1",
      code: "M101",
      title: "Langues étrangères",
      professor: "Pr. LAABIDI Abdelfattah",
      email: "", // Laissé vide en attente de l'email officiel
      semester: "S1",
      daySlot: "Vendredi (18H00 - 21H00)",
      room: "Salle C6",
      color: "emerald",
      driveFolder: "",
      whatsappGroup: "",
      meetingLink: "",
      description: "Perfectionnement linguistique et méthodologies d'enseignement des langues pour le primaire.",
      resources: [
        {
          id: "res-1-1",
          title: "Module Anglais (S1) : The Impact of Early Reading Habits & Past Simple (Cours + Exercices)",
          type: "pdf",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Cours_TD_Anglais_Early_Reading_Habits_Past_Simple.pdf",
          size: "495 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-1-2",
          title: "Corrigé Anglais S1 : Early Reading Habits (Version annotée complète)",
          type: "pdf",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Corrige_Anglais_S1_Master_PInEP_Early_Reading.pdf",
          size: "975 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-1-3",
          title: "Module Anglais (S1) : Inclusive Education in Primary Schools (Challenges & Approaches)",
          type: "pdf",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Cours_TD_Anglais_Inclusive_Education_Primary_Schools.pdf",
          size: "532 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-1-4",
          title: "Corrigé Anglais S1 : Inclusive Education (Version annotée complète)",
          type: "pdf",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Corrige_Anglais_S1_Inclusive_Education_PInEP.pdf",
          size: "1.0 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-1-5",
          title: "Exercice Grammaire : Simple Present vs Present Progressive (Practice)",
          type: "assignment",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Exercice_Anglais_Simple_Present_vs_Present_Progressive.docx",
          size: "19 Ko (DOCX)",
          date: "2026-12-09"
        },
        {
          id: "res-1-6",
          title: "Module Anglais (S1) : Parental Involvement in Primary Education (Cours + Exercices)",
          type: "pdf",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Cours_TD_Anglais_Parental_Involvement_Primary_Education.pdf",
          size: "454 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-1-7",
          title: "Module Anglais (S1) : Classroom Management Techniques in Primary French Classes",
          type: "pdf",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Cours_TD_Anglais_Classroom_Management_Primary_French_Classes.pdf",
          size: "797 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-1-8",
          title: "Guide de Révision Anglais (Typst N&B) : Règles, Mémos & Exercices Progressifs Corrigés",
          type: "pdf",
          url: "cours/01_Langues_Etrangeres_Pr_LAABIDI/Guide_Revision_Anglais_Master_PINEP.pdf",
          size: "PDF Pro (8p)",
          date: "2026-12-25"
        }
      ]
    },
    {
      id: "mod-2",
      code: "M102",
      title: "Sciences 1 : concepts pour l'éveil scientifique",
      professor: "Pr. EL ALAOUI Lamiae",
      email: "",
      semester: "S1",
      daySlot: "Samedi (09H00 - 12H30)",
      room: "Salle C6",
      color: "blue",
      driveFolder: "",
      whatsappGroup: "",
      meetingLink: "",
      description: "Didactique des sciences d'éveil, démarche expérimentale et démarche d'investigation.",
      resources: [
        {
          id: "res-2-1",
          title: "Diaporama Séance 2 : Écologie générale, Écosystèmes & Pyramides trophiques",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Cours_Seance2_Ecologie_Ecosystemes_Pr_EL_ALAOUI.pdf",
          size: "2.96 Mo",
          date: "2026-11-14"
        },
        {
          id: "res-2-2",
          title: "Cours Synthèse : Biologie & Écologie Générale — Micronutriments, Écosystèmes & Réseaux trophiques",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Cours_Synthese_Biologie_Ecologie_Generale_Micronutriments.pdf",
          size: "95 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-2-3",
          title: "Cours Complet : Biologie des populations et des organismes (Dr. Atoussi Sadek - 57 pages)",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Cours_Biologie_Populations_Organismes_Dr_Atoussi.pdf",
          size: "13.3 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-2-4",
          title: "Fiches Révision Biologie Cellulaire (4 fiches : ATP/Biochimie, Osmose, Eucaryotes/Procaryotes, Cellule Végétale)",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Fiche_Revision_Biochimie_Energetique_Cellulaire_ATP.pdf",
          size: "4 fiches PDF",
          date: "2026-12-09"
        },
        {
          id: "res-2-5",
          title: "Fiches : Composition moléculaire & Niveaux d'organisation du monde vivant",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Cours_Composition_Moleculaire_Matiere_Vivante.pdf",
          size: "49 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-2-6",
          title: "Article ScienceDirect + Fiche Bibliographique : Carences et excès en micronutriments (2023)",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Article_Revue_Carences_Exces_Micronutriments_2023.pdf",
          size: "1.76 Mo",
          date: "2026-11-14"
        },
        {
          id: "res-2-7",
          title: "Zones Humides : Fonctions naturelles et valeurs socio-économiques (Diaporama)",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Cours_Zones_Humides_Fonctions_Naturelles_SocioEconomiques.pptx",
          size: "551 Ko (PPTX)",
          date: "2026-12-09"
        },
        {
          id: "res-2-8",
          title: "Exposé Géodynamique : Tectonique des plaques et volcanisme (26 slides)",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Expose_Geodynamique_Tectonique_Plaques_Volcanisme.pptx",
          size: "6.0 Mo (PPTX)",
          date: "2026-12-09"
        },
        {
          id: "res-2-9",
          title: "Exposé Santé : Pollution, Asthme et Cancer chez l'enfant (24 slides)",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Expose_SVT_Pollution_Asthme_Cancer_Sante_Enfant.pptx",
          size: "24.1 Mo (PPTX)",
          date: "2026-12-09"
        },
        {
          id: "res-2-10",
          title: "Programme officiel des Exposés & Répartition SVT (XLSX + DOCX)",
          type: "assignment",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Programme_Officiel_Exposes_Sciences1_2026_2027.xlsx",
          size: "54 Ko",
          date: "2026-11-22"
        },
        {
          id: "res-2-11",
          title: "TD 1 : Travaux Dirigés Sciences 1 — Lexique & Exercices (Pr. L. El Alaoui)",
          type: "pdf",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/TD1_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI.pdf",
          size: "250 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-2-12",
          title: "Liste des Sujets d'Exposés Sciences 1 — Binômes & Modes de présentation",
          type: "assignment",
          url: "cours/02_Sciences1_Eveil_Scientifique_Pr_EL_ALAOUI/Liste_Sujets_Exposes_Sciences1_Master_SVT.docx",
          size: "23 Ko (DOCX)",
          date: "2026-12-25"
        }
      ]
    },
    {
      id: "mod-3",
      code: "M103",
      title: "Littérature d'enfance et de jeunesse",
      professor: "Pr. BOUAZZA Mohammed",
      email: "",
      semester: "S1",
      daySlot: "Samedi (12H30 - 15H30)",
      room: "Salle C6",
      color: "amber",
      driveFolder: "",
      whatsappGroup: "",
      meetingLink: "",
      description: "Typologie de la littérature jeunesse, sémiotique du texte illustré et médiation du livre.",
      resources: [
        {
          id: "res-3-1",
          title: "Cours Complet (51 slides) : Littérature d'enfance et de jeunesse - Repères & Didactique (Pr. Omar Benjelloun)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Cours_Complet_Litterature_Jeunesse_Pr_Omar_Benjelloun.pptx",
          size: "148 Ko (PPTX)",
          date: "2026-12-09"
        },
        {
          id: "res-3-2",
          title: "Séance Pratique : L'album de jeunesse en classe — The Rabbit Listened (Cori Doerrfeld)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Seance_Pratique_Album_Jeunesse_The_Rabbit_Listened.pdf",
          size: "380 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-3-3",
          title: "Cours Séance 1 : أدب الطفل - تعريفات ومناقشات (Définitions, statuts et débats - Pr. Bouazza)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Cours_Seance1_Definitions_Debats_Pr_BOUAZZA.pdf",
          size: "782 Ko",
          date: "2026-11-02"
        },
        {
          id: "res-3-4",
          title: "Cours : أدب الطفل من النشاط الثقافي إلى إشكالية الخطاب الأدبي (10 pages)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Cours_Adab_Al_Tifl_Activite_Culturelle_Discours_Litteraire.pdf",
          size: "100 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-3-5",
          title: "Polycopié : محاضرات مادة أدب الأطفال — Dr. Ahmed Hussein Al-Sharifi (67 pages, 2024)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Polycopie_Lectures_Adab_Al_Atfal_Dr_Al_Sharifi_2024.pdf",
          size: "1.6 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-3-6",
          title: "Ouvrage : أدب الأطفال: أهدافه وسماته — Mohammed Hassan Brighich (260 pages)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Livre_Adab_Al_Atfal_Ahdafuhu_Wa_Simatuhu_Brighich.pdf",
          size: "9.0 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-3-7",
          title: "Ouvrage de Référence : في أدب الأطفال (Dr. Ali Al-Hadidi - 330 pages)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Livre_Reference_Fi_Adab_Al_Atfal_Dr_Ali_Al_Hadidi.pdf",
          size: "8.7 Mo",
          date: "2026-11-22"
        },
        {
          id: "res-3-8",
          title: "Synthèse : Morphologie du conte (Vladimir Propp, 118p) & Bienfaits de la littérature jeunesse",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Resume_Morphologie_du_Conte_Vladimir_Propp.pdf",
          size: "2.2 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-3-9",
          title: "المحاضرة 1 : مرحلة الطفولة وخصائصها (النمو الإدراكي واللغوي عند الطفل)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Cours_Seance1_Phase_Enfance_Caracteristiques_Pr_BOUAZZA.pdf",
          size: "468 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-3-10",
          title: "المحاضرة 3 : وظائف أدب الطفل وخصائصه (التربية الجمالية والخلقية واللغوية)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Cours_Seance3_Fonctions_Caracteristiques_Litterature_Enfant_Pr_BOUAZZA.pdf",
          size: "625 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-3-11",
          title: "المحاضرة 4 : نشأة أدب الطفل وتطوره (في العالم وفي العالم العربي)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Cours_Seance4_Genese_Evolution_Litterature_Enfant_Pr_BOUAZZA.pdf",
          size: "551 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-3-12",
          title: "مجموعة قصصية للأطفال : نصائح مهملة — زكريا تامر (رسوم رؤوف الكراي، 46 صفحة)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Recueil_Nassaih_Muhmala_Zakaria_Tamer_Adab_Al_Tifl.pdf",
          size: "5.6 Mo",
          date: "2026-12-25"
        },
        {
          id: "res-3-13",
          title: "Travail de Groupe (PDF 6p) : Scénario Pédagogique — La Boîte à Merveilles (3e, 4e, 5e AEP)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Scenario_Pedagogique_La_Boite_a_Merveilles_3_4_5_AEP.pdf",
          size: "PDF Pro (6p)",
          date: "2026-12-28"
        },
        {
          id: "res-3-14",
          title: "Diaporama DataShow (PPTX 8 slides) : La Boîte à Merveilles (Avant / Pendant / Après l'écoute)",
          type: "pdf",
          url: "cours/03_Litterature_Enfance_Jeunesse_Pr_BOUAZZA/Presentation_DataShow_La_Boite_a_Merveilles_3_4_5_AEP.pptx",
          size: "PPTX (8 slides)",
          date: "2026-12-28"
        }
      ]
    },
    {
      id: "mod-4",
      code: "M104",
      title: "Algorithmes et Programmation de base de Python",
      professor: "Pr. CHADLI Adil",
      email: "",
      semester: "S1",
      daySlot: "Samedi (15H30 - 18H30)",
      room: "Salle C6",
      color: "indigo",
      driveFolder: "",
      whatsappGroup: "",
      meetingLink: "",
      description: "Logique algorithmique, syntaxe Python, pensée computationnelle et introduction aux TICE.",
      resources: [
        {
          id: "res-4-1",
          title: "Cours Complet d'Informatique & Python (100 pages) — Variables, Boucles, Listes, Fonctions, Numérique",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Cours_Complet_Informatique_Python_100pages_2026_2027.pdf",
          size: "3.36 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-4-2",
          title: "Exemples Séance 1 (Jupyter) : input(), print() formaté et conditions if/else",
          type: "code",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Exemples_Seance1_Python_Input_Print_If.pdf",
          size: "67 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-4-3",
          title: "TD 2 : Instructions de base (Booléens, tables de vérité, conditions 'if' et variables)",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/TD2_Instructions_Base_Variables_Booleens.pdf",
          size: "329 Ko",
          date: "2026-11-14"
        },
        {
          id: "res-4-4",
          title: "Corrigé Officiel du TD 2 : Instructions de base en Python (4 pages)",
          type: "code",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/TD2_Corrige_Instructions_Base_Python.pdf",
          size: "8 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-4-4b",
          title: "TD 2 + Solutions Détaillées (Version Compacte 2 Pages N&B : Page 1 Sujet / Page 2 Corrigé)",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/TD2_Python_Sujet_Et_Correction_2pages.pdf",
          size: "PDF (2p)",
          date: "2026-12-27"
        },
        {
          id: "res-4-5",
          title: "Présentation Ch. 1 : Introduction à Python (Gaddis)",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Cours_Ch1_Introduction_Python_Gaddis.ppt",
          size: "885 Ko (PPT)",
          date: "2026-12-09"
        },
        {
          id: "res-4-6",
          title: "Notebook Jupyter : Cours Programmation en Python Complet (65 cellules)",
          type: "code",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Notebook_Cours_Python_Complet.ipynb",
          size: "228 Ko (IPYNB)",
          date: "2026-12-25"
        },
        {
          id: "res-4-7",
          title: "Notebook Jupyter : Support de Cours & TP Pandas pour Études Littéraires",
          type: "code",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Notebook_Support_Pandas_Etudes_Litteraires.ipynb",
          size: "473 Ko (IPYNB)",
          date: "2026-12-25"
        },
        {
          id: "res-4-8",
          title: "Exemples Matplotlib : Graphiques Python (plot, bar, scatter, sin/cos NumPy)",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Exemples_Matplotlib_Graphiques_Python_Pr_CHADLI.pdf",
          size: "183 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-4-9",
          title: "Épreuve Examen 2024-2025 : Python, Module NumPy & SciPy odeint (Pr. Chadli)",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Examen_2024_2025_Python_NumPy_SciPy_Pr_CHADLI.pdf",
          size: "358 Ko",
          date: "2026-12-25"
        },
        {
          id: "res-4-10",
          title: "Guide de Révision Examen (Typst) : Synthèse, Exemples Corrigés, Annales 2024-2025 & Quiz",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Guide_Revision_Examen_Python_Master_PINEP.pdf",
          size: "PDF Pro",
          date: "2026-12-25"
        },
        {
          id: "res-4-11",
          title: "Banque QCM Examen (Typst N&B) : 50 QCM sur le Cours 100p & Compréhension + Corrigés",
          type: "pdf",
          url: "cours/04_Python_Algorithmique_Pr_CHADLI/Banque_QCM_Examen_Python_Cours_Complet.pdf",
          size: "PDF Pro (6p)",
          date: "2026-12-27"
        }
      ]
    },
    {
      id: "mod-5",
      code: "M105",
      title: "Introduction à la psychologie de l'enfant",
      professor: "Pr. SALAH Hamza",
      email: "",
      semester: "S1",
      daySlot: "Dimanche (09H00 - 12H30)",
      room: "Salle C6",
      color: "rose",
      driveFolder: "",
      whatsappGroup: "",
      meetingLink: "",
      description: "Théories du développement psychomoteur, affectif et intellectuel de l'enfant d'âge primaire.",
      resources: [
        {
          id: "res-5-1",
          title: "Cours Pr. Hamza Salah (ENS S1) : مقدمة في علم النفس النمو وعلم النفس التربوي (4 pages compactées)",
          type: "pdf",
          url: "cours/05_Psychologie_Enfant_Pr_SALAH/Cours_Intro_Psychologie_Enfant_Developpement_Education_Pr_Salah.pdf",
          size: "1.5 Mo (4p)",
          date: "2026-12-28"
        },
        {
          id: "res-5-2",
          title: "Ouvrage de Référence : Psychologie du développement de l'enfant — Papalia & Martorell (9e éd., 356p)",
          type: "pdf",
          url: "cours/05_Psychologie_Enfant_Pr_SALAH/Livre_Psychologie_Developpement_Enfant_9e_Papalia_356p.pdf",
          size: "19.2 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-5-3",
          title: "Chapitre 7 (Papalia) : Développement physique, cognitif, Piaget & mémoire (34 pages)",
          type: "pdf",
          url: "cours/05_Psychologie_Enfant_Pr_SALAH/Chapitre7_Developpement_Physique_Cognitif_Papalia_34p.pdf",
          size: "1.56 Mo",
          date: "2026-12-09"
        },
        {
          id: "res-5-4",
          title: "Introduction à la psychologie du développement (Tourrette & Guidetti, 4e éd. - 29 pages)",
          type: "pdf",
          url: "cours/05_Psychologie_Enfant_Pr_SALAH/Extrait_Intro_Psychologie_Developpement_Tourrette_Guidetti.pdf",
          size: "957 Ko",
          date: "2026-12-09"
        },
        {
          id: "res-5-5",
          title: "Résumé détaillé : An Introduction to Child Psychology (Charles W. Waddell - 12 chapitres)",
          type: "pdf",
          url: "cours/05_Psychologie_Enfant_Pr_SALAH/Resume_An_Introduction_to_Child_Psychology_Waddell.pdf",
          size: "18 Ko",
          date: "2026-12-09"
        }
      ]
    },
    {
      id: "mod-6",
      code: "M106",
      title: "Développement cognitif et mécanismes d'acquisition des langues chez l'enfant",
      professor: "Pr. Mouhcine SAIDI AMRANI",
      email: "",
      semester: "S1",
      daySlot: "Dimanche (12H30 - 15H30)",
      room: "Salle C6",
      color: "teal",
      driveFolder: "",
      whatsappGroup: "",
      meetingLink: "",
      description: "Neurolinguistique, mécanismes cognitifs de l'acquisition de la langue maternelle et seconde.",
      resources: [
        {
          id: "res-6-1",
          title: "Cours Complet (73 slides) : Développement cognitif et mécanisme d'acquisition des langues (Pr. Mounir Bourray)",
          type: "pdf",
          url: "cours/06_Developpement_Cognitif_Acquisition_Langues_Pr_SAIDI_AMRANI/Cours_Complet_Developpement_Cognitif_Acquisition_Langues_73slides_Pr_Bourray.pptx",
          size: "224 Ko (PPTX)",
          date: "2026-12-09"
        },
        {
          id: "res-6-2",
          title: "Programme Officiel des Exposés : Développement cognitif & Acquisition des langues (XLSX)",
          type: "assignment",
          url: "cours/06_Developpement_Cognitif_Acquisition_Langues_Pr_SAIDI_AMRANI/Programme_Exposes_Developpement_Cognitif_Acquisition_Langues.xlsx",
          size: "13 Ko (XLSX)",
          date: "2026-12-09"
        }
      ]
    },
    {
      id: "mod-7",
      code: "M107",
      title: "Soft Skills",
      professor: "Pr. NABIH Mohammed",
      email: "",
      semester: "S1",
      daySlot: "Dimanche (15H30 - 18H30)",
      room: "Salle C6",
      color: "purple",
      driveFolder: "",
      whatsappGroup: "",
      meetingLink: "",
      description: "Compétences de communication interpersonnelle, gestion des émotions et posture d'enseignant innovant.",
      resources: [
        {
          id: "res-7-1",
          title: "Cours 1 : Techniques d'écoute active, de prise de parole et de communication non-violente",
          type: "pdf",
          url: "#",
          size: "2.1 Mo",
          date: "2026-11-05"
        },
        {
          id: "res-7-2",
          title: "Atelier pratique 1 : Jeux de rôle et simulations de gestion de conflits en classe",
          type: "assignment",
          url: "#",
          size: "Guide d'atelier",
          date: "2026-11-12"
        }
      ]
    }
  ],
  exams: [
    {
      id: "ex-1",
      module: "Algorithmes et Programmation de base de Python",
      code: "M104",
      professor: "Pr. CHADLI Adil",
      date: "Samedi 09 Janvier 2027",
      time: "15H30 - 18H30",
      type: "Épreuve Pratique sur Machine & Mini-Projet",
      room: "Salle C6 / Labo Info",
      weight: "50% Écrit + 50% TP",
      status: "À venir",
      description: "Exercices d'algorithmique et codage de scripts Python (boucles, fonctions, manipulation de listes)."
    },
    {
      id: "ex-2",
      module: "Sciences 1 : concepts pour l'éveil scientifique",
      code: "M102",
      professor: "Pr. EL ALAOUI Lamiae",
      date: "Samedi 16 Janvier 2027",
      time: "09H00 - 11H30",
      type: "Épreuve Écrite sur Table",
      room: "Salle C6",
      weight: "60% Écrit + 40% Fiche Pédagogique",
      status: "À venir",
      description: "Questions de cours sur la démarche d'investigation et conception d'une séquence pédagogique complète."
    },
    {
      id: "ex-3",
      module: "Introduction à la psychologie de l'enfant",
      code: "M105",
      professor: "Pr. SALAH Hamza",
      date: "Dimanche 17 Janvier 2027",
      time: "09H00 - 11H30",
      type: "Dissertation & Étude de Cas",
      room: "Salle C6",
      weight: "70% Examen final + 30% Contrôle Continu",
      status: "À venir",
      description: "Analyse d'une situation d'apprentissage à la lumière des théories piagétiennes et vygotskiennes."
    },
    {
      id: "ex-4",
      module: "Littérature d'enfance et de jeunesse",
      code: "M103",
      professor: "Pr. BOUAZZA Mohammed",
      date: "Samedi 23 Janvier 2027",
      time: "12H30 - 15H00",
      type: "Épreuve Écrite & Dossier de Lecture",
      room: "Salle C6",
      weight: "50% Examen + 50% Dossier",
      status: "À venir",
      description: "Analyse d'un extrait d'album jeunesse et proposition d'un dispositif de médiation littéraire."
    },
    {
      id: "ex-5",
      module: "Développement cognitif et mécanismes d'acquisition des langues",
      code: "M106",
      professor: "Pr. Mouhcine SAIDI AMRANI",
      date: "Dimanche 24 Janvier 2027",
      time: "12H30 - 15H00",
      type: "QCM Approfondi & Questions de Synthèse",
      room: "Salle C6",
      weight: "60% Examen + 40% TD",
      status: "À venir",
      description: "Évaluation sur les mécanismes psycholinguistiques de l'apprentissage de la L1 et L2."
    },
    {
      id: "ex-6",
      module: "Langues étrangères",
      code: "M101",
      professor: "Pr. LAABIDI Abdelfattah",
      date: "Vendredi 29 Janvier 2027",
      time: "18H00 - 20H30",
      type: "Épreuve Écrite & Compréhension",
      room: "Salle C6",
      weight: "70% Examen + 30% Participation",
      status: "À venir",
      description: "Compréhension de textes didactiques et rédaction d'une consigne pédagogique contextualisée."
    },
    {
      id: "ex-7",
      module: "Soft Skills",
      code: "M107",
      professor: "Pr. NABIH Mohammed",
      date: "Dimanche 31 Janvier 2027",
      time: "15H30 - 18H30",
      type: "Soutenance Orale & Portfolio Personnel",
      room: "Salle C6",
      weight: "50% Présentation Orale + 50% Portfolio",
      status: "À venir",
      description: "Présentation individuelle de 10 min sur une compétence clé (ex: Gestion du temps, Leadership, Écoute active)."
    }
  ],
  exposes: [
  {
    "id": "exp-1",
    "title": "La démarche d'investigation appliquée à l'astronomie à l'école primaire",
    "module": "Sciences 1 : concepts pour l'éveil scientifique",
    "professor": "Pr. EL ALAOUI Lamiae",
    "students": [
      "Khadija Alaoui Ismaili",
      "Younes Aghray",
      "Fatima Kebbou"
    ],
    "presentationDate": "Samedi 05 Décembre 2026",
    "status": "À venir",
    "duration": "20 min + 10 min débat",
    "materials": "Slides PPT + Fiche d'investigation"
  },
  {
    "id": "exp-2",
    "title": "Le rôle de l'album sans texte dans le développement de l'imaginaire chez l'enfant",
    "module": "Littérature d'enfance et de jeunesse",
    "professor": "Pr. BOUAZZA Mohammed",
    "students": [
      "Abdelali Ouhri",
      "Mohamed Ourrahho",
      "Hafid Bouakchach"
    ],
    "presentationDate": "Samedi 12 Décembre 2026",
    "status": "À venir",
    "duration": "20 min + 10 min débat",
    "materials": "Corpus d'albums + Grille sémiotique"
  },
  {
    "id": "exp-3",
    "title": "L'intelligence artificielle et la programmation Python au service de l'apprentissage des mathématiques",
    "module": "Algorithmes et Programmation de base de Python",
    "professor": "Pr. CHADLI Adil",
    "students": [
      "Rachid El Amraouy",
      "Imane Tarid",
      "Hassan Mansouri"
    ],
    "presentationDate": "Samedi 19 Décembre 2026",
    "status": "À venir",
    "duration": "25 min avec démonstration",
    "materials": "Notebook Python + Fiches d'activités"
  },
  {
    "id": "exp-4",
    "title": "Impact du bilinguisme précoce sur le développement des fonctions exécutives",
    "module": "Développement cognitif et mécanismes d'acquisition des langues chez l'enfant",
    "professor": "Pr. Mouhcine SAIDI AMRANI",
    "students": [
      "Youssef Salle",
      "Mohamed Ouarad",
      "Assma Joundi"
    ],
    "presentationDate": "Dimanche 20 Décembre 2026",
    "status": "À venir",
    "duration": "20 min",
    "materials": "Revue de littérature (PDF) + Diaporama"
  },
  {
    "id": "exp-5",
    "title": "Gestion du stress, posture professionnelle et écoute active chez l'enseignant innovant",
    "module": "Soft Skills",
    "professor": "Pr. NABIH Mohammed",
    "students": [
      "Fatima Ezzahra Berki",
      "Lhoussaine Bourbi",
      "Hicham Boutserfine"
    ],
    "presentationDate": "Dimanche 27 Décembre 2026",
    "status": "À venir",
    "duration": "20 min + Atelier",
    "materials": "Fiche pratique auto-évaluation"
  }
],
  students: [
  {
    "id": "std-1",
    "fullName": "Khadija Alaoui Ismaili",
    "city": "Meknes",
    "specialty": "Bilingue - Maths"
  },
  {
    "id": "std-2",
    "fullName": "Younes Aghray",
    "city": "Meknes",
    "specialty": "Bilingue"
  },
  {
    "id": "std-3",
    "fullName": "Fatima Kebbou",
    "city": "Meknes",
    "specialty": "Bilingue - bcg / droit privé"
  },
  {
    "id": "std-4",
    "fullName": "Samira Tarmidi",
    "city": "Meknes",
    "specialty": "Bilingue - sociologie"
  },
  {
    "id": "std-5",
    "fullName": "Abdelghani Boubekri",
    "city": "Meknes",
    "specialty": "Primaire arabe - licence physique"
  },
  {
    "id": "std-6",
    "fullName": "Naima Aabi",
    "city": "Meknes",
    "specialty": "Primaire bilingue - biologie"
  },
  {
    "id": "std-7",
    "fullName": "Achraf Med Berrada",
    "city": "Meknes",
    "specialty": "Prof d'arts collège - licence études fr."
  },
  {
    "id": "std-8",
    "fullName": "Abouhali Badr",
    "city": "Meknes",
    "specialty": "Français secondaire qualifiant - licence études fr."
  },
  {
    "id": "std-9",
    "fullName": "Achaoui Mouaad",
    "city": "Meknes",
    "specialty": "Primaire amazighya - licence géog., amazighya"
  },
  {
    "id": "std-10",
    "fullName": "Youssef Elmetrouch",
    "city": "Meknes",
    "specialty": "Bilingue - économie et gestion"
  },
  {
    "id": "std-11",
    "fullName": "Amina Gastoune",
    "city": "Meknes",
    "specialty": "Français"
  },
  {
    "id": "std-12",
    "fullName": "Youssef Salle",
    "city": "Taza",
    "specialty": "Primaire - études françaises"
  },
  {
    "id": "std-13",
    "fullName": "Mohamed Ouarad",
    "city": "Taza",
    "specialty": "Bilingue - licence biologie, français"
  },
  {
    "id": "std-14",
    "fullName": "Rachid El Amraouy",
    "city": "Fès",
    "specialty": "Primaire - licence géologie"
  },
  {
    "id": "std-15",
    "fullName": "Imane Tarid",
    "city": "Fès",
    "specialty": "Primaire bilingue - lp droit et technique d’assurance"
  },
  {
    "id": "std-16",
    "fullName": "Hafid Bouakchach",
    "city": "Midelt",
    "specialty": "Français - licence physique"
  },
  {
    "id": "std-17",
    "fullName": "Mohamed Ourrahho",
    "city": "Midelt",
    "specialty": "Primaire - licence géographie"
  },
  {
    "id": "std-18",
    "fullName": "Abdelali Ouhri",
    "city": "Midelt",
    "specialty": "Primaire"
  },
  {
    "id": "std-19",
    "fullName": "Hassan Mansouri",
    "city": "Boumia",
    "specialty": "Primaire bilingue - licence chimie"
  },
  {
    "id": "std-20",
    "fullName": "Assma Joundi",
    "city": "Boumia",
    "specialty": "Primaire - licence économie"
  },
  {
    "id": "std-21",
    "fullName": "Fatima Ezzahra Berki",
    "city": "Imilchil",
    "specialty": "Bilingue - licence biotech microbienne"
  },
  {
    "id": "std-22",
    "fullName": "Lhoussaine Bourbi",
    "city": "Boulemane",
    "specialty": "Primaire maths bilingue - licence physique appliquée."
  },
  {
    "id": "std-23",
    "fullName": "Hicham Boutserfine",
    "city": "Boulemane",
    "specialty": "Primaire double - études anglaises"
  },
  {
    "id": "std-24",
    "fullName": "Ibtissam El Oujjaini",
    "city": "Taounat",
    "specialty": "Primaire - licence droit privé"
  },
  {
    "id": "std-25",
    "fullName": "Monaim Laassire",
    "city": "Khenifra",
    "specialty": "Primaire bilingue - licence biologie et santé"
  },
  {
    "id": "std-26",
    "fullName": "Zineb Essafi",
    "city": "Khenifra",
    "specialty": "Primaire - licence géographie"
  },
  {
    "id": "std-27",
    "fullName": "Mchich Nassira",
    "city": "El hajeb",
    "specialty": "Primaire - licence physique"
  },
  {
    "id": "std-28",
    "fullName": "Azzeddine Lafissi",
    "city": "Marrakech",
    "specialty": "Primaire bilingue - licence biologie"
  },
  {
    "id": "std-29",
    "fullName": "Zakaria Es-safy",
    "city": "Sidi Slimane",
    "specialty": "Bilingue - licence agroalimentaire"
  },
  {
    "id": "std-30",
    "fullName": "Hassan Fadili",
    "city": "Errachidia tinjdad",
    "specialty": "Primaire bilingue - licence en grh"
  },
  {
    "id": "std-31",
    "fullName": "Oumani El Mustapha",
    "city": "Autre",
    "specialty": "Primaire - licence chimie"
  },
  {
    "id": "std-32",
    "fullName": "Khalid Amaati",
    "city": "Autre",
    "specialty": "Langue espagnole"
  },
  {
    "id": "std-33",
    "fullName": "Abderrahmane El Borjaoui",
    "city": "Autre",
    "specialty": "Langue française"
  }
]
};
