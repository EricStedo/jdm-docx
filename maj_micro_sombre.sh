#!/usr/bin/env bash
# Pages PROD + DEV : micro visible en PROD, lisibilité mode sombre — 01/12/2026
set -euo pipefail
STAMP=$(date +%F-%H%M)
WEB=/opt/jdm-web
mkdir -p "$WEB/backup"
cp "$WEB/html/index.html" "$WEB/backup/index-prod.$STAMP.html"
cp "$WEB/html/dev/index.html" "$WEB/backup/index-dev.$STAMP.html"
cat > "$WEB/html/index.html" <<'HTMLEOF'
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Assistant Juridique — JDM Sécurité</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Source+Serif+4:ital,wght@0,400;0,600;1,400&display=swap" rel="stylesheet">
<style>
:root {
  --navy: #0c1b2e;
  --navy-light: #132d4a;
  --slate: #1e3a5f;
  --gold: #c9a227;
  --gold-soft: #d4b44a;
  --gold-bg: rgba(201, 162, 39, 0.08);
  --white: #f7f7f5;
  --grey-100: #eeecea;
  --grey-200: #d8d5d0;
  --grey-400: #8a8580;
  --grey-600: #5a5650;
  --text: #1a1a18;
  --text-secondary: #5a5650;
  --success: #2d7a4f;
  --error: #b83232;
  --radius: 10px;
  --radius-lg: 16px;
  --shadow: 0 2px 12px rgba(12, 27, 46, 0.08);
  --shadow-lg: 0 8px 32px rgba(12, 27, 46, 0.12);
}

* { margin: 0; padding: 0; box-sizing: border-box; }

html { 
  height: 100%; 
  scroll-padding-top: env(safe-area-inset-top, 0px);
}

body {
  height: 100%;
  font-family: 'Inter', -apple-system, sans-serif;
  background: var(--grey-100);
  color: var(--text);
  display: flex;
  flex-direction: column;
  padding-top: env(safe-area-inset-top, 0px);
  padding-bottom: env(safe-area-inset-bottom, 0px);
  -webkit-font-smoothing: antialiased;
}

/* ─── Header ─── */
header {
  background: var(--navy);
  padding: 16px 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-shrink: 0;
}

.brand {
  display: flex;
  align-items: center;
  gap: 14px;
}

.brand-shield {
  width: 38px;
  height: 38px;
  background: var(--gold);
  border-radius: 6px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
  font-size: 15px;
  color: var(--navy);
  letter-spacing: -0.5px;
}

.brand-text h1 {
  font-size: 16px;
  font-weight: 600;
  color: var(--white);
  letter-spacing: 0.3px;
}

.brand-text span {
  font-size: 11px;
  color: var(--gold-soft);
  font-weight: 500;
}

.status-dot {
  width: 8px;
  height: 8px;
  background: var(--success);
  border-radius: 50%;
  box-shadow: 0 0 8px rgba(45, 122, 79, 0.5);
}

/* ─── Chat area ─── */
.chat-container {
  flex: 1;
  overflow-y: auto;
  padding: 24px;
  display: flex;
  flex-direction: column;
  gap: 20px;
  scroll-behavior: smooth;
}

.message {
  max-width: 85%;
  line-height: 1.65;
  font-size: 15px;
  animation: msgIn 0.25s ease-out;
}

@keyframes msgIn {
  from { opacity: 0; transform: translateY(8px); }
  to { opacity: 1; transform: translateY(0); }
}

.message.user {
  align-self: flex-end;
  background: var(--navy);
  color: var(--white);
  padding: 14px 18px;
  border-radius: var(--radius-lg) var(--radius-lg) 4px var(--radius-lg);
}

.message.assistant {
  align-self: flex-start;
  background: var(--white);
  color: var(--text);
  padding: 20px 22px;
  border-radius: 4px var(--radius-lg) var(--radius-lg) var(--radius-lg);
  box-shadow: var(--shadow);
  border-left: 3px solid var(--gold);
}

.message.assistant h1, 
.message.assistant h2, 
.message.assistant h3 {
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--navy);
  margin-top: 18px;
  margin-bottom: 8px;
}

.message.assistant h1:first-child,
.message.assistant h2:first-child,
.message.assistant h3:first-child { margin-top: 0; }

.message.assistant h1 { font-size: 19px; font-weight: 600; }
.message.assistant h2 { font-size: 17px; font-weight: 600; }
.message.assistant h3 { font-size: 15px; font-weight: 600; }

.message.assistant p { margin-bottom: 10px; }
.message.assistant p:last-child { margin-bottom: 0; }

.message.assistant ul, 
.message.assistant ol {
  padding-left: 20px;
  margin-bottom: 10px;
}

.message.assistant li { margin-bottom: 6px; }

.message.assistant strong { 
  color: var(--navy); 
  font-weight: 600; 
}

.message.assistant em { 
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--text-secondary);
}

.message.assistant code {
  background: var(--grey-100);
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 13px;
}

.message.assistant blockquote {
  border-left: 3px solid var(--gold);
  padding: 10px 14px;
  margin: 12px 0;
  background: var(--gold-bg);
  border-radius: 0 var(--radius) var(--radius) 0;
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--grey-600);
  font-size: 14px;
}

.message.assistant table {
  width: 100%;
  border-collapse: collapse;
  margin: 12px 0;
  font-size: 14px;
}

.message.assistant th {
  background: var(--navy);
  color: var(--white);
  padding: 8px 12px;
  text-align: left;
  font-weight: 500;
}

.message.assistant td {
  padding: 8px 12px;
  border-bottom: 1px solid var(--grey-200);
}

.message.assistant hr {
  border: none;
  border-top: 1px solid var(--grey-200);
  margin: 16px 0;
}

.welcome {
  text-align: center;
  padding: 48px 24px;
  color: var(--text-secondary);
}

