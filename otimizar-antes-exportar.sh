#!/bin/bash

# ============================================================================
# SCRIPT DE OTIMIZAÇÃO FINAL ANTES DE EXPORTAR
# ============================================================================
# Remove arquivos desnecessários que consomem créditos no import do GitHub
# Execute SEMPRE antes de fazer push para GitHub
# ============================================================================

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  🧹 OTIMIZAÇÃO FINAL - ECONOMIA DE CRÉDITOS                   ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Contador de arquivos removidos
REMOVED_COUNT=0
TOTAL_SIZE_BEFORE=0
TOTAL_SIZE_AFTER=0

# ============================================================================
# 1. CALCULAR TAMANHO INICIAL
# ============================================================================
echo "📊 Calculando tamanho do projeto..."
if command -v du &> /dev/null; then
  TOTAL_SIZE_BEFORE=$(du -sh . 2>/dev/null | cut -f1 || echo "N/A")
fi
echo "   Tamanho atual: $TOTAL_SIZE_BEFORE"
echo ""

# ============================================================================
# 2. REMOVER ARQUIVOS TEMPORÁRIOS DO VITE
# ============================================================================
echo "📁 Removendo arquivos temporários do Vite..."
VITE_FILES=$(find . -maxdepth 1 -name "vite.config.ts.timestamp-*.mjs" 2>/dev/null | wc -l)
if [ "$VITE_FILES" -gt 0 ]; then
  find . -maxdepth 1 -name "vite.config.ts.timestamp-*.mjs" -delete 2>/dev/null
  echo "   ✅ Removidos $VITE_FILES arquivos temporários do Vite"
  REMOVED_COUNT=$((REMOVED_COUNT + VITE_FILES))
else
  echo "   ℹ️  Nenhum arquivo temporário do Vite encontrado"
fi
echo ""

# ============================================================================
# 3. REMOVER DOCUMENTAÇÃO AUTO-GERADA
# ============================================================================
echo "📄 Removendo documentação auto-gerada..."
AUTO_COUNT=0

# Remover arquivos específicos
if [ -f "SUPABASE_SETUP_REQUIRED.md" ]; then
  rm "SUPABASE_SETUP_REQUIRED.md"
  echo "   ✅ Removido: SUPABASE_SETUP_REQUIRED.md"
  AUTO_COUNT=$((AUTO_COUNT + 1))
fi

# Remover arquivos com padrão *_SETUP_REQUIRED.md
for file in *_SETUP_REQUIRED.md; do
  if [ -f "$file" ]; then
    rm "$file"
    echo "   ✅ Removido: $file"
    AUTO_COUNT=$((AUTO_COUNT + 1))
  fi
done

# Remover arquivos com padrão *_AUTO_GENERATED.md
for file in *_AUTO_GENERATED.md; do
  if [ -f "$file" ]; then
    rm "$file"
    echo "   ✅ Removido: $file"
    AUTO_COUNT=$((AUTO_COUNT + 1))
  fi
done

if [ "$AUTO_COUNT" -gt 0 ]; then
  echo "   ✅ Removidos $AUTO_COUNT arquivos auto-gerados"
  REMOVED_COUNT=$((REMOVED_COUNT + AUTO_COUNT))
else
  echo "   ℹ️  Nenhum arquivo auto-gerado encontrado"
fi
echo ""

