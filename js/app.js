/**
 * Master PINEP - ENS Meknès
 * Application Logic, Authentication & Ultra-Dynamic UI
 */

const STORAGE_KEY = 'ens_meknes_master_pinep_v6';
const THEME_KEY = 'ens_theme_mode';
const AUTH_STORAGE_KEY = 'ens_pinep_auth_user_v4';

/**
 * ========================================================
 * IDENTIFIANTS SÉCURISÉS & CONFIDENTIELS (PERSONNALISABLES)
 * ========================================================
 */
const SECURITY_ACCOUNTS = [
  {
    username: "HASSAN",
    password: "HASSAN2026",
    displayName: "Professeur Hassan Mansouri",
    role: "Organisateur Master PINEP"
  },
  {
    username: "HASSAN.MANSOURI",
    password: "Hassan@ENS",
    displayName: "Hassan Mansouri",
    role: "Étudiant Master PINEP"
  }
];

let appData = null;
let currentUser = null;
let currentFilter = 'all'; // 'all', 'in-person', 'online'
let searchQuery = '';
let activeTab = 'modules';
let selectedProfFilter = 'all';

document.addEventListener('DOMContentLoaded', () => {
  initTheme();
  loadData();
  setupEventListeners();
  renderAll();
  initAuth();
});

// Load data from LocalStorage or fallback to defaultMasterData
function loadData() {
  const saved = localStorage.getItem(STORAGE_KEY);
  if (saved) {
    try {
      appData = JSON.parse(saved);
      if (!appData.exams) appData.exams = defaultMasterData.exams;
      if (!appData.exposes) appData.exposes = defaultMasterData.exposes;
      if (!appData.students) appData.students = defaultMasterData.students;
    } catch (e) {
      console.error('Erreur chargement localStorage:', e);
      appData = JSON.parse(JSON.stringify(defaultMasterData));
    }
  } else {
    appData = JSON.parse(JSON.stringify(defaultMasterData));
    saveData();
  }
}

function saveData() {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(appData));
}

// Dark/Light Theme
function initTheme() {
  const isDark = localStorage.getItem(THEME_KEY) === 'dark' || 
    (!localStorage.getItem(THEME_KEY) && window.matchMedia('(prefers-color-scheme: dark)').matches);
  if (isDark) {
    document.documentElement.classList.add('dark');
    updateThemeIcon(true);
  } else {
    document.documentElement.classList.remove('dark');
    updateThemeIcon(false);
  }
}

function toggleTheme() {
  const isDark = document.documentElement.classList.toggle('dark');
  localStorage.setItem(THEME_KEY, isDark ? 'dark' : 'light');
  updateThemeIcon(isDark);
  showToast(isDark ? 'Mode sombre activé' : 'Mode clair activé', isDark ? 'moon' : 'sun');
}

function updateThemeIcon(isDark) {
  const icon = document.getElementById('theme-icon');
  if (icon) {
    icon.setAttribute('data-lucide', isDark ? 'sun' : 'moon');
    lucide.createIcons();
  }
}

// Toast notification
function showToast(message, iconName = 'check-circle') {
  const toast = document.getElementById('toast-notification');
  const toastMsg = document.getElementById('toast-message');
  const toastIcon = document.getElementById('toast-icon');

  if (!toast || !toastMsg) return;

  toastMsg.textContent = message;
  if (toastIcon && iconName) {
    toastIcon.setAttribute('data-lucide', iconName);
  }

  lucide.createIcons();
  toast.classList.add('show');

  setTimeout(() => {
    toast.classList.remove('show');
  }, 2800);
}

// Setup Event Listeners
function setupEventListeners() {
  document.getElementById('btn-theme')?.addEventListener('click', toggleTheme);
  document.getElementById('btn-print')?.addEventListener('click', () => window.print());

  const handleSearch = (e) => {
    searchQuery = e.target.value.toLowerCase().trim();
    renderAll();
  };
  document.getElementById('global-search')?.addEventListener('input', handleSearch);
  document.getElementById('global-search-mobile')?.addEventListener('input', handleSearch);

  // Tabs
  const tabConfigs = [
    { id: 'tab-modules', view: 'modules' },
    { id: 'tab-professors', view: 'professors' }
  ];

  tabConfigs.forEach(tab => {
    document.getElementById(tab.id)?.addEventListener('click', () => {
      activeTab = tab.view;
      switchTab(tab.view);
    });
  });

  // Filter chips (Schedule view)
  document.querySelectorAll('.filter-chip').forEach(btn => {
    btn.addEventListener('click', () => {
      document.querySelectorAll('.filter-chip').forEach(b => {
        b.className = 'filter-chip px-3.5 py-1.5 text-xs font-semibold rounded-xl bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-200 dark:hover:bg-slate-700 transition flex items-center gap-1.5';
      });
      btn.className = 'filter-chip px-3.5 py-1.5 text-xs font-bold rounded-xl bg-emerald-600 text-white shadow-xs transition flex items-center gap-1.5';
      currentFilter = btn.dataset.filter;
      renderSchedule();
    });
  });

  setupModals();

  // Auth Listeners
  document.getElementById('form-login')?.addEventListener('submit', handleLogin);
  document.getElementById('btn-logout')?.addEventListener('click', handleLogout);
  document.getElementById('btn-toggle-pwd')?.addEventListener('click', togglePasswordVisibility);
}

// Authentication Logic
function initAuth() {
  const savedUser = localStorage.getItem(AUTH_STORAGE_KEY) || sessionStorage.getItem(AUTH_STORAGE_KEY);
  if (savedUser) {
    try {
      currentUser = JSON.parse(savedUser);
      applyAuthenticatedState(currentUser);
      return;
    } catch (e) {
      console.error(e);
    }
  }
  showAuthOverlay();
}

function showAuthOverlay() {
  const overlay = document.getElementById('auth-overlay');
  const userBadge = document.getElementById('user-badge');
  if (overlay) overlay.classList.remove('hidden');
  if (userBadge) {
    userBadge.classList.add('hidden');
    userBadge.classList.remove('flex');
  }
  lucide.createIcons();
}

function applyAuthenticatedState(user) {
  const overlay = document.getElementById('auth-overlay');
  const userBadge = document.getElementById('user-badge');
  const userName = document.getElementById('user-name');
  const userAvatar = document.getElementById('user-avatar');

  if (overlay) overlay.classList.add('hidden');
  if (userBadge) {
    userBadge.classList.remove('hidden');
    userBadge.classList.add('flex');
  }
  if (userName) userName.textContent = user.fullName;
  if (userAvatar) {
    userAvatar.textContent = user.fullName.split(' ').map(n => n[0]).slice(0, 2).join('').toUpperCase();
  }
  lucide.createIcons();
}

