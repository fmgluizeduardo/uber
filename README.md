# 🚗 Controle Uber v3.6.0

**App completo para motoristas de Uber controlarem ganhos, combustível, rentabilidade, cronômetro com pausas, metas, ranking, IA e comunidade.**

🌐 **Online:** https://fmgluizeduardo.github.io/uber/  
👨‍💻 **Desenvolvedor:** Luiz "FMG" Eduardo — 📱 (17) 98139-1882

---

## ✅ Funcionalidades

| Módulo | Descrição |
|--------|-----------|
| 📝 **Registro Diário** | Wizard em 3 passos: ganho, km, combustível, pausas, despesas |
| ⏱️ **Cronômetro Persistente** | Iniciar/pausar/retomar com motivo da pausa (IndexedDB) |
| 📊 **Rentabilidade** | R$/km com nota visual 😟😐😊🤩 |
| 💬 **Chat IA** | Assistente inteligente que lê seus dados reais |
| 🏆 **Ranking** | Compare motoristas em 5+ categorias |
| 👥 **Comunidade** | Amigos, perfis públicos e métricas globais (via Firebase) |
| 🎯 **Metas** | Barra de progresso com parser BR |
| 🏅 **50+ Conquistas** | Sistema de níveis (10 níveis, 6 tiers) |
| 💾 **Backup** | Exportar/importar JSON completo |

---

## ☁️ Importante: Os dados ficam compartilhados?

**Sim, mas somente quando o Firebase estiver configurado no deploy.**

| Dado | Onde fica salvo | Quem vê |
|------|-----------------|---------|
| Registros completos, metas, motoristas | `users/{uid}/data/...` no Firestore | Apenas o próprio usuário logado |
| Perfil público, cidade, rentabilidade média | `profiles/{uid}` no Firestore | Comunidade, se o usuário ativar compartilhamento |
| Solicitações de amizade | `friend_requests` no Firestore | Usuários envolvidos |
| Ranking geral | Perfis públicos em `profiles` | Todos os usuários do app |

Se você publicar sem Firebase, o app continua funcionando, mas os dados ficam somente no celular/navegador de cada pessoa.

---

## 🚀 Publicar no GitHub Pages com banco em nuvem

### Pré-requisitos
- Conta no GitHub (crie em https://github.com/signup)
- Node.js instalado (baixe em https://nodejs.org)

### Passo a passo

```bash
# 1. Clonar o repositório
git clone https://github.com/fmgluizeduardo/uber.git
cd uber

# 2. Instalar dependências
npm install

# 3. Compilar
# Esse comando restaura o template, compila o app e gera index.html + docs/index.html
npm run build

# 4. Enviar para o GitHub
git add -A
git commit -m "Deploy 🚀"
git push
```

### Configurar Firebase no GitHub Actions
1. Crie um projeto no Firebase
2. Ative Authentication → Email/senha
3. Ative Firestore Database
4. No GitHub, vá em **Settings → Secrets and variables → Actions**
5. Crie estes secrets:
   - `VITE_FIREBASE_API_KEY`
   - `VITE_FIREBASE_AUTH_DOMAIN`
   - `VITE_FIREBASE_PROJECT_ID`
   - `VITE_FIREBASE_STORAGE_BUCKET`
   - `VITE_FIREBASE_MESSAGING_ID`
   - `VITE_FIREBASE_APP_ID`
   - `VITE_GEMINI_API_KEY` (opcional)

### Ativar GitHub Pages (uma vez)
1. Acesse **https://github.com/fmgluizeduardo/uber**
2. Settings → Pages
3. Source: **GitHub Actions**
4. Aguarde 2 minutos

**Acesse:** https://fmgluizeduardo.github.io/uber/

---

## 🔄 Atualizar o App

```bash
# Comando único (compila + copia + envia)
bash deploy.sh

# Ou manualmente:
npm run build
git add -A
git commit -m "Atualização"
git push
```

---

## 👥 Funcionalidades da Comunidade

| Recurso | Como ativar |
|---------|-------------|
| 🔗 **Sistema de Amigos** | Configure Firebase + envie solicitações pelo app |
| 🌍 **Ranking Global** | Dados são publicados automaticamente com Firebase |
| 📊 **Métricas Coletivas** | Média de rentabilidade, horas, km da comunidade |
| 👤 **Perfil Público** | Seu nome, cidade e métricas aparecem para outros motoristas |

---

## 📱 Dúvidas?

**Luiz "FMG" Eduardo — WhatsApp (17) 98139-1882**