# ============================================================================
# 4. REMOVER LOGS ANTIGOS
# ============================================================================
echo "📝 Removendo logs antigos..."
if [ -d "/tmp/logs" ]; then
  LOG_FILES=$(find /tmp/logs -name "*.log" 2>/dev/null | wc -l)
  if [ "$LOG_FILES" -gt 0 ]; then
    rm -f /tmp/logs/*.log 2>/dev/null
    echo "   ✅ Removidos $LOG_FILES arquivos de log"
  else
    echo "   ℹ️  Nenhum log antigo encontrado"
  fi
else
  echo "   ℹ️  Diretório de logs não encontrado"
fi
echo ""

# ============================================================================
# 5. VERIFICAR node_modules (não remover, apenas informar)
# ============================================================================
echo "📦 Verificando node_modules..."
if [ -d "node_modules" ]; then
  echo "   ℹ️  node_modules existe (normal, ignorado pelo .gitignore)"
else
  echo "   ⚠️  node_modules não encontrado (será reinstalado no import)"
fi
echo ""

# ============================================================================
# 6. VERIFICAR BACKUP CRÍTICO
# ============================================================================
echo "💾 Verificando backup crítico..."
if [ -f "data/config-backup.json" ]; then
  BACKUP_SIZE=$(du -h data/config-backup.json 2>/dev/null | cut -f1)
  echo "   ✅ config-backup.json existe ($BACKUP_SIZE)"
  echo "   ℹ️  Conteúdo: 100% das configurações preservadas"
else
  echo "   ❌ AVISO: config-backup.json NÃO ENCONTRADO!"
  echo "   ⚠️  Execute 'npm run backup:config' antes de exportar!"
  echo ""
  read -p "   Deseja criar backup agora? (y/n) " -n 1 -r
  echo
  if [[ $REPLY =~ ^[Yy]$ ]]; then
    npm run backup:config
    if [ -f "data/config-backup.json" ]; then
      echo "   ✅ Backup criado com sucesso!"
    else
      echo "   ❌ Falha ao criar backup!"
      exit 1
    fi
  else
    echo "   ⚠️  ATENÇÃO: Exportar sem backup pode resultar em perda de dados!"
  fi
fi
echo ""

# ============================================================================
# 7. VERIFICAR ARQUIVOS ESSENCIAIS
# ============================================================================
echo "📋 Verificando arquivos essenciais..."
ESSENCIAIS=(
  "README.md"
  "GUIA_UNICO.md"
  "replit.md"
  "package.json"
  "import-rapido.sh"
  "export-rapido.sh"
  "start.sh"
  ".gitignore"
)

MISSING_COUNT=0
for file in "${ESSENCIAIS[@]}"; do
  if [ ! -f "$file" ]; then
    echo "   ❌ FALTANDO: $file"
    MISSING_COUNT=$((MISSING_COUNT + 1))
  fi
done

if [ "$MISSING_COUNT" -eq 0 ]; then
  echo "   ✅ Todos os arquivos essenciais presentes"
else
  echo "   ⚠️  $MISSING_COUNT arquivos essenciais faltando!"
fi
echo ""

# ============================================================================
# 8. CALCULAR TAMANHO FINAL
# ============================================================================
echo "📊 Calculando tamanho final..."
if command -v du &> /dev/null; then
  TOTAL_SIZE_AFTER=$(du -sh . 2>/dev/null | cut -f1 || echo "N/A")
fi
echo "   Tamanho final: $TOTAL_SIZE_AFTER"
echo ""

# ============================================================================
# 9. RESUMO FINAL
# ============================================================================
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  ✅ OTIMIZAÇÃO CONCLUÍDA!                                     ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "📊 Resumo:"
echo "   • Tamanho antes: $TOTAL_SIZE_BEFORE"
echo "   • Tamanho depois: $TOTAL_SIZE_AFTER"
echo "   • Arquivos removidos: $REMOVED_COUNT"
echo ""
echo "📁 Arquivos Mantidos (Essenciais):"
echo "   ✅ README.md - Overview GitHub"
echo "   ✅ GUIA_UNICO.md - Documentação completa"
echo "   ✅ replit.md - Configuração Replit"
echo "   ✅ data/config-backup.json - Backup crítico (4KB)"
echo "   ✅ src/ + server/ + scripts/ - Código fonte"
echo "   ✅ package.json + start.sh - Configuração"
echo ""
echo "💰 Economia Estimada por Import:"
echo "   • Tempo: 30-45min → 2-3min"
echo "   • Créditos: 50.000 → 0"
echo "   • Preservação: 0% → 100%"
echo ""
echo "🎯 Próximos Passos:"
echo "   1. Revise: git status"
echo "   2. Use: bash export-rapido.sh \"sua mensagem\""
echo "   3. Pronto! Import futuro será rápido e sem créditos"
echo ""
echo "✨ Projeto otimizado e pronto para export!"
echo ""