.welcome-shield {
  width: 64px;
  height: 64px;
  background: var(--navy);
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 20px;
}

.welcome-shield svg {
  width: 32px;
  height: 32px;
  stroke: var(--gold);
  fill: none;
  stroke-width: 1.8;
  stroke-linecap: round;
  stroke-linejoin: round;
}

.welcome h2 {
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--navy);
  font-size: 22px;
  font-weight: 600;
  margin-bottom: 8px;
}

.welcome p {
  font-size: 14px;
  line-height: 1.6;
  max-width: 440px;
  margin: 0 auto;
}

.suggestions {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 8px;
  margin-top: 20px;
}

.suggestion-chip {
  background: var(--white);
  border: 1px solid var(--grey-200);
  border-radius: 20px;
  padding: 8px 16px;
  font-size: 13px;
  color: var(--navy);
  cursor: pointer;
  transition: all 0.15s;
  font-family: 'Inter', sans-serif;
}

.suggestion-chip:hover {
  background: var(--gold-bg);
  border-color: var(--gold);
  color: var(--navy);
}

.typing {
  align-self: flex-start;
  display: flex;
  gap: 5px;
  padding: 16px 20px;
  background: var(--white);
  border-radius: 4px var(--radius-lg) var(--radius-lg) var(--radius-lg);
  box-shadow: var(--shadow);
  border-left: 3px solid var(--gold);
}

.typing span {
  width: 7px;
  height: 7px;
  background: var(--grey-400);
  border-radius: 50%;
  animation: bounce 1.2s ease-in-out infinite;
}

.typing span:nth-child(2) { animation-delay: 0.15s; }
.typing span:nth-child(3) { animation-delay: 0.3s; }

@keyframes bounce {
  0%, 60%, 100% { transform: translateY(0); }
  30% { transform: translateY(-6px); }
}

/* ─── Input area ─── */
.input-area {
  flex-shrink: 0;
  padding: 16px 24px;
  background: var(--white);
  border-top: 1px solid var(--grey-200);
}

.input-row {
  display: flex;
  gap: 10px;
  align-items: flex-end;
  max-width: 800px;
  margin: 0 auto;
}

.input-wrapper {
  flex: 1;
  position: relative;
}

textarea {
  width: 100%;
  padding: 14px 16px;
  border: 2px solid var(--grey-200);
  border-radius: var(--radius);
  font-family: 'Inter', sans-serif;
  font-size: 15px;
  line-height: 1.5;
  color: var(--text);
  background: var(--grey-100);
  resize: none;
  outline: none;
  transition: border-color 0.15s;
  min-height: 52px;
  max-height: 140px;
}

textarea:focus { border-color: var(--gold); }

textarea::placeholder { color: var(--grey-400); }

.btn {
  width: 48px;
  height: 48px;
  border: none;
  border-radius: var(--radius);
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.15s;
  flex-shrink: 0;
}

.btn svg {
  width: 22px;
  height: 22px;
  stroke-width: 2;
  stroke-linecap: round;
  stroke-linejoin: round;
  fill: none;
}

.btn-send {
  background: var(--navy);
}

.btn-send svg { stroke: var(--white); }
.btn-send:hover { background: var(--slate); }
.btn-send:disabled { opacity: 0.4; cursor: not-allowed; }

.btn-mic {
  background: var(--grey-100);
  border: 2px solid var(--grey-200);
}

.btn-mic svg { stroke: var(--navy); }
.btn-mic:hover { border-color: var(--gold); background: var(--gold-bg); }

.btn-mic.recording {
  background: var(--error);
  border-color: var(--error);
  animation: pulse 1.5s ease-in-out infinite;
}

.btn-mic.recording svg { stroke: var(--white); }

@keyframes pulse {
  0%, 100% { box-shadow: 0 0 0 0 rgba(184, 50, 50, 0.3); }
  50% { box-shadow: 0 0 0 10px rgba(184, 50, 50, 0); }
}

.input-hint {
  font-size: 11px;
  color: var(--grey-400);
  margin-top: 6px;
  text-align: center;
}

/* ─── Responsive ─── */
@media (max-width: 600px) {
  .chat-container { padding: 16px; }
  .message { max-width: 92%; font-size: 14px; }
  .message.assistant { padding: 16px; }
  .suggestions { flex-direction: column; align-items: center; }
  header { padding: 12px 16px; }
  .input-area { padding: 12px 16px; }
}

@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    --grey-100: #1a1a18;
    --grey-200: #2a2926;
    --grey-400: #7a7570;
    --grey-600: #b0aba5;
    --white: #242320;
    --text: #e8e6e2;
    --text-secondary: #b0aba5;
    --shadow: 0 2px 12px rgba(0,0,0,0.2);
    --shadow-lg: 0 8px 32px rgba(0,0,0,0.3);
  }
}

