#!/bin/bash

# sudo chown -R runner:runner /home/runner/.credentials /home/runner/.runner /home/runner/.settings 2>/dev/null || true
# chmod 777 -R /home/runner/.credentials /home/runner/.runner /home/runner/.settings 2>/dev/null || true

if [ ! -f ".config/.credentials" ] && [ ! -f ".config/.credentials_rsaparams" ] && [ ! -f ".config/.runner" ]; then
    # Create the runner and start the configuration experience
    echo "Registrando o runner..."

    # Verifica se variáveis necessárias existem
    if [ -z "$URL" ] || [ -z "$TOKEN" ] || [ -z "$NAME" ] || [ -z "$LABELS" ]; then
        echo "Erro: Variável URL, TOKEN, NAME ou LABELS não definidas"
        exit 1
    fi

    ./config.sh --url "$URL" --token "$TOKEN" --name "$NAME" --labels "$LABELS" --unattended --replace

    sudo chown -R runner:runner .config
    cp -r .credentials .credentials_rsaparams .runner .config/

elif [ ! -f ".credentials" ] && [ ! -f ".credentials_rsaparams" ] && [ ! -f ".runner" ]; then
    echo "Reconfigurando o runner..."
    sudo chown -R runner:runner .config
    cp .config/.credentials .config/.credentials_rsaparams .config/.runner .
fi

if [ $? -ne 0 ]; then
    echo "Erro ao configurar o runner"
    exit 1
fi

echo "Iniciando o runner..."
./run.sh