function handleLogin(e) {
  e.preventDefault();
  const usernameInput = document.getElementById('login-username').value.trim();
  const passwordInput = document.getElementById('login-password').value.trim();
  const remember = document.getElementById('login-remember')?.checked;
  const errorBox = document.getElementById('login-error');
  const errorText = document.getElementById('login-error-text');

  if (!usernameInput || !passwordInput) return;

  const uClean = usernameInput.toLowerCase().replace(/[^a-z0-9]/g, '');
  const pClean = passwordInput.trim();

  let matchedAccount = null;

  // 1. Organisateur prioritaire : HASSAN / HASSAN2026
  if (uClean === 'hassan' && pClean.toUpperCase() === 'HASSAN2026') {
    matchedAccount = {
      fullName: 'Professeur Hassan Mansouri',
      role: 'Organisateur Master PINEP'
    };
  }

  // 2. Modèle Étudiant : HASSAN.MANSOURI / Hassan@ENS
  if (!matchedAccount && (uClean === 'hassanmansouri' || uClean === 'mansourihassan')) {
    if (pClean.toLowerCase() === 'hassan@ens' || pClean.toUpperCase() === 'HASSAN2026') {
      matchedAccount = {
        fullName: 'Hassan Mansouri',
        role: 'Étudiant Master PINEP'
      };
    }
  }

  // 3. Comptes préconfigurés
  if (!matchedAccount) {
    for (const acc of SECURITY_ACCOUNTS) {
      const accU = acc.username.toLowerCase().replace(/[^a-z0-9]/g, '');
      if (uClean === accU && pClean.toLowerCase() === acc.password.toLowerCase()) {
        matchedAccount = {
          fullName: acc.displayName,
          role: acc.role
        };
        break;
      }
    }
  }

  // 4. Vérification dynamique parmi les 33 étudiants de la promo PINEP
  if (!matchedAccount) {
    const studentsList = (appData && Array.isArray(appData.students) && appData.students.length > 0)
      ? appData.students
      : (typeof defaultMasterData !== 'undefined' ? defaultMasterData.students : []);

    for (const st of studentsList) {
      const stClean = st.fullName.toLowerCase().replace(/[^a-z0-9]/g, '');
      const parts = st.fullName.toLowerCase().split(/\s+/).filter(Boolean);
      const firstName = parts[0] || '';
      const lastName = parts.slice(1).join('') || '';

      const isUserMatch = (uClean === stClean) ||
                          (uClean === (firstName + lastName)) ||
                          (uClean === (lastName + firstName));

      if (isUserMatch) {
        // Mot de passe accepté : "Hassan@ENS" (clé promo globale), "<Prénom>@ENS", ou "HASSAN2026"
        const allowedPasswords = [
          'hassan@ens',
          `${firstName}@ens`,
          'hassan2026'
        ];
        if (allowedPasswords.includes(pClean.toLowerCase())) {
          matchedAccount = {
            fullName: st.fullName,
            role: `Étudiant Master PINEP (${st.city || 'Promo S1'})`
          };
          break;
        }
      }
    }
  }

  // 5. Tolérance de format pour tout étudiant respectant le format PRENOM.NOM avec le mot de passe promo "Hassan@ENS"
  if (!matchedAccount && pClean.toLowerCase() === 'hassan@ens' && usernameInput.length >= 3) {
    const formattedName = usernameInput
      .replace(/[._-]+/g, ' ')
      .split(' ')
      .filter(Boolean)
      .map(w => w.charAt(0).toUpperCase() + w.slice(1).toLowerCase())
      .join(' ');

    matchedAccount = {
      fullName: formattedName || 'Étudiant Master PINEP',
      role: 'Étudiant Master PINEP'
    };
  }

  if (matchedAccount) {
    currentUser = matchedAccount;
    if (errorBox) errorBox.classList.add('hidden');

    if (remember) {
      localStorage.setItem(AUTH_STORAGE_KEY, JSON.stringify(currentUser));
    } else {
      sessionStorage.setItem(AUTH_STORAGE_KEY, JSON.stringify(currentUser));
    }

    applyAuthenticatedState(currentUser);
    showToast(`Connexion réussie. Bienvenue, ${currentUser.fullName} !`, 'check-circle');
  } else {
    if (errorBox) {
      errorBox.classList.remove('hidden');
      if (errorText) {
        errorText.textContent = 'Identifiant ou mot de passe incorrect. Exemple d\'accès : HASSAN.MANSOURI / Hassan@ENS';
      }
      lucide.createIcons();
    }
  }
}

function handleLogout() {
  localStorage.removeItem(AUTH_STORAGE_KEY);
  sessionStorage.removeItem(AUTH_STORAGE_KEY);
  currentUser = null;
  showAuthOverlay();
  const pwd = document.getElementById('login-password');
  if (pwd) pwd.value = '';
  showToast('Déconnexion réussie', 'log-out');
}

function togglePasswordVisibility() {
  const pwdInput = document.getElementById('login-password');
  const icon = document.getElementById('pwd-icon');
  if (!pwdInput || !icon) return;
  if (pwdInput.type === 'password') {
    pwdInput.type = 'text';
    icon.setAttribute('data-lucide', 'eye-off');
  } else {
    pwdInput.type = 'password';
    icon.setAttribute('data-lucide', 'eye');
  }
  lucide.createIcons();
}

function switchTab(viewName) {
  const allTabs = ['modules', 'professors'];

  allTabs.forEach(name => {
    const btn = document.getElementById(`tab-${name}`);
    const view = document.getElementById(`view-${name}`);
    if (btn) {
      btn.className = 'tab-btn shrink-0 flex items-center gap-2 px-4 py-2.5 rounded-xl text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-white transition';
    }
    if (view) {
      view.classList.add('hidden');
    }
  });

  const activeBtn = document.getElementById(`tab-${viewName}`);
  const activeView = document.getElementById(`view-${viewName}`);

  if (activeBtn) {
    activeBtn.className = 'tab-btn shrink-0 flex items-center gap-2 px-4 py-2.5 rounded-xl bg-white dark:bg-slate-900 text-emerald-700 dark:text-emerald-400 shadow-sm transition';
  }
  if (activeView) {
    activeView.classList.remove('hidden');
  }

  renderView(viewName);
  lucide.createIcons();
}

function renderView(viewName) {
  switch (viewName) {
    case 'modules': renderModules(); break;
    case 'professors': renderProfessors(); break;
  }
}

// Master Render
function renderAll() {
  renderUpcomingBanner();
  renderProfessorFilterPills();
  renderModules();
  renderProfessors();
  populateModuleSelects();
  lucide.createIcons();
}

// 1. Résumé Bibliothèque / Accès Direct Hero Box
function renderUpcomingBanner() {
  const container = document.getElementById('next-session-content');
  const totalDocsEl = document.getElementById('stat-total-docs');
  const totalDocs = appData.modules.reduce((acc, m) => acc + (m.resources ? m.resources.length : 0), 0);

  if (totalDocsEl) {
    totalDocsEl.textContent = `${totalDocs} Supports`;
  }
  if (!container) return;

  container.innerHTML = `
    <div class="font-bold text-base text-white">${totalDocs} Documents Classés</div>
    <div class="text-xs text-indigo-200 mt-0.5 flex items-center gap-1.5">
      <i data-lucide="folder-open" class="w-3.5 h-3.5"></i>
      <span>Répartis sur ${appData.modules.length} Matières</span>
    </div>
    <div class="mt-3 pt-2.5 border-t border-white/15 flex items-center justify-between text-xs text-slate-200">
      <span>Format : PDF, PPTX, DOCX, XLSX</span>
      <span class="px-2 py-0.5 rounded bg-indigo-500/30 text-indigo-100 font-semibold">Prêt</span>
    </div>
  `;
}