/* ─── Documents générés (export Word) ─── */
.doc-block {
  border: 1px solid var(--grey-200);
  border-left: 4px solid var(--gold);
  background: #fff;
  border-radius: var(--radius);
  padding: 14px 18px;
  margin: 14px 0;
  box-shadow: var(--shadow);
}
.doc-block-head {
  display: flex; align-items: center; justify-content: space-between; gap: 12px;
  border-bottom: 1px solid var(--grey-100); padding-bottom: 8px; margin-bottom: 10px;
}
.doc-block-title { font-weight: 600; color: var(--navy); font-size: 0.95em; }
.btn-word {
  background: var(--navy); color: #fff; border: none; border-radius: 8px;
  padding: 8px 14px; font-size: 0.85em; font-weight: 600; cursor: pointer; white-space: nowrap;
}
.btn-word:hover { background: var(--slate); }
.btn-word:disabled { opacity: 0.6; cursor: wait; }
@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) .doc-block { background: #1c1b19; border-color: #3a3833; border-left-color: var(--gold); }
  :root:not([data-theme="light"]) .doc-block-head { border-bottom-color: #3a3833; }
  :root:not([data-theme="light"]) .doc-block-title { color: var(--gold-soft); }
  :root:not([data-theme="light"]) .btn-word { background: var(--gold); color: var(--navy); }
  :root:not([data-theme="light"]) .btn-word:hover { background: var(--gold-soft); }
}

/* ─── Mode sombre : lisibilité (titres, gras, boutons, micro encadré) ─── */
@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) .brand-text h1 { color: #f7f7f5; }
  :root:not([data-theme="light"]) .message.user { color: #f7f7f5; background: var(--slate); }
  :root:not([data-theme="light"]) .message.assistant strong,
  :root:not([data-theme="light"]) .message.assistant h1,
  :root:not([data-theme="light"]) .message.assistant h2,
  :root:not([data-theme="light"]) .message.assistant h3,
  :root:not([data-theme="light"]) .welcome h2 { color: var(--gold-soft); }
  :root:not([data-theme="light"]) .message.assistant th { color: #f7f7f5; }
  :root:not([data-theme="light"]) .suggestion-chip,
  :root:not([data-theme="light"]) .suggestion-chip:hover { color: var(--text); }
  :root:not([data-theme="light"]) .btn-send { background: var(--gold); }
  :root:not([data-theme="light"]) .btn-send svg { stroke: var(--navy); }
  :root:not([data-theme="light"]) .btn-send:hover { background: var(--gold-soft); }
  :root:not([data-theme="light"]) .btn-mic { background: transparent; border: 2px solid var(--gold); }
  :root:not([data-theme="light"]) .btn-mic svg { stroke: var(--gold-soft); }
  :root:not([data-theme="light"]) .btn-mic:hover { background: var(--gold-bg); }
  :root:not([data-theme="light"]) .btn-mic.recording { background: var(--error); border-color: var(--error); }
  :root:not([data-theme="light"]) .btn-mic.recording svg { stroke: #fff; }
}
</style>
</head>
<body>

<header>
  <div class="brand">
    <div class="brand-shield">JDM</div>
    <div class="brand-text">
      <h1>JDM Sécurité</h1>
      <span>Assistant Juridique</span>
    </div>
  </div>
  <div class="status-dot" title="En ligne"></div>
</header>

<div class="chat-container" id="chat">
  <div class="welcome" id="welcome">
    <div class="welcome-shield">
      <svg viewBox="0 0 24 24">
        <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
      </svg>
    </div>
    <h2>Assistant Juridique</h2>
    <p>Pose ta question sur le droit du travail, la convention collective, les procédures RH ou demande-moi de rédiger un document.</p>
    <div class="suggestions">
      <button class="suggestion-chip" onclick="useSuggestion(this)">Licencier un agent pour faute grave</button>
      <button class="suggestion-chip" onclick="useSuggestion(this)">Rédiger un avertissement</button>
      <button class="suggestion-chip" onclick="useSuggestion(this)">Un agent a perdu sa carte pro</button>
      <button class="suggestion-chip" onclick="useSuggestion(this)">Transfert de personnel</button>
    </div>
  </div>
</div>

<div class="input-area">
  <div class="input-row">
    <button class="btn btn-mic" id="micBtn" onclick="toggleRecording()" title="Dictée vocale">
      <svg viewBox="0 0 24 24">
        <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"/>
        <path d="M19 10v2a7 7 0 0 1-14 0v-2"/>
        <line x1="12" y1="19" x2="12" y2="23"/>
        <line x1="8" y1="23" x2="16" y2="23"/>
      </svg>
    </button>
    <div class="input-wrapper">
      <textarea id="input" placeholder="Pose ta question ici..." rows="1" onkeydown="handleKey(event)" oninput="autoResize(this)"></textarea>
    </div>
    <button class="btn btn-send" id="sendBtn" onclick="sendMessage()" title="Envoyer">
      <svg viewBox="0 0 24 24">
        <line x1="22" y1="2" x2="11" y2="13"/>
        <polygon points="22 2 15 22 11 13 2 9 22 2"/>
      </svg>
    </button>
  </div>
  <div class="input-hint">Entrée pour envoyer — Shift+Entrée pour un retour à la ligne</div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/marked/12.0.1/marked.min.js"></script>
<script>
// ─── Configuration ───
const WEBHOOK_URL = '/jdm/api/assistant-juridique';
const DOCX_URL = '/jdm/api/docx';
const SESSION_ID = 'session-' + Date.now().toString(36);

// ─── State ───
let isRecording = false;
let mediaRecorder = null;
let audioChunks = [];

// ─── Markdown config ───
marked.setOptions({
  breaks: true,
  gfm: true
});

// ─── Chat functions ───
function addMessage(text, role) {
  const welcome = document.getElementById('welcome');
  if (welcome) welcome.remove();
  
  const chat = document.getElementById('chat');
  const div = document.createElement('div');
  div.className = 'message ' + role;
  
  if (role === 'assistant') {
    renderAssistant(div, text);
  } else {
    div.textContent = text;
  }
  
  chat.appendChild(div);
  chat.scrollTop = chat.scrollHeight;
  return div;
}

// ─── Documents : ===DOCUMENT : titre=== ... ===FIN=== → encadré + bouton Word ───
const DOC_RE = /^[ \t*`]*===\s*DOCUMENT\s*:?\s*(.*?)\s*===[ \t*`]*\r?\n([\s\S]*?)(?:\r?\n[ \t*`]*===\s*FIN(?:\s*DOCUMENT)?\s*===[ \t*`]*(?=\r?\n|$)|(?![\s\S]))/gim;

function renderAssistant(div, text) {
  let last = 0, m, html = '';
  const docs = [];
  DOC_RE.lastIndex = 0;
  while ((m = DOC_RE.exec(text)) !== null) {
    html += marked.parse(text.slice(last, m.index));
    const i = docs.length;
    docs.push({ titre: (m[1] || 'Document').trim(), texte: m[2] });
    html += '<div class="doc-block"><div class="doc-block-head">'
          + '<span class="doc-block-title">📄 ' + escapeHtml(docs[i].titre) + '</span>'
          + '<button class="btn-word" data-doc="' + i + '">Télécharger en Word</button>'
          + '</div>' + marked.parse(m[2]) + '</div>';
    last = DOC_RE.lastIndex;
    if (m[0].length === 0) DOC_RE.lastIndex++;
  }
  html += marked.parse(text.slice(last));
  div.innerHTML = html;
  div.querySelectorAll('.btn-word').forEach(btn => {
    btn.addEventListener('click', () => downloadWord(btn, docs[+btn.dataset.doc]));
  });
}

function escapeHtml(s) {
  return s.replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
}

async function downloadWord(btn, doc) {
  const label = btn.textContent;
  btn.disabled = true; btn.textContent = 'Génération…';
  try {
    const res = await fetch(DOCX_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ texte: doc.texte, titre: doc.titre })
    });
    if (!res.ok) throw new Error('HTTP ' + res.status);
    const blob = await res.blob();
    const cd = res.headers.get('Content-Disposition') || '';
    const nom = (cd.match(/filename="([^"]+)"/) || [])[1] || 'JDM_Document.docx';
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url; a.download = nom;
    document.body.appendChild(a); a.click(); a.remove();
    setTimeout(() => URL.revokeObjectURL(url), 2000);
    btn.textContent = '✓ Téléchargé';
    setTimeout(() => { btn.textContent = label; btn.disabled = false; }, 2500);
  } catch (e) {
    btn.textContent = 'Erreur, réessaie';
    btn.disabled = false;
  }
}

