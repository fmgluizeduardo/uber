# 🌐 Tutorial DEFINITIVO: Como publicar o Controle Uber de GRAÇA

> **Único método testado e funcionando. Passo a passo do ZERO.**

---

## 🗑️ ANTES DE COMEÇAR: Como excluir um repositório existente

Se você já tentou criar um repositório antes e não deu certo, faça:

1. Acesse **https://github.com/SEU_USUARIO/NOME_DO_REPOSITORIO**
2. Clique na aba **Settings** (⚙️ Configurações)
3. Role até o FINAL da página
4. Na seção **Danger Zone** (Zona de Perigo), clique em **"Delete this repository"**
5. Digite o nome do repositório para confirmar
6. Clique em **"I understand the consequences, delete this repository"**

**Pronto!** Agora você começa do zero.

---

## 🆕 CRIAR REPOSITÓRIO NOVO (DO ZERO)

1. Acesse **https://github.com/new**
2. Em **Repository name**, digite: `controle-uber`
3. Deixe como **Public**
4. **NÃO** marque "Add a README file"
5. Clique em **Create repository**

---

## 📦 PASSO 1: Baixar o projeto

No seu computador, abra o terminal (cmd, PowerShell ou terminal do VS Code):

```bash
# Baixar o projeto
git clone https://github.com/SEU_USUARIO/controle-uber.git
cd controle-uber

# Copiar TODOS os arquivos do projeto para dentro desta pasta
# (copie a pasta src, package.json, index.html, etc.)
```

---

## 🛠️ PASSO 2: Instalar e compilar (UM ÚNICO COMANDO)

```bash
npm install
npm run build
```

O comando `npm run build` já:
✅ Compila o app  
✅ Gera o `dist/index.html`  
✅ COPIA automaticamente para `index.html` na raiz  

---

## 🐙 PASSO 3: Enviar para o GitHub

```bash
git add .
git commit -m "Deploy Controle Uber 🚀"
git push
```

**Se aparecer pedir login:**  
- Username: seu email do GitHub  
- Password: **NÃO é sua senha!** É um **Personal Access Token**  

### Como criar o Token (se precisar):
1. GitHub > Settings > Developer settings > Personal access tokens > Tokens (classic)
2. Generate new token > Marcar **repo** > Generate
3. Copie o token e use como senha

---

## ⚙️ PASSO 4: Ativar GitHub Pages (SÓ UMA VEZ)

1. Acesse **https://github.com/SEU_USUARIO/controle-uber**
2. Clique em **Settings** (⚙️)
3. No menu esquerdo, clique em **Pages**
4. Em **Branch**, selecione: `main` e pasta `/ (root)`
5. Clique em **Save**

**Pronto!** O GitHub vai mostrar:
```
Your site is published at https://SEU_USUARIO.github.io/controle-uber/
```

---

## 🌐 PASSO 5: Acessar

Aguarde **1 a 3 minutos** e abra:
```
https://SEU_USUARIO.github.io/controle-uber/
```

**O app vai funcionar!** 🎉

---

## 🔄 COMO ATUALIZAR (Próximas versões)

Sempre que quiser atualizar o app:

```bash
# 1. Compilar novamente (já copia pra raiz)
npm run build

# 2. Enviar pro GitHub
git add -A
git commit -m "Atualização"
git push
```

O GitHub atualiza automaticamente em ~2 minutos!

---

## ❓ SE DER TELA BRANCA — Diagnóstico

**Problema:** Você acessa e vê só branco.

**Causa mais comum:** O `index.html` da raiz está desatualizado (ainda aponta para `/src/main.tsx` que não existe em produção).

**Solução:**
```bash
# Compilar de novo (já corrige)
npm run build
git add -A
git commit -m "Corrigindo index.html"
git push
```

**Segunda causa:** O GitHub ainda está processando. Aguarde 2-3 minutos e dê **Ctrl + F5** (hard refresh).

**Terceira causa:** Cache do navegador. Abra uma aba anônima/privada e teste.

---

## 📝 RESUMO (COMANDOS MÍNIMOS)

Só isso que você precisa executar:

```bash
# PRIMEIRA VEZ (instalar + compilar + enviar)
npm install
npm run build
git add -A
git commit -m "Controle Uber"
git push

# Depois no GitHub: Settings > Pages > main, /root, Save
# Aguardar 2 minutos

# ATUALIZAR DEPOIS (só isso)
npm run build
git add -A
git commit -m "Atualização"
git push
```

---

**📱 Dúvidas? Chama no WhatsApp: Luiz "FMG" Eduardo — (17) 98139-1882**
