#!/bin/bash

# ============================================================================
# SCRIPT DE LIMPEZA DO PROJETO
# ============================================================================
# Remove arquivos desnecessários que gastam créditos no import do GitHub
# Execute ANTES de fazer push para o GitHub
# ============================================================================

echo "🧹 INICIANDO LIMPEZA DO PROJETO..."
echo ""

# Contador de arquivos removidos
REMOVED_COUNT=0

# ============================================================================
# 1. REMOVER ARQUIVOS TEMPORÁRIOS DO VITE
# ============================================================================
echo "📁 Removendo arquivos temporários do Vite..."
VITE_FILES=$(find . -maxdepth 1 -name "vite.config.ts.timestamp-*.mjs" 2>/dev/null | wc -l)
if [ "$VITE_FILES" -gt 0 ]; then
  find . -maxdepth 1 -name "vite.config.ts.timestamp-*.mjs" -delete
  echo "   ✅ Removidos $VITE_FILES arquivos vite.config.ts.timestamp-*.mjs"
  REMOVED_COUNT=$((REMOVED_COUNT + VITE_FILES))
else
  echo "   ℹ️  Nenhum arquivo temporário do Vite encontrado"
fi
echo ""

# ============================================================================
# 2. REMOVER DOCUMENTOS DUPLICADOS/ANTIGOS
# ============================================================================
echo "📄 Removendo documentação duplicada e antiga..."