function showTyping() {
  const chat = document.getElementById('chat');
  const div = document.createElement('div');
  div.className = 'typing';
  div.id = 'typing';
  div.innerHTML = '<span></span><span></span><span></span>';
  chat.appendChild(div);
  chat.scrollTop = chat.scrollHeight;
}

function hideTyping() {
  const el = document.getElementById('typing');
  if (el) el.remove();
}

// ─── Send message ───
async function sendMessage() {
  const input = document.getElementById('input');
  const text = input.value.trim();
  if (!text) return;
  
  input.value = '';
  autoResize(input);
  addMessage(text, 'user');
  showTyping();
  
  try {
    const res = await fetch(WEBHOOK_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ 
        message: text, 
        sessionId: SESSION_ID 
      })
    });
    
    const data = await res.json();
    hideTyping();
    
    if (data.success && data.response) {
      addMessage(data.response, 'assistant');
    } else {
      addMessage("Désolé, une erreur s'est produite. Réessaie dans un instant.", 'assistant');
    }
  } catch (err) {
    hideTyping();
    addMessage("Connexion perdue. Vérifie ta connexion internet et réessaie.", 'assistant');
  }
}

// ─── Audio recording ───
function getSupportedMimeType() {
  const types = ['audio/webm', 'audio/mp4', 'audio/ogg', 'audio/wav'];
  for (const type of types) {
    if (MediaRecorder.isTypeSupported(type)) return type;
  }
  return '';
}

async function toggleRecording() {
  const btn = document.getElementById('micBtn');
  
  if (isRecording) {
    isRecording = false;
    btn.classList.remove('recording');
    if (mediaRecorder && mediaRecorder.state === 'recording') {
      mediaRecorder.stop();
    }
    return;
  }
  
  if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
    addMessage("Le micro n'est pas disponible sur ce navigateur. Tape ta question à la place.", 'assistant');
    return;
  }
  
  try {
    const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
    const mimeType = getSupportedMimeType();
    const options = mimeType ? { mimeType } : {};
    mediaRecorder = new MediaRecorder(stream, options);
    audioChunks = [];
    
    mediaRecorder.ondataavailable = (e) => {
      if (e.data.size > 0) audioChunks.push(e.data);
    };
    
    mediaRecorder.onstop = async () => {
      stream.getTracks().forEach(t => t.stop());
      const blob = new Blob(audioChunks, { type: mimeType || 'audio/webm' });
      const reader = new FileReader();
      reader.onloadend = async () => {
        const base64 = reader.result.split(',')[1];
        
        addMessage("🎤 Message vocal envoyé", 'user');
        showTyping();
        
        try {
          const res = await fetch(WEBHOOK_URL, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
              audio: base64, 
              sessionId: SESSION_ID 
            })
          });
          
          const data = await res.json();
          hideTyping();
          
          if (data.success && data.response) {
            addMessage(data.response, 'assistant');
          } else {
            addMessage("Erreur lors du traitement audio. Réessaie ou tape ta question.", 'assistant');
          }
        } catch (err) {
          hideTyping();
          addMessage("Connexion perdue. Vérifie ta connexion internet.", 'assistant');
        }
      };
      reader.readAsDataURL(blob);
    };
    
    mediaRecorder.start();
    isRecording = true;
    btn.classList.add('recording');
    
  } catch (err) {
    addMessage("Impossible d'accéder au micro. Vérifie les permissions dans les réglages de ton navigateur.", 'assistant');
  }
}

// ─── Helpers ───
function handleKey(e) {
  if (e.key === 'Enter' && !e.shiftKey) {
    e.preventDefault();
    sendMessage();
  }
}

function autoResize(el) {
  el.style.height = 'auto';
  el.style.height = Math.min(el.scrollHeight, 140) + 'px';
}

