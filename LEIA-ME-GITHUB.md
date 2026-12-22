# Gerar os apps Android pelo GitHub (usando celular)

Este pacote inclui as duas versões do jogo e um workflow que compila as duas no GitHub Actions.

## Enviar para o GitHub
1. Extraia o ZIP no celular.
2. Abra o repositório GitHub onde deseja guardar o projeto (ou crie um repositório novo).
3. Envie **todo o conteúdo** desta pasta para a raiz do repositório. A pasta `.github` precisa ficar na raiz e manter o ponto no começo.
4. Faça o commit das alterações.

## Iniciar a compilação
1. No GitHub, abra o repositório e toque em **Actions**.
2. Se aparecer, confirme **I understand my workflows, go ahead and enable them**.
3. Abra **Gerar APK e AAB - A Casa Sombria**.
4. Toque em **Run workflow** e confirme em **Run workflow**.
5. Aguarde os dois trabalhos terminarem. O GitHub executa um para a versão oficial e outro para a demo.
6. Abra a execução concluída e procure **Artifacts**. Baixe `casa-sombria-oficial-android` e `casa-sombria-demo-android`.
7. Dentro de cada pacote haverá um APK de teste e um AAB de versão.

## Importante sobre publicação na Play Store
O APK gerado é de depuração (debug), indicado para instalar e testar. O AAB gerado pela tarefa `bundleRelease` ainda não está assinado com uma chave de publicação. Portanto, **não envie esse AAB diretamente à Play Store**. Para publicar, será necessário criar e guardar uma chave de assinatura privada e configurar a assinatura segura no GitHub Actions. Nunca coloque a chave ou senhas dentro dos arquivos do repositório.

## Identificadores dos aplicativos
- Oficial: `com.playlord.casasombria`
- Demo: `com.playlord.casasombria.demo`
