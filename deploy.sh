#!/bin/bash
# ═══════════════════════════════════════════════════════════════
🚀 SCRIPT DE DEPLOY — Controle Uber
# ═══════════════════════════════════════════════════════════════
# Como usar:
#   bash deploy.sh
# ═══════════════════════════════════════════════════════════════

echo "📦 Compilando Controle Uber..."
npm run build

echo "✅ Build concluído!"

echo "📤 Enviando para o GitHub..."
git add -A
git commit -m "Deploy $(date +%d/%m/%Y)"
git push

echo ""
echo "🎉 Deploy concluído!"
echo "🌐 Acesse em: https://fmgluizeduardo.github.io/uber/"
echo "⏳ Aguarde 2 minutos para atualizar."