function useSuggestion(btn) {
  document.getElementById('input').value = btn.textContent;
  sendMessage();
}
</script>
</body>
</html>
HTMLEOF
cat > "$WEB/html/dev/index.html" <<'HTMLEOF'
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Assistant Juridique — JDM Sécurité</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Source+Serif+4:ital,wght@0,400;0,600;1,400&display=swap" rel="stylesheet">
<style>
:root {
  --navy: #0c1b2e;
  --navy-light: #132d4a;
  --slate: #1e3a5f;
  --gold: #c9a227;
  --gold-soft: #d4b44a;
  --gold-bg: rgba(201, 162, 39, 0.08);
  --white: #f7f7f5;
  --grey-100: #eeecea;
  --grey-200: #d8d5d0;
  --grey-400: #8a8580;
  --grey-600: #5a5650;
  --text: #1a1a18;
  --text-secondary: #5a5650;
  --success: #2d7a4f;
  --error: #b83232;
  --radius: 10px;
  --radius-lg: 16px;
  --shadow: 0 2px 12px rgba(12, 27, 46, 0.08);
  --shadow-lg: 0 8px 32px rgba(12, 27, 46, 0.12);
}

* { margin: 0; padding: 0; box-sizing: border-box; }

html { 
  height: 100%; 
  scroll-padding-top: env(safe-area-inset-top, 0px);
}

body {
  height: 100%;
  font-family: 'Inter', -apple-system, sans-serif;
  background: var(--grey-100);
  color: var(--text);
  display: flex;
  flex-direction: column;
  padding-top: env(safe-area-inset-top, 0px);
  padding-bottom: env(safe-area-inset-bottom, 0px);
  -webkit-font-smoothing: antialiased;
}

/* ─── Header ─── */
header {
  background: var(--navy);
  padding: 16px 24px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  flex-shrink: 0;
}

.brand {
  display: flex;
  align-items: center;
  gap: 14px;
}

.brand-shield {
  width: 38px;
  height: 38px;
  background: var(--gold);
  border-radius: 6px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
  font-size: 15px;
  color: var(--navy);
  letter-spacing: -0.5px;
}

.brand-text h1 {
  font-size: 16px;
  font-weight: 600;
  color: var(--white);
  letter-spacing: 0.3px;
}

.brand-text span {
  font-size: 11px;
  color: var(--gold-soft);
  font-weight: 500;
}

.status-dot {
  width: 8px;
  height: 8px;
  background: var(--success);
  border-radius: 50%;
  box-shadow: 0 0 8px rgba(45, 122, 79, 0.5);
}

/* ─── Chat area ─── */
.chat-container {
  flex: 1;
  overflow-y: auto;
  padding: 24px;
  display: flex;
  flex-direction: column;
  gap: 20px;
  scroll-behavior: smooth;
}

.message {
  max-width: 85%;
  line-height: 1.65;
  font-size: 15px;
  animation: msgIn 0.25s ease-out;
}

@keyframes msgIn {
  from { opacity: 0; transform: translateY(8px); }
  to { opacity: 1; transform: translateY(0); }
}

.message.user {
  align-self: flex-end;
  background: var(--navy);
  color: var(--white);
  padding: 14px 18px;
  border-radius: var(--radius-lg) var(--radius-lg) 4px var(--radius-lg);
}

.message.assistant {
  align-self: flex-start;
  background: var(--white);
  color: var(--text);
  padding: 20px 22px;
  border-radius: 4px var(--radius-lg) var(--radius-lg) var(--radius-lg);
  box-shadow: var(--shadow);
  border-left: 3px solid var(--gold);
}

.message.assistant h1, 
.message.assistant h2, 
.message.assistant h3 {
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--navy);
  margin-top: 18px;
  margin-bottom: 8px;
}

.message.assistant h1:first-child,
.message.assistant h2:first-child,
.message.assistant h3:first-child { margin-top: 0; }

.message.assistant h1 { font-size: 19px; font-weight: 600; }
.message.assistant h2 { font-size: 17px; font-weight: 600; }
.message.assistant h3 { font-size: 15px; font-weight: 600; }

.message.assistant p { margin-bottom: 10px; }
.message.assistant p:last-child { margin-bottom: 0; }

.message.assistant ul, 
.message.assistant ol {
  padding-left: 20px;
  margin-bottom: 10px;
}

.message.assistant li { margin-bottom: 6px; }

.message.assistant strong { 
  color: var(--navy); 
  font-weight: 600; 
}

.message.assistant em { 
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--text-secondary);
}

.message.assistant code {
  background: var(--grey-100);
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 13px;
}

.message.assistant blockquote {
  border-left: 3px solid var(--gold);
  padding: 10px 14px;
  margin: 12px 0;
  background: var(--gold-bg);
  border-radius: 0 var(--radius) var(--radius) 0;
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--grey-600);
  font-size: 14px;
}

.message.assistant table {
  width: 100%;
  border-collapse: collapse;
  margin: 12px 0;
  font-size: 14px;
}

.message.assistant th {
  background: var(--navy);
  color: var(--white);
  padding: 8px 12px;
  text-align: left;
  font-weight: 500;
}

.message.assistant td {
  padding: 8px 12px;
  border-bottom: 1px solid var(--grey-200);
}

.message.assistant hr {
  border: none;
  border-top: 1px solid var(--grey-200);
  margin: 16px 0;
}

.welcome {
  text-align: center;
  padding: 48px 24px;
  color: var(--text-secondary);
}

.welcome-shield {
  width: 64px;
  height: 64px;
  background: var(--navy);
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 20px;
}

.welcome-shield svg {
  width: 32px;
  height: 32px;
  stroke: var(--gold);
  fill: none;
  stroke-width: 1.8;
  stroke-linecap: round;
  stroke-linejoin: round;
}

.welcome h2 {
  font-family: 'Source Serif 4', Georgia, serif;
  color: var(--navy);
  font-size: 22px;
  font-weight: 600;
  margin-bottom: 8px;
}

