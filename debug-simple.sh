#!/bin/bash

echo "🔧 Diagnóstico completo e teste de debug"

# 1. Limpa tudo
echo "1. Limpando processos..."
pkill -f "azure-functions" 2>/dev/null || true
pkill -f "func" 2>/dev/null || true  
pkill -f "java.*jdwp" 2>/dev/null || true
sleep 3

# 2. Compila
echo "2. Compilando projeto..."
mvn clean package -q

# 3. Testa porta livre
echo "3. Testando portas disponíveis..."
for port in 5005 5006 5007 8000; do
    if ! ss -tln | grep -q ":$port "; then
        echo "   ✅ Porta $port está livre"
        DEBUG_PORT=$port
        break
    else
        echo "   ❌ Porta $port ocupada"
    fi
done

if [ -z "$DEBUG_PORT" ]; then
    echo "❌ Nenhuma porta disponível"
    exit 1
fi

echo "4. Usando porta $DEBUG_PORT para debug"

# 4. Inicia debug com configuração mínima
echo "5. Iniciando debug..."
cd target/azure-functions/azure-function-java-*

echo "   📍 Diretório: $(pwd)"
echo "   🐛 Debug na porta: $DEBUG_PORT"
echo "   🌐 Endpoint: http://localhost:7071/api/Hello"
echo ""
echo "   Para conectar o VS Code:"
echo "   1. Ctrl+Shift+D"
echo "   2. Selecione 'Attach to Java Functions (Port $DEBUG_PORT)'"
echo "   3. Se não existir, crie uma nova configuração"
echo "   4. Pressione F5"
echo ""

# Executa func diretamente com debug
export JAVA_OPTS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=127.0.0.1:$DEBUG_PORT"

func start --verbose