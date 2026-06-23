# 📖 Manual do Usuário — Controle Uber v3.5.0

> **Guia completo para usar o aplicativo no celular, passo a passo.**

---

## 🚀 Primeiro Acesso

1. Abra o app no navegador do celular
2. Toque em **"Criar Conta"** (ou "Entrar sem cadastro" para testar)
3. Adicione quem vai dirigir — escolha um emoji e digite o nome
4. Pronto! 🎉

---

## 🏠 Tela Início (Dashboard)

### Números que você vê:
- **💰 Ganho** — Total recebido no período
- **📊 Rentabilidade** — Ganho por km rodado
- **💵 Lucro** — Ganho menos combustível e despesas
- **⏰ Horas** — Tempo efetivo de trabalho

### As carinhas:
| 😟 Ruim | 😐 Regular | 😊 Bom | 🤩 Ótimo |
|---------|-----------|--------|----------|
| Abaixo R$ 1,50/km | R$ 1,50-1,80/km | R$ 1,80-2,00/km | Acima R$ 2,00/km |

### 🔍 Filtro por Motorista
Toque no nome de uma pessoa para ver apenas os dados dela.

### 📊 Repetir Último Dia
Botão que copia automaticamente os dados do dia anterior (combustível, média, etc.).

---

## ⏱️ Cronômetro de Jornada

### Como funciona:
1. **Toque em "Iniciar Jornada"** quando sair de casa
2. O cronômetro começa a contar
3. Se precisar parar (almoço, café, etc.):
   - Toque em **"Pausar"**
   - Escolha o motivo (Almoço, Café, Descanso, etc.)
   - Quando voltar, toque em **"Retomar"**
4. Ao final do dia, toque em **"Finalizar"**
5. Os horários e pausas vão **automaticamente** para o registro

### 💪 O timer NÃO perde dados
- Salva em **IndexedDB** (mais robusto que localStorage)
- Sobrevive se você fechar o navegador e abrir de novo
- Sobrevive se o celular entrar em sleep por horas
- Calcula tudo com timestamps absolutos (não acumula)

---

## ➕ Registrar Dia

### Passo 1 — Básico
- Quem dirigiu? → Toque no nome
- Quanto ganhou? → Digite o valor do Uber
- Horário → Início e fim

### Passo 2 — Km e Combustível
- Km início e Km fim
- Preço do litro e Média do carro (km/l)
- **Dica:** Use os botões rápidos de combustível para preencher num toque!

### Passo 3 — Extras
- **Pausas** → Almoço, café, descanso
- **Despesas** → Lavagem, pedágio, manutenção (use os botões rápidos!)
- **Observações** → Como foi o dia
- **Prévia** → Veja o resultado antes de salvar

### 💡 Atalho "Copiar de Ontem"
Toque no botão azul para copiar automaticamente o preço da gasolina e a média do carro do último registro.

---

## 📋 Histórico

Veja todos os dias registrados:
- **Filtre** por pessoa
- **Edite** um registro (ícone ✏️)
- **Apague** registros (ícone 🗑️ — pede confirmação)

---

## 💬 Chat IA

Um assistente inteligente que conhece seus dados! Toque em uma das perguntas sugeridas ou digite sua dúvida. Funciona **sem internet** (respostas locais) ou **com internet** (respostas avançadas via Gemini).

---

## 🏆 Ranking e Conquistas

- Compare seus resultados com outros motoristas
- Veja quem lidera em cada categoria
- Desbloqueie conquistas e suba de nível!

---

## 🎯 Metas

Crie objetivos como "Ganhar R$ 3000 este mês" e acompanhe o progresso na barra de porcentagem.

---

## 📅 Calendário

Veja seus dias de trabalho visualizados num calendário com cores de rentabilidade.

---

## 👥 Comunidade

Compare seus números com outros motoristas. Se o Firebase estiver configurado, veja dados reais.

---

## ⚙️ Configurações

- Adicionar/editar motoristas
- Configurar cidade
- Ativar notificações
- Gerar relatórios em PDF
- Copiar resumo mensal
- Sair da conta

---

## 💾 Backup e Restauração

1. **Backup**: Botão "Fazer Backup Completo (.json)" salva todos os seus dados num arquivo
2. **Restaurar**: Botão "Restaurar de um Backup" importa um arquivo JSON anterior
3. **Excel**: Botão "Baixar Planilha" gera um CSV que abre no Excel/Google Sheets

---

## ❓ Perguntas Frequentes

**O cronômetro perde dados?**
> Não! Ele salva em IndexedDB e usa timestamps absolutos. Mesmo se você fechar e abrir o app depois de horas, o tempo está correto.

**Posso usar sem internet?**
> Sim! Todo o app funciona offline. A nuvem (Firebase) é opcional.

**Como sei a média do meu carro?**
> Carros populares: 10-14 km/l com gasolina. Pesquise o modelo na internet.

**A IA funciona offline?**
> Sim! O Chat IA tem respostas locais baseadas nos seus dados. Se configurar o Gemini API, as respostas ficam ainda melhores.

---

**Feito com 💜 por Luiz "FMG" Eduardo — (17) 98139-1882**