.welcome p {
  font-size: 14px;
  line-height: 1.6;
  max-width: 440px;
  margin: 0 auto;
}

.suggestions {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 8px;
  margin-top: 20px;
}

.suggestion-chip {
  background: var(--white);
  border: 1px solid var(--grey-200);
  border-radius: 20px;
  padding: 8px 16px;
  font-size: 13px;
  color: var(--navy);
  cursor: pointer;
  transition: all 0.15s;
  font-family: 'Inter', sans-serif;
}

.suggestion-chip:hover {
  background: var(--gold-bg);
  border-color: var(--gold);
  color: var(--navy);
}

.typing {
  align-self: flex-start;
  display: flex;
  gap: 5px;
  padding: 16px 20px;
  background: var(--white);
  border-radius: 4px var(--radius-lg) var(--radius-lg) var(--radius-lg);
  box-shadow: var(--shadow);
  border-left: 3px solid var(--gold);
}

.typing span {
  width: 7px;
  height: 7px;
  background: var(--grey-400);
  border-radius: 50%;
  animation: bounce 1.2s ease-in-out infinite;
}

.typing span:nth-child(2) { animation-delay: 0.15s; }
.typing span:nth-child(3) { animation-delay: 0.3s; }

@keyframes bounce {
  0%, 60%, 100% { transform: translateY(0); }
  30% { transform: translateY(-6px); }
}

/* ─── Input area ─── */
.input-area {
  flex-shrink: 0;
  padding: 16px 24px;
  background: var(--white);
  border-top: 1px solid var(--grey-200);
}

.input-row {
  display: flex;
  gap: 10px;
  align-items: flex-end;
  max-width: 800px;
  margin: 0 auto;
}

.input-wrapper {
  flex: 1;
  position: relative;
}

textarea {
  width: 100%;
  padding: 14px 16px;
  border: 2px solid var(--grey-200);
  border-radius: var(--radius);
  font-family: 'Inter', sans-serif;
  font-size: 15px;
  line-height: 1.5;
  color: var(--text);
  background: var(--grey-100);
  resize: none;
  outline: none;
  transition: border-color 0.15s;
  min-height: 52px;
  max-height: 140px;
}

textarea:focus { border-color: var(--gold); }

textarea::placeholder { color: var(--grey-400); }

.btn {
  width: 48px;
  height: 48px;
  border: none;
  border-radius: var(--radius);
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.15s;
  flex-shrink: 0;
}

.btn svg {
  width: 22px;
  height: 22px;
  stroke-width: 2;
  stroke-linecap: round;
  stroke-linejoin: round;
  fill: none;
}

.btn-send {
  background: var(--navy);
}

.btn-send svg { stroke: var(--white); }
.btn-send:hover { background: var(--slate); }
.btn-send:disabled { opacity: 0.4; cursor: not-allowed; }

.btn-mic {
  background: var(--grey-100);
  border: 2px solid var(--grey-200);
}

.btn-mic svg { stroke: var(--navy); }
.btn-mic:hover { border-color: var(--gold); background: var(--gold-bg); }

.btn-mic.recording {
  background: var(--error);
  border-color: var(--error);
  animation: pulse 1.5s ease-in-out infinite;
}

.btn-mic.recording svg { stroke: var(--white); }

@keyframes pulse {
  0%, 100% { box-shadow: 0 0 0 0 rgba(184, 50, 50, 0.3); }
  50% { box-shadow: 0 0 0 10px rgba(184, 50, 50, 0); }
}

.input-hint {
  font-size: 11px;
  color: var(--grey-400);
  margin-top: 6px;
  text-align: center;
}

/* ─── Responsive ─── */
@media (max-width: 600px) {
  .chat-container { padding: 16px; }
  .message { max-width: 92%; font-size: 14px; }
  .message.assistant { padding: 16px; }
  .suggestions { flex-direction: column; align-items: center; }
  header { padding: 12px 16px; }
  .input-area { padding: 12px 16px; }
}

@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) {
    --grey-100: #1a1a18;
    --grey-200: #2a2926;
    --grey-400: #7a7570;
    --grey-600: #b0aba5;
    --white: #242320;
    --text: #e8e6e2;
    --text-secondary: #b0aba5;
    --shadow: 0 2px 12px rgba(0,0,0,0.2);
    --shadow-lg: 0 8px 32px rgba(0,0,0,0.3);
  }
}