// 2. Planning & Emploi du Temps
function renderSchedule() {
  const container = document.getElementById('schedule-container');
  if (!container) return;

  let filtered = appData.schedule.filter(s => {
    if (currentFilter !== 'all' && s.mode !== currentFilter) return false;
    if (searchQuery) {
      return s.module.toLowerCase().includes(searchQuery) ||
             s.professor.toLowerCase().includes(searchQuery) ||
             s.day.toLowerCase().includes(searchQuery);
    }
    return true;
  });

  if (filtered.length === 0) {
    container.innerHTML = `
      <div class="text-center py-16 bg-white dark:bg-slate-900 rounded-3xl border border-slate-200 dark:border-slate-800">
        <i data-lucide="calendar-x" class="w-12 h-12 text-slate-400 mx-auto mb-2 opacity-50"></i>
        <p class="font-bold text-slate-700 dark:text-slate-300 text-sm">Aucune séance ne correspond aux critères.</p>
        <p class="text-xs text-slate-400 mt-1">Essayez de sélectionner « Tous les formats ».</p>
      </div>
    `;
    lucide.createIcons();
    return;
  }

  const daysOrder = ['Vendredi', 'Samedi', 'Dimanche'];
  const grouped = {};
  daysOrder.forEach(d => grouped[d] = []);

  filtered.forEach(s => {
    if (!grouped[s.day]) grouped[s.day] = [];
    grouped[s.day].push(s);
  });

  let html = '';
  daysOrder.forEach(dayName => {
    const sessions = grouped[dayName];
    if (!sessions || sessions.length === 0) return;

    html += `
      <div class="card-print bg-white dark:bg-slate-900 rounded-3xl border border-slate-200/80 dark:border-slate-800 shadow-xs overflow-hidden transition-colors">
        <!-- Day Section Header -->
        <div class="bg-slate-50/80 dark:bg-slate-800/60 px-6 py-4 border-b border-slate-200/80 dark:border-slate-800 flex items-center justify-between">
          <div class="flex items-center gap-3">
            <span class="w-9 h-9 rounded-xl bg-gradient-to-br from-emerald-600 to-teal-700 text-white font-extrabold text-sm flex items-center justify-center shadow-xs">
              ${dayName.substring(0, 2).toUpperCase()}
            </span>
            <div>
              <h4 class="font-extrabold text-base text-slate-900 dark:text-white leading-tight">${dayName}</h4>
              <span class="text-xs text-slate-500 dark:text-slate-400">${sessions.length} séance(s) au programme</span>
            </div>
          </div>
          <span class="text-xs px-3 py-1 rounded-full bg-slate-200/80 dark:bg-slate-700 text-slate-700 dark:text-slate-200 font-bold">
            Semestre 1 • Session d'Automne
          </span>
        </div>

        <!-- Sessions List -->
        <div class="divide-y divide-slate-100 dark:divide-slate-800/60">
          ${sessions.map(s => renderScheduleItem(s)).join('')}
        </div>
      </div>
    `;
  });

  container.innerHTML = html;
  lucide.createIcons();
}

function renderScheduleItem(s) {
  const isOnline = s.mode === 'online';

  return `
    <div class="p-5 sm:p-6 hover:bg-slate-50/70 dark:hover:bg-slate-800/40 transition flex flex-col md:flex-row md:items-center justify-between gap-4">
      <div class="flex items-start gap-4">
        <!-- Time slot badge -->
        <div class="text-center min-w-[110px] py-2.5 px-3 rounded-2xl bg-slate-100 dark:bg-slate-800 border border-slate-200/80 dark:border-slate-700/80 shrink-0">
          <span class="block text-xs font-mono font-extrabold text-slate-900 dark:text-white">${s.time}</span>
          <span class="text-[10px] text-slate-500 uppercase tracking-widest font-bold">${s.code || 'M1'}</span>
        </div>

        <!-- Module & Teacher Info -->
        <div class="space-y-1">
          <h5 class="text-base font-extrabold text-slate-900 dark:text-white leading-snug">
            ${s.module}
          </h5>
          <div class="flex flex-wrap items-center gap-x-4 gap-y-1.5 text-xs text-slate-600 dark:text-slate-400 pt-0.5">
            <span class="flex items-center gap-1.5 font-bold text-emerald-700 dark:text-emerald-400">
              <i data-lucide="graduation-cap" class="w-3.5 h-3.5"></i>
              ${s.professor}
            </span>
            <span class="flex items-center gap-1.5 text-slate-500 font-medium">
              <i data-lucide="map-pin" class="w-3.5 h-3.5 text-slate-400"></i>
              ${s.location || 'Salle C6'}
            </span>
          </div>

          ${s.notes ? `
            <div class="mt-2 text-xs flex items-start gap-1.5 bg-amber-50 dark:bg-amber-950/30 text-amber-800 dark:text-amber-300 p-2.5 rounded-xl border border-amber-200/50 dark:border-amber-900/30">
              <i data-lucide="info" class="w-3.5 h-3.5 shrink-0 mt-0.5"></i>
              <span>${s.notes}</span>
            </div>
          ` : ''}
        </div>
      </div>

      <!-- Action & Switch Buttons -->
      <div class="flex items-center gap-2.5 self-end md:self-center shrink-0">
        <!-- Interactive Mode Toggle Pill -->
        <button 
          onclick="toggleSessionMode('${s.id}')" 
          title="Cliquez pour basculer entre Présentiel (C6) et En Ligne"
          class="flex items-center gap-2 px-3.5 py-2 rounded-xl text-xs font-bold transition shadow-xs border ${
            isOnline 
              ? 'bg-blue-50 text-blue-700 border-blue-200 dark:bg-blue-950/70 dark:text-blue-300 dark:border-blue-800 hover:bg-blue-100' 
              : 'bg-emerald-50 text-emerald-800 border-emerald-200 dark:bg-emerald-950/70 dark:text-emerald-300 dark:border-emerald-800 hover:bg-emerald-100'
          }">
          <span class="w-2 h-2 rounded-full ${isOnline ? 'bg-blue-500' : 'bg-emerald-500'}"></span>
          <span>${isOnline ? 'Distanciel' : 'Présentiel (C6)'}</span>
          <i data-lucide="refresh-cw" class="w-3 h-3 opacity-60 ml-0.5"></i>
        </button>

        ${isOnline && s.meetingLink ? `
          <a href="${s.meetingLink}" target="_blank" class="p-2.5 rounded-xl bg-blue-600 hover:bg-blue-700 text-white shadow-xs transition" title="Rejoindre visio">
            <i data-lucide="video" class="w-4 h-4"></i>
          </a>
        ` : ''}

        <button onclick="openEditSessionModal('${s.id}')" title="Modifier la séance" class="p-2.5 rounded-xl border border-slate-200 dark:border-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 transition">
          <i data-lucide="pencil" class="w-4 h-4"></i>
        </button>
      </div>
    </div>
  `;
}

// Filtre par Matière (Professeur entre parenthèses)
function getShortSubjectLabel(title) {
  if (title.includes('Sciences 1')) return 'Sciences 1';
  if (title.includes('Littérature')) return "Littérature d'enfance";
  if (title.includes('Python')) return 'Python & Algo';
  if (title.includes('psychologie')) return "Psychologie de l'enfant";
  if (title.includes('Développement cognitif')) return 'Dév. cognitif & langues';
  return title;
}

function getShortProfName(prof) {
  return prof.replace(/^(Pr\.|Dr\.)\s*/i, '').trim().split(' ').slice(0, 2).join(' ');
}

function renderProfessorFilterPills() {
  const container = document.getElementById('professor-filter-pills');
  if (!container) return;

  const allActive = selectedProfFilter === 'all';
  let html = `
    <button onclick="filterByProfessor('all')" class="px-3.5 py-2 rounded-xl text-xs font-bold transition ${allActive ? 'bg-slate-900 dark:bg-indigo-600 text-white shadow-sm' : 'bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 text-slate-600 dark:text-slate-300 hover:border-indigo-400'}">
      Toutes les matières (${appData.modules.length})
    </button>
  `;

  html += appData.modules.map(m => {
    const isActive = selectedProfFilter === m.id;
    const count = m.resources ? m.resources.length : 0;
    const shortTitle = getShortSubjectLabel(m.title);
    const shortProf = getShortProfName(m.professor);
    return `
      <button onclick="filterByProfessor('${m.id}')" class="px-3.5 py-2 rounded-xl text-xs font-semibold transition flex items-center gap-1.5 ${isActive ? 'bg-slate-900 dark:bg-indigo-600 text-white shadow-sm' : 'bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 text-slate-700 dark:text-slate-300 hover:border-indigo-400'}">
        <span>${shortTitle} <span class="opacity-75 font-normal">(${shortProf})</span></span>
        <span class="text-[10px] px-1.5 py-0.5 rounded-md ${isActive ? 'bg-white/20 text-white' : 'bg-slate-100 dark:bg-slate-800 text-slate-500'}">${count}</span>
      </button>
    `;
  }).join('');

  container.innerHTML = html;
}