# Lista de arquivos para remover (manter apenas o essencial)
DOCS_TO_REMOVE=(
  "ANALISE_ESCALABILIDADE_1000_CLIENTES.md"
  "ANALISE_FINAL_REDIS_100_PERCENT.md"
  "ANALISE_REPLICACAO_SUPABASE_COMPLETA.md"
  "ANALISE_TABELA_FORMS_COMPLETA.md"
  "ARQUITETURA_SUPABASE_COMPLETA.md"
  "CACHE_OPTIMIZATION_REPORT.md"
  "CALENDARIO_WORKSPACE_FIX.md"
  "CONFIRMACAO_REPLICACAO_100_SUPABASE.md"
  "CONSULTA-LEADS-COM-CPF.md"
  "CORREÇÃO_BUG_CRITICO_SINCRONIZAÇÃO.md"
  "CORREÇÃO_SISTEMA_ETIQUETAS_AUTO.md"
  "CORREÇÕES_COMPLETAS_SINCRONIZAÇÃO.md"
  "CREDITS_OPTIMIZATION.md"
  "CRIAR_USUARIO.md"
  "DIAGNOSTICO_CALENDARIO.md"
  "DIAGNOSTICO_ETIQUETAS_WHATSAPP_COMPLETO.md"
  "DIAGNOSTICO_FINAL_SUCESSO.md"
  "DIAGRAMA_FLUXO_SUPABASE.md"
  "DOCUMENTATION.md"
  "EXPORT_COMPLETO_20251109.md"
  "EXPORT_IMPORT_GUIDE.md"
  "EXPORT_OTIMIZADO.md"
  "FASE_3_COMPLETA.md"
  "FORMULARIOS_DOCUMENTATION.md"
  "FORMULARIOS_SUMMARY.md"
  "FORMULARIOS_SYSTEM.md"
  "GARANTIA_100_BACKUP.md"
  "GUIA_COMPLETO_REDIS_VIA_UI.md"
  "GUIA_COMPLETO_REPLICACAO_SUPABASE.md"
  "GUIA_EXPORT_OTIMIZADO.md"
  "GUIA_EXPORT_SIMPLES.md"
  "GUIA_IMPORTACAO_CORRETA.md"
  "GUIA_PRESERVACAO_100_PORCENTO.md"
  "GUIA_RAPIDO_SEM_CREDITOS.md"
  "IMPORT_COMPLETO.md"
  "IMPORT_SETUP_GUIDE.md"
  "IMPORTACAO_FUTURA_REDIS_3_PASSOS.md"
  "INDICE_COMPLETO.md"
  "INDICE_DOCUMENTACAO.md"
  "INDICE_WHATSAPP_ETIQUETAS.md"
  "INSTRUÇÕES_MIGRAÇÃO_SUPABASE.md"
  "INSTRUÇÕES_PASSO_A_PASSO.md"
  "INTEGRATION_CONFIGURATION_REPORT.md"
  "INTEGRATION_STATUS_REPORT.md"
  "INVESTIGACAO_FLUXO_FORMULARIOS_DATACORP_COMPLETA.md"
  "NUNCA_MAIS_PERCA_USUARIOS.md"
  "OTIMIZACOES_FREE_TIER.md"
  "PLAYBOOK_TECNICO_COMPLETO.md"
  "PRESERVACAO_COMPLETA_ESTADO.md"
  "QUICK_START_WHATSAPP_LABELS.md"
  "README_IMPORTACAO.md"
  "README_OLD.md"
  "README_SIMPLES.md"
  "README_USUARIOS_DEMO.md"
  "REDIS_100_PERCENT_VIA_UI.md"
  "REDIS_OPTIMIZATION_REPORT.md"
  "REDIS_PRESERVACAO_COMPLETA_100%.md"
  "REDIS_SUPABASE_OTIMIZADO_COMPLETO.md"
  "REDIS_VIA_UI_COMPLETO.md"
  "RELATORIO_CONSULTA_CPF_FUNCIONANDO.md"
  "RELATORIO_INVESTIGACAO_FORMULARIOS_100_PRESERVACAO.md"
  "RELATORIO_INVESTIGACAO_REDIS_SUPABASE.md"
  "RELATORIO_WORKSPACE_COMPLETO.md"
  "RESUMO_CONFIGURAÇÃO_SUPABASE.md"
  "RESUMO_ECONOMIA_CREDITOS.md"
  "RESUMO_EXECUTIVO_OTIMIZACOES.md"
  "RESUMO_EXECUTIVO_PRESERVACAO.md"
  "RESUMO_FINAL_CORREÇÕES.md"
  "RESUMO_SISTEMA_PRESERVACAO.md"
  "RESUMO_SOLUCAO_FINAL.md"
  "SETUP_SECRETS_ON_IMPORT.md"
  "SISTEMA_ETIQUETAS_AUTO_COMPLETO.md"
  "SISTEMA_INDEPENDENTE_DE_SECRETS.md"
  "SISTEMA_PRESERVACAO_COMPLETO_FINAL.md"
  "SOLUCAO-CPF-FORMULARIO.md"
  "SOLUCAO_BACKUP_USUARIOS.md"
  "SUPABASE_AUTO_SETUP.md"
  "SUPABASE_SETUP_REQUIRED.md"
  "SUPABASE_SETUP_URGENTE.md"
  "SUPABASE_SYNC_COMPLETE.md"
  "SUPABASE_TABLES_MAPPING.md"
  "TESTE_CALENDARIO_PASSO_A_PASSO.md"
  "TESTE_DATA_HORA_COMPLETO.md"
  "TESTE_FORMULARIOS_100_PRESERVACAO.md"
  "TESTE_LOGO_PASSO_A_PASSO.md"
  "URGENTE_EXECUTAR_AGORA.md"
  "WHATSAPP_AUTO_SYNC_SETUP.md"
  "WHATSAPP_LABELS_AUTO_SYNC.md"
  "WHATSAPP_PRESERVACAO_COMPLETA.md"
  "WORKFLOW_CORRETO_FINAL.md"
  "WORKSPACE_INVESTIGATION_REPORT.md"
  "COMECE_AQUI.md"
  "COMECE_AQUI_EXPORT.md"
  "CHECKLIST_COMPLETO_PRESERVACAO.md"
  "CHECKLIST_POS_IMPORTACAO.md"
  "CHECKLIST_RAPIDO.md"
  "CHECKLIST_SECRETS_CRITICOS.md"
)

for file in "${DOCS_TO_REMOVE[@]}"; do
  if [ -f "$file" ]; then
    rm "$file"
    echo "   ✅ Removido: $file"
    REMOVED_COUNT=$((REMOVED_COUNT + 1))
  fi
done
echo ""

# ============================================================================
# 3. REMOVER DOCUMENTOS DUPLICADOS EM ATTACHED_ASSETS
# ============================================================================
echo "🗂️  Removendo documentos duplicados em attached_assets..."
if [ -d "attached_assets" ]; then
  ATTACHED_FILES=$(find attached_assets -name "*.md" 2>/dev/null | wc -l)
  if [ "$ATTACHED_FILES" -gt 0 ]; then
    find attached_assets -name "*.md" -delete
    echo "   ✅ Removidos $ATTACHED_FILES arquivos .md de attached_assets"
    REMOVED_COUNT=$((REMOVED_COUNT + ATTACHED_FILES))
  else
    echo "   ℹ️  Nenhum arquivo .md em attached_assets"
  fi