/* ─── Documents générés (export Word) ─── */
.doc-block {
  border: 1px solid var(--grey-200);
  border-left: 4px solid var(--gold);
  background: #fff;
  border-radius: var(--radius);
  padding: 14px 18px;
  margin: 14px 0;
  box-shadow: var(--shadow);
}
.doc-block-head {
  display: flex; align-items: center; justify-content: space-between; gap: 12px;
  border-bottom: 1px solid var(--grey-100); padding-bottom: 8px; margin-bottom: 10px;
}
.doc-block-title { font-weight: 600; color: var(--navy); font-size: 0.95em; }
.btn-word {
  background: var(--navy); color: #fff; border: none; border-radius: 8px;
  padding: 8px 14px; font-size: 0.85em; font-weight: 600; cursor: pointer; white-space: nowrap;
}
.btn-word:hover { background: var(--slate); }
.btn-word:disabled { opacity: 0.6; cursor: wait; }
@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) .doc-block { background: #1c1b19; border-color: #3a3833; border-left-color: var(--gold); }
  :root:not([data-theme="light"]) .doc-block-head { border-bottom-color: #3a3833; }
  :root:not([data-theme="light"]) .doc-block-title { color: var(--gold-soft); }
  :root:not([data-theme="light"]) .btn-word { background: var(--gold); color: var(--navy); }
  :root:not([data-theme="light"]) .btn-word:hover { background: var(--gold-soft); }
}

/* ─── Mode sombre : lisibilité (titres, gras, boutons, micro encadré) ─── */
@media (prefers-color-scheme: dark) {
  :root:not([data-theme="light"]) .brand-text h1 { color: #f7f7f5; }
  :root:not([data-theme="light"]) .message.user { color: #f7f7f5; background: var(--slate); }
  :root:not([data-theme="light"]) .message.assistant strong,
  :root:not([data-theme="light"]) .message.assistant h1,
  :root:not([data-theme="light"]) .message.assistant h2,
  :root:not([data-theme="light"]) .message.assistant h3,
  :root:not([data-theme="light"]) .welcome h2 { color: var(--gold-soft); }
  :root:not([data-theme="light"]) .message.assistant th { color: #f7f7f5; }
  :root:not([data-theme="light"]) .suggestion-chip,
  :root:not([data-theme="light"]) .suggestion-chip:hover { color: var(--text); }
  :root:not([data-theme="light"]) .btn-send { background: var(--gold); }
  :root:not([data-theme="light"]) .btn-send svg { stroke: var(--navy); }
  :root:not([data-theme="light"]) .btn-send:hover { background: var(--gold-soft); }
  :root:not([data-theme="light"]) .btn-mic { background: transparent; border: 2px solid var(--gold); }
  :root:not([data-theme="light"]) .btn-mic svg { stroke: var(--gold-soft); }
  :root:not([data-theme="light"]) .btn-mic:hover { background: var(--gold-bg); }
  :root:not([data-theme="light"]) .btn-mic.recording { background: var(--error); border-color: var(--error); }
  :root:not([data-theme="light"]) .btn-mic.recording svg { stroke: #fff; }
}
</style>
</head>
<body>

<header>
  <div class="brand">
    <div class="brand-shield">JDM</div>
    <div class="brand-text">
      <h1>JDM Sécurité</h1>
      <span>Assistant Juridique</span>
    </div>
  </div>
  <div class="status-dot" title="En ligne"></div>
</header>

<div class="chat-container" id="chat">
  <div class="welcome" id="welcome">
    <div class="welcome-shield">
      <svg viewBox="0 0 24 24">
        <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
      </svg>
    </div>
    <h2>Assistant Juridique</h2>
    <p>Pose ta question sur le droit du travail, la convention collective, les procédures RH ou demande-moi de rédiger un document.</p>
    <div class="suggestions">
      <button class="suggestion-chip" onclick="useSuggestion(this)">Licencier un agent pour faute grave</button>
      <button class="suggestion-chip" onclick="useSuggestion(this)">Rédiger un avertissement</button>
      <button class="suggestion-chip" onclick="useSuggestion(this)">Un agent a perdu sa carte pro</button>
      <button class="suggestion-chip" onclick="useSuggestion(this)">Transfert de personnel</button>
    </div>
  </div>
</div>

<div class="input-area">
  <div class="input-row">
    <button class="btn btn-mic" id="micBtn" onclick="toggleRecording()" title="Dictée vocale">
      <svg viewBox="0 0 24 24">
        <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"/>
        <path d="M19 10v2a7 7 0 0 1-14 0v-2"/>
        <line x1="12" y1="19" x2="12" y2="23"/>
        <line x1="8" y1="23" x2="16" y2="23"/>
      </svg>
    </button>
    <div class="input-wrapper">
      <textarea id="input" placeholder="Pose ta question ici..." rows="1" onkeydown="handleKey(event)" oninput="autoResize(this)"></textarea>
    </div>
    <button class="btn btn-send" id="sendBtn" onclick="sendMessage()" title="Envoyer">
      <svg viewBox="0 0 24 24">
        <line x1="22" y1="2" x2="11" y2="13"/>
        <polygon points="22 2 15 22 11 13 2 9 22 2"/>
      </svg>
    </button>
  </div>
  <div class="input-hint">Entrée pour envoyer — Shift+Entrée pour un retour à la ligne</div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/marked/12.0.1/marked.min.js"></script>
<script>
// ─── Configuration ───
const WEBHOOK_URL = '/jdm/api/assistant-juridique-dev';
const DOCX_URL = '/jdm/api/docx-dev';
const SESSION_ID = 'session-' + Date.now().toString(36);

// ─── State ───
let isRecording = false;
let mediaRecorder = null;
let audioChunks = [];

// ─── Markdown config ───
marked.setOptions({
  breaks: true,
  gfm: true
});

// ─── Chat functions ───
function addMessage(text, role) {
  const welcome = document.getElementById('welcome');
  if (welcome) welcome.remove();
  
  const chat = document.getElementById('chat');
  const div = document.createElement('div');
  div.className = 'message ' + role;
  
  if (role === 'assistant') {
    renderAssistant(div, text);
  } else {
    div.textContent = text;
  }
  
  chat.appendChild(div);
  chat.scrollTop = chat.scrollHeight;
  return div;
}

// ─── Documents : ===DOCUMENT : titre=== ... ===FIN=== → encadré + bouton Word ───
const DOC_RE = /^[ \t*`]*===\s*DOCUMENT\s*:?\s*(.*?)\s*===[ \t*`]*\r?\n([\s\S]*?)(?:\r?\n[ \t*`]*===\s*FIN(?:\s*DOCUMENT)?\s*===[ \t*`]*(?=\r?\n|$)|(?![\s\S]))/gim;

function renderAssistant(div, text) {
  let last = 0, m, html = '';
  const docs = [];
  DOC_RE.lastIndex = 0;
  while ((m = DOC_RE.exec(text)) !== null) {
    html += marked.parse(text.slice(last, m.index));
    const i = docs.length;
    docs.push({ titre: (m[1] || 'Document').trim(), texte: m[2] });
    html += '<div class="doc-block"><div class="doc-block-head">'
          + '<span class="doc-block-title">📄 ' + escapeHtml(docs[i].titre) + '</span>'
          + '<button class="btn-word" data-doc="' + i + '">Télécharger en Word</button>'
          + '</div>' + marked.parse(m[2]) + '</div>';
    last = DOC_RE.lastIndex;
    if (m[0].length === 0) DOC_RE.lastIndex++;
  }
  html += marked.parse(text.slice(last));
  div.innerHTML = html;
  div.querySelectorAll('.btn-word').forEach(btn => {
    btn.addEventListener('click', () => downloadWord(btn, docs[+btn.dataset.doc]));
  });
}

function escapeHtml(s) {
  return s.replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
}

async function downloadWord(btn, doc) {
  const label = btn.textContent;
  btn.disabled = true; btn.textContent = 'Génération…';
  try {
    const res = await fetch(DOCX_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ texte: doc.texte, titre: doc.titre })
    });
    if (!res.ok) throw new Error('HTTP ' + res.status);
    const blob = await res.blob();
    const cd = res.headers.get('Content-Disposition') || '';
    const nom = (cd.match(/filename="([^"]+)"/) || [])[1] || 'JDM_Document.docx';
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url; a.download = nom;
    document.body.appendChild(a); a.click(); a.remove();
    setTimeout(() => URL.revokeObjectURL(url), 2000);
    btn.textContent = '✓ Téléchargé';
    setTimeout(() => { btn.textContent = label; btn.disabled = false; }, 2500);
  } catch (e) {
    btn.textContent = 'Erreur, réessaie';
    btn.disabled = false;
  }
}

function showTyping() {
  const chat = document.getElementById('chat');
  const div = document.createElement('div');
  div.className = 'typing';
  div.id = 'typing';
  div.innerHTML = '<span></span><span></span><span></span>';
  chat.appendChild(div);
  chat.scrollTop = chat.scrollHeight;
}

function hideTyping() {
  const el = document.getElementById('typing');
  if (el) el.remove();
}

// ─── Send message ───
async function sendMessage() {
  const input = document.getElementById('input');
  const text = input.value.trim();
  if (!text) return;
  
  input.value = '';
  autoResize(input);
  addMessage(text, 'user');
  showTyping();
  
  try {
    const res = await fetch(WEBHOOK_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ 
        message: text, 
        sessionId: SESSION_ID 
      })
    });
    
    const data = await res.json();
    hideTyping();
    
    if (data.success && data.response) {
      addMessage(data.response, 'assistant');
    } else {
      addMessage("Désolé, une erreur s'est produite. Réessaie dans un instant.", 'assistant');
    }
  } catch (err) {
    hideTyping();
    addMessage("Connexion perdue. Vérifie ta connexion internet et réessaie.", 'assistant');
  }
}