window.filterByProfessor = function(moduleId) {
  selectedProfFilter = moduleId;
  renderProfessorFilterPills();
  renderModules();
};

const MODULE_THEMES = {
  emerald: { bar: 'from-emerald-500 to-teal-600', avatar: 'from-emerald-600 to-teal-700', badge: 'bg-emerald-100 dark:bg-emerald-950 text-emerald-800 dark:text-emerald-300 border-emerald-200 dark:border-emerald-900', text: 'text-emerald-700 dark:text-emerald-400' },
  blue:    { bar: 'from-blue-500 to-indigo-600',  avatar: 'from-blue-600 to-indigo-700',  badge: 'bg-blue-100 dark:bg-blue-950 text-blue-800 dark:text-blue-300 border-blue-200 dark:border-blue-900',       text: 'text-blue-700 dark:text-blue-400' },
  amber:   { bar: 'from-amber-500 to-orange-600', avatar: 'from-amber-500 to-orange-600', badge: 'bg-amber-100 dark:bg-amber-950 text-amber-800 dark:text-amber-300 border-amber-200 dark:border-amber-900',   text: 'text-amber-700 dark:text-amber-400' },
  indigo:  { bar: 'from-indigo-500 to-violet-600',avatar: 'from-indigo-600 to-violet-700',badge: 'bg-indigo-100 dark:bg-indigo-950 text-indigo-800 dark:text-indigo-300 border-indigo-200 dark:border-indigo-900',text: 'text-indigo-700 dark:text-indigo-400' },
  rose:    { bar: 'from-rose-500 to-pink-600',    avatar: 'from-rose-600 to-pink-700',    badge: 'bg-rose-100 dark:bg-rose-950 text-rose-800 dark:text-rose-300 border-rose-200 dark:border-rose-900',       text: 'text-rose-700 dark:text-rose-400' },
  teal:    { bar: 'from-teal-500 to-cyan-600',    avatar: 'from-teal-600 to-cyan-700',    badge: 'bg-teal-100 dark:bg-teal-950 text-teal-800 dark:text-teal-300 border-teal-200 dark:border-teal-900',       text: 'text-teal-700 dark:text-teal-400' },
  purple:  { bar: 'from-purple-500 to-fuchsia-600',avatar: 'from-purple-600 to-fuchsia-700',badge: 'bg-purple-100 dark:bg-purple-950 text-purple-800 dark:text-purple-300 border-purple-200 dark:border-purple-900',text: 'text-purple-700 dark:text-purple-400' }
};

function getProfInitials(name) {
  const cleaned = name.replace(/^(Pr\.|Dr\.)\s*/i, '').trim();
  return cleaned.split(/\s+/).map(n => n[0]).slice(0, 2).join('').toUpperCase();
}

// 3. Professeurs & Matières (Design Pro)
function renderModules() {
  const container = document.getElementById('modules-container');
  if (!container) return;

  let modules = appData.modules;

  if (selectedProfFilter !== 'all') {
    modules = modules.filter(m => m.id === selectedProfFilter);
  }

  if (searchQuery) {
    modules = modules.filter(m => 
      m.title.toLowerCase().includes(searchQuery) ||
      m.professor.toLowerCase().includes(searchQuery) ||
      m.code.toLowerCase().includes(searchQuery) ||
      (m.resources || []).some(r => r.title.toLowerCase().includes(searchQuery))
    );
  }

  if (modules.length === 0) {
    container.innerHTML = `
      <div class="col-span-full bg-white dark:bg-slate-900 rounded-3xl p-12 text-center border border-slate-200 dark:border-slate-800">
        <i data-lucide="search-x" class="w-10 h-10 text-slate-300 mx-auto mb-3"></i>
        <p class="text-sm font-bold text-slate-600 dark:text-slate-300">Aucun cours ou professeur trouvé pour cette recherche.</p>
      </div>
    `;
    lucide.createIcons();
    return;
  }

  const isSingleFocus = modules.length === 1;

  container.innerHTML = modules.map(m => {
    const resCount = m.resources ? m.resources.length : 0;

    return `
      <div class="${isSingleFocus ? 'lg:col-span-2 max-w-4xl mx-auto w-full' : ''} card-hover bg-white dark:bg-slate-900 rounded-3xl border border-slate-200/90 dark:border-slate-800 shadow-xs hover:shadow-lg transition-all duration-200 flex flex-col justify-between overflow-hidden">
        <!-- Subtle Pro Top Accent -->
        <div class="h-1 w-full bg-gradient-to-r from-slate-800 via-indigo-600 to-blue-600"></div>

        <div class="p-6 flex-1 flex flex-col">
          <!-- Subject + Prof in Parentheses Header -->
          <div class="flex items-start justify-between gap-4 mb-3 pb-4 border-b border-slate-100 dark:border-slate-800">
            <div class="min-w-0">
              <div class="flex items-center gap-2 mb-2">
                <span class="text-[11px] font-mono font-bold px-2.5 py-0.5 rounded-md bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300 border border-slate-200/80 dark:border-slate-700">
                  ${m.code}
                </span>
                <span class="text-[11px] font-semibold text-indigo-600 dark:text-indigo-400">
                  ${resCount} support${resCount > 1 ? 's' : ''}
                </span>
              </div>
              <h4 class="text-base sm:text-lg font-extrabold text-slate-900 dark:text-white leading-snug">
                ${m.title}
                <span class="text-sm font-semibold text-indigo-600 dark:text-indigo-400 block sm:inline sm:ml-1">(${m.professor})</span>
              </h4>
              <p class="text-xs text-slate-500 dark:text-slate-400 leading-relaxed mt-1.5">
                ${m.description}
              </p>
            </div>
          </div>

          <!-- Courses List -->
          <div class="flex-1">
            <div class="flex items-center justify-between mb-3">
              <span class="text-[11px] font-bold uppercase tracking-wider text-slate-400">
                Documents de cours (${resCount})
              </span>
              <button onclick="openAddResourceForModule('${m.id}')" class="text-xs text-indigo-600 dark:text-indigo-400 hover:underline font-bold flex items-center gap-1">
                <i data-lucide="plus" class="w-3.5 h-3.5"></i> Ajouter
              </button>
            </div>

            <div class="space-y-2 ${isSingleFocus ? '' : 'max-h-72 overflow-y-auto pr-1'}">
              ${(m.resources || []).map(r => {
                const hasLink = r.url && r.url !== '#';
                const ext = hasLink ? r.url.split('?')[0].split('.').pop().toUpperCase() : '';
                return `
                  <div ${hasLink ? `onclick="openDocumentPreview('${m.id}', '${r.id}')"` : ''} title="${r.title}" class="flex items-center justify-between gap-2 p-2.5 rounded-2xl bg-slate-50/90 dark:bg-slate-800/60 hover:bg-indigo-50/70 dark:hover:bg-slate-800 transition text-xs group border border-slate-200/60 dark:border-slate-700/50 ${hasLink ? 'cursor-pointer' : 'opacity-60'}">
                    <div class="flex items-center gap-2.5 min-w-0">
                      <div class="w-8 h-8 rounded-xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-700 flex items-center justify-center shrink-0">
                        <i data-lucide="${getResourceIcon(r.type)}" class="w-4 h-4 text-indigo-600 dark:text-indigo-400"></i>
                      </div>
                      <div class="min-w-0">
                        <div class="font-semibold text-slate-800 dark:text-slate-100 truncate group-hover:text-indigo-700 dark:group-hover:text-indigo-300">
                          ${r.title}
                        </div>
                        <div class="text-[10px] text-slate-400 font-mono flex items-center gap-2 mt-0.5">
                          ${ext ? `<span class="font-bold text-slate-500 dark:text-slate-300">${ext}</span> •` : ''}
                          <span>${r.size || 'Document'}</span>
                        </div>
                      </div>
                    </div>

                    ${hasLink ? `
                      <div class="flex items-center gap-1.5 shrink-0">
                        <button type="button" onclick="event.stopPropagation(); openDocumentPreview('${m.id}', '${r.id}')" title="Lire / Aperçu" class="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-xl bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-200 hover:border-indigo-400 hover:text-indigo-600 font-semibold text-[11px] transition">
                          <i data-lucide="eye" class="w-3.5 h-3.5"></i>
                          <span class="hidden sm:inline">Lire</span>
                        </button>
                        <a href="${r.url}" download onclick="event.stopPropagation();" title="Télécharger" class="p-1.5 rounded-xl bg-slate-900 hover:bg-indigo-700 dark:bg-indigo-600 dark:hover:bg-indigo-500 text-white shadow-xs transition">
                          <i data-lucide="download" class="w-3.5 h-3.5"></i>
                        </a>
                      </div>
                    ` : `
                      <span class="shrink-0 text-[10px] font-semibold px-2 py-1 rounded-lg bg-slate-200/70 dark:bg-slate-700/70 text-slate-500 dark:text-slate-400">
                        En attente de fichier
                      </span>
                    `}
                  </div>
                `;
              }).join('')}
            </div>
          </div>
        </div>
      </div>
    `;
  }).join('');

  lucide.createIcons();
}