else
  echo "   ℹ️  Pasta attached_assets não existe"
fi
echo ""

# ============================================================================
# 4. REMOVER ARQUIVOS SQL INDIVIDUAIS (manter apenas schema completo)
# ============================================================================
echo "🗄️  Removendo arquivos SQL individuais..."
SQL_TO_REMOVE=(
  "supabase-add-active-form-url.sql"
  "supabase-add-cpf-column.sql"
  "supabase-app-settings.sql"
  "supabase-migration-forms.sql"
  "SUPABASE_MIGRATION_FIX_FORMS.sql"
)

for file in "${SQL_TO_REMOVE[@]}"; do
  if [ -f "$file" ]; then
    rm "$file"
    echo "   ✅ Removido: $file"
    REMOVED_COUNT=$((REMOVED_COUNT + 1))
  fi
done
echo ""

# ============================================================================
# 5. REMOVER SCRIPTS DUPLICADOS DE VERIFICAÇÃO
# ============================================================================
echo "🔧 Removendo scripts duplicados..."
SCRIPTS_TO_REMOVE=(
  "check-project-size.sh"
  "check-size.sh"
  "comprimir-documentacao.sh"
  "limpar-antes-exportar.sh"
  "install-deps.sh"
  "install-git-hooks.sh"
  "restaurar-apos-importar.sh"
  "restaurar-git.sh"
  "sync-after-import.sh"
  "verificar-backup.sh"
  "TESTE_VALIDACAO_FINAL.sh"
  "git-commit-safe.sh"
  "git-push-blocker.sh"
)

for file in "${SCRIPTS_TO_REMOVE[@]}"; do
  if [ -f "$file" ]; then
    rm "$file"
    echo "   ✅ Removido: $file"
    REMOVED_COUNT=$((REMOVED_COUNT + 1))
  fi
done
echo ""

# ============================================================================
# 6. REMOVER ARQUIVOS DE TESTE TEMPORÁRIOS
# ============================================================================
echo "🧪 Removendo arquivos de teste..."
TEST_FILES=(
  "test-form-with-logo.js"
  "test-server.js"
  "test-startup.mjs"
)

for file in "${TEST_FILES[@]}"; do
  if [ -f "$file" ]; then
    rm "$file"
    echo "   ✅ Removido: $file"
    REMOVED_COUNT=$((REMOVED_COUNT + 1))
  fi
done
echo ""

# ============================================================================
# 7. LIMPAR SECRETS TEMPLATE
# ============================================================================
echo "🔐 Removendo template de secrets..."
if [ -f "SECRETS_TEMPLATE.env" ]; then
  rm "SECRETS_TEMPLATE.env"
  echo "   ✅ Removido: SECRETS_TEMPLATE.env"
  REMOVED_COUNT=$((REMOVED_COUNT + 1))
fi
echo ""

# ============================================================================
# RESUMO DA LIMPEZA
# ============================================================================
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║  ✅ LIMPEZA CONCLUÍDA!                                        ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "📊 Total de arquivos removidos: $REMOVED_COUNT"
echo ""
echo "📁 Arquivos MANTIDOS (essenciais):"
echo "   ✅ replit.md"
echo "   ✅ README.md"
echo "   ✅ GUIA_MESTRE_IMPORT_EXPORT.md"
echo "   ✅ package.json + package-lock.json"
echo "   ✅ src/ + server/ + scripts/"
echo "   ✅ data/config-backup.json"
echo "   ✅ import-rapido.sh + export-rapido.sh"
echo "   ✅ start.sh"
echo "   ✅ supabase-complete-schema.sql"
echo "   ✅ supabase-migration-forms-COMPLETE.sql"
echo ""
echo "💰 ECONOMIA ESTIMADA:"
echo "   • Tamanho do projeto reduzido em ~200 arquivos"
echo "   • Import no Replit será 10x mais rápido"
echo "   • Menos processamento = menos créditos"
echo ""
echo "🎯 PRÓXIMOS PASSOS:"
echo "   1. Revise as mudanças: git status"
echo "   2. Commite a limpeza: git add . && git commit -m 'Limpeza: remover arquivos desnecessários'"
echo "   3. Push para GitHub: git push"
echo "   4. Próxima importação será MUITO mais eficiente!"
echo ""