// ─── Audio recording ───
function getSupportedMimeType() {
  const types = ['audio/webm', 'audio/mp4', 'audio/ogg', 'audio/wav'];
  for (const type of types) {
    if (MediaRecorder.isTypeSupported(type)) return type;
  }
  return '';
}

async function toggleRecording() {
  const btn = document.getElementById('micBtn');
  
  if (isRecording) {
    isRecording = false;
    btn.classList.remove('recording');
    if (mediaRecorder && mediaRecorder.state === 'recording') {
      mediaRecorder.stop();
    }
    return;
  }
  
  if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
    addMessage("Le micro n'est pas disponible sur ce navigateur. Tape ta question à la place.", 'assistant');
    return;
  }
  
  try {
    const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
    const mimeType = getSupportedMimeType();
    const options = mimeType ? { mimeType } : {};
    mediaRecorder = new MediaRecorder(stream, options);
    audioChunks = [];
    
    mediaRecorder.ondataavailable = (e) => {
      if (e.data.size > 0) audioChunks.push(e.data);
    };
    
    mediaRecorder.onstop = async () => {
      stream.getTracks().forEach(t => t.stop());
      const blob = new Blob(audioChunks, { type: mimeType || 'audio/webm' });
      const reader = new FileReader();
      reader.onloadend = async () => {
        const base64 = reader.result.split(',')[1];
        
        addMessage("🎤 Message vocal envoyé", 'user');
        showTyping();
        
        try {
          const res = await fetch(WEBHOOK_URL, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
              audio: base64, 
              sessionId: SESSION_ID 
            })
          });
          
          const data = await res.json();
          hideTyping();
          
          if (data.success && data.response) {
            addMessage(data.response, 'assistant');
          } else {
            addMessage("Erreur lors du traitement audio. Réessaie ou tape ta question.", 'assistant');
          }
        } catch (err) {
          hideTyping();
          addMessage("Connexion perdue. Vérifie ta connexion internet.", 'assistant');
        }
      };
      reader.readAsDataURL(blob);
    };
    
    mediaRecorder.start();
    isRecording = true;
    btn.classList.add('recording');
    
  } catch (err) {
    addMessage("Impossible d'accéder au micro. Vérifie les permissions dans les réglages de ton navigateur.", 'assistant');
  }
}

// ─── Helpers ───
function handleKey(e) {
  if (e.key === 'Enter' && !e.shiftKey) {
    e.preventDefault();
    sendMessage();
  }
}

function autoResize(el) {
  el.style.height = 'auto';
  el.style.height = Math.min(el.scrollHeight, 140) + 'px';
}

function useSuggestion(btn) {
  document.getElementById('input').value = btn.textContent;
  sendMessage();
}
</script>
</body>
</html>
HTMLEOF
echo "PROD : micro masqué = $(grep -c 'micBtn{display:none' $WEB/html/index.html || true) (attendu 0), mode sombre = $(grep -c 'Mode sombre : lisibilit' $WEB/html/index.html)"
echo "DEV  : mode sombre = $(grep -c 'Mode sombre : lisibilit' $WEB/html/dev/index.html)"
echo "Retour arrière PROD : cp $WEB/backup/index-prod.$STAMP.html $WEB/html/index.html"
