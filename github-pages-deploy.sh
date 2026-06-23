#!/bin/bash
# ═══════════════════════════════════════════════════════════════
# 🚀 DEPLOY AUTOMÁTICO PARA GITHUB PAGES
# ═══════════════════════════════════════════════════════════════
# Como usar:
#   1. Dê permissão: chmod +x github-pages-deploy.sh
#   2. Execute: bash github-pages-deploy.sh
# ═══════════════════════════════════════════════════════════════

echo "📦 Compilando o Controle Uber..."
npm run build

echo "📂 Copiando arquivos para a raiz (GitHub Pages)..."
cp dist/index.html index.html

echo "📁 Copiando para docs/ (caso use docs/)..."
mkdir -p docs
cp dist/index.html docs/index.html

echo "✅ Pronto! Faça commit e push para o GitHub."
echo ""
echo "📌 LEMBRE-SE:"
echo "   No GitHub, vá em Settings > Pages > Source:"
echo "   - Se usar branch main: pasta / (root)"
echo "   - Se usar branch gh-pages: pasta / (root)"
echo "   - O site será publicado em https://SEU_USUARIO.github.io/SEU_REPOSITORIO/"
echo ""
echo "📌 IMPORTANTE:"
echo "   Se você configurou o GitHub Pages com domínio customizado,"
echo "   crie também um arquivo CNAME com seu domínio."
