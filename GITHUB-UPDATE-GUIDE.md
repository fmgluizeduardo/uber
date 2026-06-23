# 📘 Guia Completo: Atualizar o Controle Uber pelo GitHub

> Este guia explica como atualizar o app no repositório **fmgluizeduardo/uber**, ativar banco em nuvem e manter o site publicado em: https://fmgluizeduardo.github.io/uber/

---

## ✅ O que acontece quando o site está online?

### Sem Firebase configurado
- Cada usuário salva dados somente no próprio celular/navegador.
- Login é local.
- Comunidade, amigos e ranking global ficam limitados/demonstrativos.

### Com Firebase configurado
- Cada usuário tem conta real com e-mail/senha.
- Dados completos ficam salvos na coleção privada: `users/{uid}/data/...`
- Perfil público fica em: `profiles/{uid}` quando o usuário ativa **Compartilhar com a comunidade**.
- Amigos e solicitações ficam em: `friend_requests`.
- Ranking geral é calculado usando `profiles`.

---

## 🗑️ Se quiser excluir e começar do zero

1. Entre em: https://github.com/fmgluizeduardo/uber
2. Clique em **Settings**
3. Role até o final em **Danger Zone**
4. Clique em **Delete this repository**
5. Digite `fmgluizeduardo/uber` para confirmar
6. Crie novamente em: https://github.com/new
7. Nome do repositório: `uber`
8. Marque **Public**
9. Clique em **Create repository**

---

## ☁️ Configurar Firebase no GitHub (para banco de dados real)

### 1. Criar projeto no Firebase
1. Acesse https://console.firebase.google.com
2. Clique em **Adicionar projeto**
3. Nome sugerido: `controle-uber`
4. Pode desativar Google Analytics
5. Clique em **Criar projeto**

### 2. Ativar login
1. No Firebase, vá em **Authentication**
2. Clique em **Get started / Começar**
3. Em **Sign-in method**, ative **Email/Password**
4. Salve

### 3. Criar banco Firestore
1. Vá em **Firestore Database**
2. Clique em **Create database**
3. Escolha **Test mode**
4. Escolha a região e finalize

### 4. Pegar as chaves
1. Clique na engrenagem ⚙️ → **Project settings**
2. Em **Your apps**, clique no ícone `</>` Web
3. Registre o app
4. Copie estas informações:
   - `apiKey`
   - `authDomain`
   - `projectId`
   - `storageBucket`
   - `messagingSenderId`
   - `appId`

### 5. Colocar no GitHub Secrets
1. Acesse https://github.com/fmgluizeduardo/uber
2. **Settings → Secrets and variables → Actions**
3. Clique em **New repository secret**
4. Crie um secret para cada item:

```txt
VITE_FIREBASE_API_KEY
VITE_FIREBASE_AUTH_DOMAIN
VITE_FIREBASE_PROJECT_ID
VITE_FIREBASE_STORAGE_BUCKET
VITE_FIREBASE_MESSAGING_ID
VITE_FIREBASE_APP_ID
```

Opcional para IA online:
```txt
VITE_GEMINI_API_KEY
```

---

## 🚀 Ativar deploy automático pelo GitHub Actions

1. Acesse https://github.com/fmgluizeduardo/uber
2. Vá em **Settings → Pages**
3. Em **Source**, escolha **GitHub Actions**
4. Salve

Pronto. Toda vez que você fizer alteração e confirmar no GitHub, ele vai compilar e publicar sozinho.

---

## 🌐 Atualizar pelo site do GitHub (sem terminal)

### Melhor forma pelo navegador

1. Acesse https://github.com/fmgluizeduardo/uber
2. Clique no arquivo que quer alterar, por exemplo:
   - `src/components/OtherTabs.tsx`
   - `src/lib.ts`
   - `README.md`
3. Clique no ícone do lápis ✏️ **Edit this file**
4. Faça a alteração
5. Desça até o final
6. Em **Commit changes**, escreva uma mensagem, exemplo:
   `Atualização comunidade amigos ranking`
7. Clique em **Commit changes**
8. O GitHub Actions vai compilar e publicar automaticamente

### Se precisar enviar muitos arquivos pelo navegador

1. Acesse o repositório
2. Clique em **Add file → Upload files**
3. Arraste os arquivos atualizados
4. Escreva uma mensagem
5. Clique em **Commit changes**
6. Aguarde o GitHub Actions finalizar

---

## 💻 Atualizar pelo terminal (mais rápido)

```bash
git pull
npm install
npm run build
git add -A
git commit -m "Atualização v3.6.0"
git push
```

---

## ✅ Como saber se publicou certo?

1. Vá na aba **Actions** do repositório
2. Veja se o workflow **Deploy para GitHub Pages** ficou verde ✅
3. Acesse: https://fmgluizeduardo.github.io/uber/
4. Faça `Ctrl + F5` se o navegador estiver com cache

---

## ❌ Tela branca / problema no site

1. Confira em **Actions** se o deploy ficou verde
2. Confira em **Settings → Pages** se Source está como **GitHub Actions**
3. Abra em aba anônima
4. Aguarde 2 minutos
5. Se continuar, mande print do console para o desenvolvedor

---

## 📱 Suporte

**Luiz "FMG" Eduardo** — WhatsApp: **(17) 98139-1882**