function getResourceIcon(type) {
  switch (type) {
    case 'pdf': return 'file-text';
    case 'video': return 'video';
    case 'code': return 'code-2';
    case 'assignment': return 'clipboard-list';
    case 'archive': return 'archive';
    default: return 'file';
  }
}

// 4. Évaluations & Examens
function renderExams() {
  const container = document.getElementById('exams-container');
  if (!container) return;

  let exams = appData.exams || [];
  if (searchQuery) {
    exams = exams.filter(e => 
      e.module.toLowerCase().includes(searchQuery) ||
      e.professor.toLowerCase().includes(searchQuery) ||
      e.type.toLowerCase().includes(searchQuery)
    );
  }

  container.innerHTML = exams.map(ex => `
    <div class="card-hover bg-white dark:bg-slate-900 rounded-3xl border border-slate-200/80 dark:border-slate-800 shadow-xs p-6 flex flex-col justify-between transition">
      <div>
        <div class="flex items-center justify-between gap-2 mb-2.5">
          <span class="text-xs font-mono font-extrabold px-2.5 py-1 rounded-lg bg-rose-100 dark:bg-rose-950 text-rose-800 dark:text-rose-300 border border-rose-200 dark:border-rose-900">
            ${ex.code}
          </span>
          <span class="px-2.5 py-0.5 text-[11px] font-bold rounded-full bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400">
            ${ex.status}
          </span>
        </div>

        <h4 class="text-base font-extrabold text-slate-900 dark:text-white leading-snug mb-1">
          ${ex.module}
        </h4>

        <div class="text-xs font-bold text-emerald-700 dark:text-emerald-400 mb-3.5 flex items-center gap-1.5">
          <i data-lucide="graduation-cap" class="w-3.5 h-3.5"></i>
          <span>${ex.professor}</span>
        </div>

        <div class="space-y-2.5 text-xs text-slate-600 dark:text-slate-300 bg-slate-50 dark:bg-slate-800/60 p-3.5 rounded-2xl border border-slate-100 dark:border-slate-800">
          <div class="flex items-center gap-2">
            <i data-lucide="calendar" class="w-4 h-4 text-rose-500 shrink-0"></i>
            <span class="font-extrabold text-slate-900 dark:text-white">${ex.date}</span>
          </div>
          <div class="flex items-center gap-2">
            <i data-lucide="clock" class="w-3.5 h-3.5 text-slate-400 shrink-0"></i>
            <span>Horaire : <b class="font-mono">${ex.time}</b></span>
          </div>
          <div class="flex items-center gap-2">
            <i data-lucide="bookmark" class="w-3.5 h-3.5 text-amber-500 shrink-0"></i>
            <span>Format : <b>${ex.type}</b></span>
          </div>
          <div class="flex items-center gap-2">
            <i data-lucide="pie-chart" class="w-3.5 h-3.5 text-blue-500 shrink-0"></i>
            <span>Barème : <b class="text-blue-600 dark:text-blue-400">${ex.weight}</b></span>
          </div>
        </div>

        <p class="text-xs text-slate-500 dark:text-slate-400 mt-3 leading-relaxed">
          ${ex.description}
        </p>
      </div>

      <div class="mt-4 pt-3.5 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-400 font-medium">
        <span>📍 ${ex.room}</span>
        <span class="font-bold text-rose-600 dark:text-rose-400">Session d'Automne</span>
      </div>
    </div>
  `).join('');

  lucide.createIcons();
}

// 5. Séminaires & Exposés
function renderExposes() {
  const container = document.getElementById('exposes-container');
  if (!container) return;

  let exposes = appData.exposes || [];
  if (searchQuery) {
    exposes = exposes.filter(exp => 
      exp.title.toLowerCase().includes(searchQuery) ||
      exp.module.toLowerCase().includes(searchQuery) ||
      (exp.students || []).some(s => s.toLowerCase().includes(searchQuery))
    );
  }

  container.innerHTML = exposes.map(exp => `
    <div class="card-hover bg-white dark:bg-slate-900 rounded-3xl border border-slate-200/80 dark:border-slate-800 shadow-xs p-6 hover:shadow-md transition flex flex-col justify-between">
      <div>
        <div class="flex items-center justify-between gap-2 mb-2.5">
          <span class="text-xs font-bold px-3 py-1 rounded-full bg-indigo-50 text-indigo-700 dark:bg-indigo-950 dark:text-indigo-300 border border-indigo-200 dark:border-indigo-800">
            ${exp.presentationDate}
          </span>
          <span class="text-xs text-slate-400 font-semibold">
            ⏱ ${exp.duration}
          </span>
        </div>

        <h4 class="text-base font-extrabold text-slate-900 dark:text-white leading-snug mb-2">
          🎤 ${exp.title}
        </h4>

        <div class="text-xs text-slate-600 dark:text-slate-400 space-y-1 mb-4">
          <div class="flex items-center gap-1.5 font-bold text-slate-800 dark:text-slate-200">
            <i data-lucide="book-open" class="w-3.5 h-3.5 text-indigo-600"></i>
            <span>${exp.module}</span>
          </div>
          <div class="flex items-center gap-1.5 text-slate-500">
            <i data-lucide="graduation-cap" class="w-3.5 h-3.5"></i>
            <span>Encadrant : ${exp.professor}</span>
          </div>
        </div>

        <div class="bg-slate-50 dark:bg-slate-800/60 p-3.5 rounded-2xl border border-slate-100 dark:border-slate-800">
          <span class="text-[10px] font-extrabold uppercase tracking-wider text-slate-400 block mb-2">
            Membres du Binôme / Étudiants :
          </span>
          <div class="flex flex-wrap gap-2">
            ${(exp.students || []).map(st => `
              <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-xl bg-white dark:bg-slate-700 text-xs font-bold text-slate-800 dark:text-slate-100 shadow-2xs border border-slate-200 dark:border-slate-600">
                <i data-lucide="user" class="w-3 h-3 text-indigo-600 dark:text-indigo-400"></i>
                ${st}
              </span>
            `).join('')}
          </div>
        </div>
      </div>

      <div class="mt-4 pt-3.5 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between text-xs text-slate-500 font-medium">
        <span>Support : <b>${exp.materials || 'Slides PPT'}</b></span>
        <span class="font-extrabold text-indigo-600 dark:text-indigo-400">Salle C6</span>
      </div>
    </div>
  `).join('');

  lucide.createIcons();
}

// 6. Promotion & Étudiants (33 Inscrits)
function renderStudentCityFilters() {
  const container = document.getElementById('student-city-filters');
  if (!container) return;

  const students = appData.students || [];
  const citiesMap = {};

  students.forEach(s => {
    const c = s.city || 'Meknès';
    citiesMap[c] = (citiesMap[c] || 0) + 1;
  });

  const cities = Object.keys(citiesMap).sort();

  let html = `
    <button 
      onclick="filterStudentsByCity('all')" 
      class="shrink-0 px-3 py-1 rounded-xl font-bold transition ${selectedCityFilter === 'all' ? 'bg-emerald-600 text-white shadow-xs' : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-200'}">
      Toutes les Villes (${students.length})
    </button>
  `;

  cities.forEach(city => {
    const count = citiesMap[city];
    const isSelected = selectedCityFilter === city;
    html += `
      <button 
        onclick="filterStudentsByCity('${city}')" 
        class="shrink-0 px-3 py-1 rounded-xl font-semibold transition ${isSelected ? 'bg-emerald-600 text-white shadow-xs font-bold' : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-200'}">
        ${city} (${count})
      </button>
    `;
  });

  container.innerHTML = html;
}

window.filterStudentsByCity = function(city) {
  selectedCityFilter = city;
  renderStudentCityFilters();
  renderStudents();
};

function renderStudents() {
  const tbody = document.getElementById('students-table-body');
  if (!tbody) return;

  let students = appData.students || [];

  if (selectedCityFilter !== 'all') {
    students = students.filter(s => s.city === selectedCityFilter);
  }

  if (searchQuery) {
    students = students.filter(st => 
      st.fullName.toLowerCase().includes(searchQuery) ||
      (st.city || '').toLowerCase().includes(searchQuery) ||
      (st.specialty || '').toLowerCase().includes(searchQuery)
    );
  }

  tbody.innerHTML = students.map((st, idx) => `
    <tr class="hover:bg-slate-50/80 dark:hover:bg-slate-800/50 transition">
      <td class="px-5 py-4 text-center font-mono text-xs text-slate-400 font-extrabold">${idx + 1}</td>
      <td class="px-6 py-4">
        <div class="flex items-center gap-3">
          <div class="w-8 h-8 rounded-xl bg-gradient-to-tr from-emerald-600 to-teal-700 text-white font-extrabold text-xs flex items-center justify-center shadow-xs">
            ${st.fullName.split(' ').map(n => n[0]).slice(0, 2).join('')}
          </div>
          <div>
            <div class="font-extrabold text-slate-900 dark:text-white text-sm">${st.fullName}</div>
            <div class="text-[11px] text-slate-400">Master PINEP (2026-2027)</div>
          </div>
        </div>
      </td>
      <td class="px-6 py-4">
        <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-xl text-xs font-bold bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-300">
          <i data-lucide="map-pin" class="w-3.5 h-3.5 text-emerald-600"></i>
          ${st.city || 'Meknès'}
        </span>
      </td>
      <td class="px-6 py-4">
        <span class="text-xs text-slate-700 dark:text-slate-300 font-medium">
          ${st.specialty || 'Primaire'}
        </span>
      </td>
    </tr>
  `).join('');

  lucide.createIcons();
}

// 7. Professeurs & Matières
function renderProfessors() {
  const container = document.getElementById('professors-container');
  if (!container) return;

  const profs = appData.modules.map(m => ({
    id: m.id,
    name: m.professor,
    module: m.title,
    code: m.code,
    docsCount: m.resources ? m.resources.length : 0
  }));

  container.innerHTML = profs.map(p => `
    <div class="card-hover bg-white dark:bg-slate-900 rounded-3xl border border-slate-200/80 dark:border-slate-800 shadow-xs p-6 hover:shadow-md transition flex flex-col justify-between">
      <div>
        <div class="flex items-start gap-3.5">
          <div class="w-12 h-12 rounded-2xl bg-gradient-to-br from-emerald-600 to-teal-700 flex items-center justify-center text-white font-extrabold text-base shadow-sm shrink-0">
            ${p.name.split(' ').map(n => n[0]).slice(0, 2).join('')}
          </div>
          <div>
            <h4 class="font-extrabold text-slate-900 dark:text-white text-base leading-snug">${p.name}</h4>
            <span class="text-xs text-emerald-600 dark:text-emerald-400 font-bold">Professeur • ENS Meknès</span>
          </div>
        </div>

        <div class="mt-4 space-y-2 text-xs text-slate-600 dark:text-slate-400 bg-slate-50 dark:bg-slate-800/60 p-3.5 rounded-2xl border border-slate-100 dark:border-slate-800">
          <div class="flex items-center gap-2">
            <i data-lucide="book" class="w-4 h-4 text-emerald-600 shrink-0"></i>
            <span class="font-bold text-slate-800 dark:text-slate-200">${p.module} (${p.code})</span>
          </div>
          <div class="flex items-center gap-2">
            <i data-lucide="files" class="w-4 h-4 text-slate-400 shrink-0"></i>
            <span>${p.docsCount} support(s) de cours disponibles</span>
          </div>
        </div>
      </div>

      <div class="mt-4 pt-3.5 border-t border-slate-100 dark:border-slate-800 flex items-center justify-end text-xs">
        <button onclick="openProfessorCourses('${p.id}')" class="px-3.5 py-2 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white font-bold flex items-center gap-1.5 transition">
          <i data-lucide="folder-open" class="w-3.5 h-3.5"></i>
          <span>Voir les cours</span>
        </button>
      </div>
    </div>
  `).join('');

  lucide.createIcons();
}

window.openProfessorCourses = function(moduleId) {
  selectedProfFilter = moduleId;
  activeTab = 'modules';
  switchTab('modules');
  renderProfessorFilterPills();
};

// Interactive Toggle Mode
window.toggleSessionMode = function(sessionId) {
  const session = appData.schedule.find(s => s.id === sessionId);
  if (!session) return;

  if (session.mode === 'in-person') {
    session.mode = 'online';
    session.location = 'En Ligne (Meet / Teams)';
    if (!session.meetingLink) {
      session.meetingLink = 'https://meet.google.com/';
    }
    showToast(`Séance "${session.module}" basculée en Distanciel`, 'video');
  } else {
    session.mode = 'in-person';
    session.location = 'Salle C6';
    showToast(`Séance "${session.module}" basculée en Présentiel (Salle C6)`, 'map-pin');
  }

  saveData();
  renderAll();
};

// Modals Management
function setupModals() {
  // Session Modal
  const modalEdit = document.getElementById('modal-edit');
  document.getElementById('btn-add-modal')?.addEventListener('click', () => openEditSessionModal(null));
  document.getElementById('btn-close-modal')?.addEventListener('click', () => modalEdit?.classList.add('hidden'));
  document.getElementById('btn-cancel-modal')?.addEventListener('click', () => modalEdit?.classList.add('hidden'));
  document.getElementById('form-session')?.addEventListener('submit', (e) => {
    e.preventDefault();
    saveSessionForm();
  });

  // Resource Modal
  const modalRes = document.getElementById('modal-resource');
  document.getElementById('btn-add-resource-quick')?.addEventListener('click', () => openAddResourceForModule(null));
  document.getElementById('btn-close-resource-modal')?.addEventListener('click', () => modalRes?.classList.add('hidden'));
  document.getElementById('btn-cancel-resource')?.addEventListener('click', () => modalRes?.classList.add('hidden'));
  document.getElementById('form-resource')?.addEventListener('submit', (e) => {
    e.preventDefault();
    saveResourceForm();
  });

  // Exposé Modal
  const modalExp = document.getElementById('modal-expose');
  document.getElementById('btn-add-expose')?.addEventListener('click', () => modalExp?.classList.remove('hidden'));
  document.getElementById('btn-close-expose-modal')?.addEventListener('click', () => modalExp?.classList.add('hidden'));
  document.getElementById('btn-cancel-expose')?.addEventListener('click', () => modalExp?.classList.add('hidden'));
  document.getElementById('form-expose')?.addEventListener('submit', (e) => {
    e.preventDefault();
    saveExposeForm();
  });

  // Student Modal
  const modalStd = document.getElementById('modal-student');
  document.getElementById('btn-add-student')?.addEventListener('click', () => modalStd?.classList.remove('hidden'));
  document.getElementById('btn-close-student-modal')?.addEventListener('click', () => modalStd?.classList.add('hidden'));
  document.getElementById('btn-cancel-student')?.addEventListener('click', () => modalStd?.classList.add('hidden'));
  document.getElementById('form-student')?.addEventListener('submit', (e) => {
    e.preventDefault();
    saveStudentForm();
  });

  // Exam Modal
  const modalExam = document.getElementById('modal-exam');
  document.getElementById('btn-add-exam')?.addEventListener('click', () => modalExam?.classList.remove('hidden'));
  document.getElementById('btn-close-exam-modal')?.addEventListener('click', () => modalExam?.classList.add('hidden'));
  document.getElementById('btn-cancel-exam')?.addEventListener('click', () => modalExam?.classList.add('hidden'));
  document.getElementById('form-exam')?.addEventListener('submit', (e) => {
    e.preventDefault();
    saveExamForm();
  });

  // Sync Modal
  const modalSync = document.getElementById('modal-sync');
  document.getElementById('btn-sync-modal')?.addEventListener('click', () => modalSync?.classList.remove('hidden'));
  document.getElementById('btn-close-sync')?.addEventListener('click', () => modalSync?.classList.add('hidden'));
  document.getElementById('btn-export-json')?.addEventListener('click', exportDataAsJSON);

  // Preview Modal
  const modalPreview = document.getElementById('modal-preview');
  document.getElementById('btn-close-preview')?.addEventListener('click', closeDocumentPreview);
  modalPreview?.addEventListener('click', (e) => {
    if (e.target === modalPreview) closeDocumentPreview();
  });
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && modalPreview && !modalPreview.classList.contains('hidden')) {
      closeDocumentPreview();
    }
  });
  document.getElementById('btn-trigger-import')?.addEventListener('click', () => document.getElementById('input-import-json')?.click());
  document.getElementById('input-import-json')?.addEventListener('change', handleImportJSON);

  document.getElementById('btn-reset-data')?.addEventListener('click', () => {
    if (confirm('Voulez-vous réinitialiser le portail avec les données officielles ENS Meknès ?')) {
      appData = JSON.parse(JSON.stringify(defaultMasterData));
      saveData();
      renderAll();
      showToast('Données réinitialisées avec succès', 'refresh-cw');
    }
  });
}

function populateModuleSelects() {
  const sel1 = document.getElementById('edit-session-module');
  const sel2 = document.getElementById('res-module-select');
  const sel3 = document.getElementById('exp-module');
  const sel4 = document.getElementById('exam-module');

  const options = appData.modules.map(m => `
    <option value="${m.id}">${m.code} - ${m.title} (${m.professor})</option>
  `).join('');

  if (sel1) sel1.innerHTML = options;
  if (sel2) sel2.innerHTML = options;
  if (sel3) sel3.innerHTML = options;
  if (sel4) sel4.innerHTML = options;
}

window.openEditSessionModal = function(sessionId) {
  const modal = document.getElementById('modal-edit');
  const idInput = document.getElementById('edit-session-id');
  const modSelect = document.getElementById('edit-session-module');
  const daySelect = document.getElementById('edit-session-day');
  const timeInput = document.getElementById('edit-session-time');
  const locInput = document.getElementById('edit-session-location');
  const linkInput = document.getElementById('edit-session-link');
  const notesInput = document.getElementById('edit-session-notes');

  if (sessionId) {
    const s = appData.schedule.find(item => item.id === sessionId);
    if (!s) return;
    idInput.value = s.id;
    daySelect.value = s.day;
    timeInput.value = s.time;
    locInput.value = s.location || 'Salle C6';
    linkInput.value = s.meetingLink || '';
    notesInput.value = s.notes || '';

    const matchMod = appData.modules.find(m => m.title === s.module);
    if (matchMod) modSelect.value = matchMod.id;

    document.querySelectorAll('input[name="edit-mode"]').forEach(r => {
      r.checked = (r.value === s.mode);
    });
  } else {
    idInput.value = '';
    timeInput.value = '09H00 - 12H30';
    locInput.value = 'Salle C6';
    linkInput.value = '';
    notesInput.value = '';
  }

  modal?.classList.remove('hidden');
};

function saveSessionForm() {
  const id = document.getElementById('edit-session-id').value;
  const moduleId = document.getElementById('edit-session-module').value;
  const day = document.getElementById('edit-session-day').value;
  const time = document.getElementById('edit-session-time').value;
  const location = document.getElementById('edit-session-location').value;
  const meetingLink = document.getElementById('edit-session-link').value;
  const notes = document.getElementById('edit-session-notes').value;
  const mode = document.querySelector('input[name="edit-mode"]:checked')?.value || 'in-person';

  const selectedMod = appData.modules.find(m => m.id === moduleId);
  if (!selectedMod) return;

  const dayIndices = { 'Vendredi': 5, 'Samedi': 6, 'Dimanche': 7 };

  if (id) {
    const session = appData.schedule.find(s => s.id === id);
    if (session) {
      session.module = selectedMod.title;
      session.code = selectedMod.code;
      session.professor = selectedMod.professor;
      session.day = day;
      session.dayIndex = dayIndices[day] || 1;
      session.time = time;
      session.mode = mode;
      session.location = location;
      session.meetingLink = meetingLink;
      session.notes = notes;
    }
  } else {
    appData.schedule.push({
      id: 'sch-' + Date.now(),
      day,
      dayIndex: dayIndices[day] || 1,
      time,
      module: selectedMod.title,
      code: selectedMod.code,
      professor: selectedMod.professor,
      mode,
      location,
      meetingLink,
      notes,
      semester: 'S1'
    });
  }

  saveData();
  renderAll();
  document.getElementById('modal-edit')?.classList.add('hidden');
  showToast('Séance enregistrée avec succès');
}

window.openAddResourceForModule = function(moduleId) {
  const modal = document.getElementById('modal-resource');
  const sel = document.getElementById('res-module-select');
  if (moduleId && sel) sel.value = moduleId;
  document.getElementById('res-title').value = '';
  document.getElementById('res-url').value = '';
  document.getElementById('res-size').value = '';
  modal?.classList.remove('hidden');
};

function saveResourceForm() {
  const moduleId = document.getElementById('res-module-select').value;
  const title = document.getElementById('res-title').value;
  const type = document.getElementById('res-type').value;
  const size = document.getElementById('res-size').value;
  const url = document.getElementById('res-url').value;

  const mod = appData.modules.find(m => m.id === moduleId);
  if (!mod) return;

  if (!mod.resources) mod.resources = [];
  mod.resources.push({
    id: 'res-' + Date.now(),
    title,
    type,
    size: size || (type === 'pdf' ? 'PDF' : 'Lien'),
    url,
    date: new Date().toISOString().split('T')[0]
  });

  saveData();
  renderAll();
  document.getElementById('modal-resource')?.classList.add('hidden');
  showToast('Support pédagogique ajouté');
}

function saveExposeForm() {
  const title = document.getElementById('exp-title').value;
  const moduleId = document.getElementById('exp-module').value;
  const studentsStr = document.getElementById('exp-students').value;
  const date = document.getElementById('exp-date').value;
  const duration = document.getElementById('exp-duration').value;

  const mod = appData.modules.find(m => m.id === moduleId);
  if (!mod) return;

  const students = studentsStr.split(',').map(s => s.trim()).filter(Boolean);

  if (!appData.exposes) appData.exposes = [];
  appData.exposes.push({
    id: 'exp-' + Date.now(),
    title,
    module: mod.title,
    professor: mod.professor,
    students,
    presentationDate: date || 'Date à définir',
    duration: duration || '20 min',
    status: 'À venir',
    materials: 'Slides PPT'
  });

  saveData();
  renderAll();
  document.getElementById('modal-expose')?.classList.add('hidden');
  showToast('Séminaire programmé');
}

function saveStudentForm() {
  const name = document.getElementById('std-name').value;
  const city = document.getElementById('std-city').value;
  const spec = document.getElementById('std-spec')?.value || 'Primaire';

  if (!appData.students) appData.students = [];
  appData.students.push({
    id: 'std-' + Date.now(),
    fullName: name,
    city: city || 'Meknès',
    specialty: spec
  });

  saveData();
  renderAll();
  document.getElementById('modal-student')?.classList.add('hidden');
  showToast('Étudiant ajouté à la promotion');
}

function saveExamForm() {
  const moduleId = document.getElementById('exam-module').value;
  const date = document.getElementById('exam-date').value;
  const time = document.getElementById('exam-time').value;
  const type = document.getElementById('exam-type').value;
  const weight = document.getElementById('exam-weight').value;
  const desc = document.getElementById('exam-desc').value;

  const mod = appData.modules.find(m => m.id === moduleId);
  if (!mod) return;

  if (!appData.exams) appData.exams = [];
  appData.exams.push({
    id: 'ex-' + Date.now(),
    module: mod.title,
    code: mod.code,
    professor: mod.professor,
    date: date || 'Date à fixer',
    time: time || '09H00 - 12H00',
    type: type || 'Épreuve Écrite',
    room: 'Salle C6',
    weight: weight || '100%',
    status: 'À venir',
    description: desc || 'Session d’automne'
  });

  saveData();
  renderAll();
  document.getElementById('modal-exam')?.classList.add('hidden');
  showToast('Épreuve programmée');
}

function exportDataAsJSON() {
  const dataStr = "data:text/json;charset=utf-8," + encodeURIComponent(JSON.stringify(appData, null, 2));
  const downloadAnchor = document.createElement('a');
  downloadAnchor.setAttribute("href", dataStr);
  downloadAnchor.setAttribute("download", `master_pinep_ens_meknes_${new Date().toISOString().split('T')[0]}.json`);
  document.body.appendChild(downloadAnchor);
  downloadAnchor.click();
  downloadAnchor.remove();
  showToast('Fichier JSON téléchargé');
}

function handleImportJSON(e) {
  const file = e.target.files[0];
  if (!file) return;

  const reader = new FileReader();
  reader.onload = (event) => {
    try {
      const imported = JSON.parse(event.target.result);
      if (imported.schedule && imported.modules) {
        appData = imported;
        saveData();
        renderAll();
        showToast('Données importées avec succès !', 'check-circle');
        document.getElementById('modal-sync')?.classList.add('hidden');
      } else {
        alert('Format de fichier JSON non reconnu.');
      }
    } catch (err) {
      alert('Erreur lors de la lecture du fichier JSON.');
    }
  };
  reader.readAsText(file);
}

// Document Preview (Lecture en ligne sans télécharger ou Téléchargement au choix)
window.openDocumentPreview = function(moduleId, resourceId) {
  const mod = appData.modules.find(m => m.id === moduleId);
  if (!mod || !mod.resources) return;
  const res = mod.resources.find(r => r.id === resourceId);
  if (!res || !res.url || res.url === '#') return;

  const modal = document.getElementById('modal-preview');
  const titleEl = document.getElementById('preview-title');
  const metaEl = document.getElementById('preview-meta');
  const badgeEl = document.getElementById('preview-badge');
  const bodyEl = document.getElementById('preview-body');
  const downloadBtn = document.getElementById('preview-download-btn');
  const openBtn = document.getElementById('preview-open-btn');

  if (!modal || !bodyEl) return;

  const cleanUrl = encodeURI(res.url);
  const ext = res.url.split('?')[0].split('.').pop().toLowerCase();

  if (titleEl) titleEl.textContent = res.title;
  if (metaEl) metaEl.textContent = `${mod.professor} • ${mod.title} • ${res.size || ''}`;
  if (badgeEl) badgeEl.textContent = ext.toUpperCase();
  if (downloadBtn) downloadBtn.setAttribute('href', cleanUrl);
  if (openBtn) openBtn.setAttribute('href', cleanUrl);

  if (ext === 'pdf') {
    bodyEl.innerHTML = `
      <iframe 
        src="${cleanUrl}#toolbar=1&navpanes=0&view=FitH" 
        class="w-full h-full border-0 bg-white" 
        title="${res.title}">
      </iframe>
    `;
  } else if (['pptx', 'ppt', 'docx', 'doc', 'xlsx', 'xls'].includes(ext)) {
    const isPublicHttp = window.location.protocol.startsWith('http') &&
      !['localhost', '127.0.0.1', ''].includes(window.location.hostname);

    if (isPublicHttp) {
      const fullUrl = new URL(cleanUrl, window.location.href).href;
      const officeUrl = `https://view.officeapps.live.com/op/embed.aspx?src=${encodeURIComponent(fullUrl)}`;
      bodyEl.innerHTML = `
        <iframe src="${officeUrl}" class="w-full h-full border-0 bg-white" title="${res.title}"></iframe>
      `;
    } else {
      bodyEl.innerHTML = `
        <div class="max-w-md mx-auto p-6 text-center space-y-4">
          <div class="w-16 h-16 rounded-2xl bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 flex items-center justify-center mx-auto">
            <i data-lucide="file-spreadsheet" class="w-8 h-8"></i>
          </div>
          <h5 class="font-bold text-base text-slate-900 dark:text-white">Fichier Office (.${ext.toUpperCase()})</h5>
          <p class="text-xs text-slate-600 dark:text-slate-400 leading-relaxed">
            L'aperçu direct des fichiers PowerPoint, Word et Excel fonctionne automatiquement une fois le site publié en ligne (Cloudflare / GitHub Pages). En mode local, cliquez ci-dessous pour l'ouvrir ou le télécharger.
          </p>
          <div class="flex items-center justify-center gap-3 pt-2">
            <a href="${cleanUrl}" download class="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold shadow-sm transition">
              <i data-lucide="download" class="w-4 h-4"></i>
              <span>Télécharger (.${ext.toUpperCase()})</span>
            </a>
          </div>
        </div>
      `;
    }
  } else {
    bodyEl.innerHTML = `
      <iframe src="${cleanUrl}" class="w-full h-full border-0 bg-white" title="${res.title}"></iframe>
    `;
  }

  modal.classList.remove('hidden');
  lucide.createIcons();
};

window.closeDocumentPreview = function() {
  const modal = document.getElementById('modal-preview');
  const bodyEl = document.getElementById('preview-body');
  if (modal) modal.classList.add('hidden');
  if (bodyEl) bodyEl.innerHTML = '';
};
