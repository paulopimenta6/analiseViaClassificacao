# Classificação de flores com k-NN em R

Este foi meu primeiro projeto de classificação em R. A pergunta é simples: **dadas quatro medidas de uma flor, conseguimos prever sua espécie?** O script usa as 150 flores da base `iris`, que já vem com o R. Cada linha contém o comprimento e a largura da sépala e da pétala, em centímetros, e a espécie observada: *setosa*, *versicolor* ou *virginica*.

## Como executar

Você precisa do R e do pacote `class`, que acompanha as instalações usuais do R. Se o R informar que o pacote está ausente, execute `install.packages("class")` uma vez no console do R.

**No RStudio**, abra `analiseViaClassificacao.Rproj`, abra `analiseViaClassificacao.R` e clique em **Source**. As primeiras dez linhas da base, a matriz de confusão e a acurácia aparecem no console. O gráfico aparece na aba **Plots**.

**No terminal**, abra a pasta do projeto e execute:

```sh
Rscript --vanilla analiseViaClassificacao.R
```

O comando imprime os mesmos resultados e gera `Rplots.pdf` na pasta de execução.

## Como a classificação funciona

1. **Separar treino e teste.** Cada flor tem 60% de chance de ir para o treino e 40% de ir para o teste. Com a semente `999`, são 91 flores de treino e 59 de teste. As espécies do treino servem de referência. As do teste ficam reservadas para conferir as previsões.
2. **Colocar as medidas na mesma escala.** O k-NN compara distâncias. Uma medida com maior variação pode pesar mais nessa comparação. Para cada coluna, o script calcula `(valor − mínimo do treino) / (máximo do treino − mínimo do treino)`. Assim, as medidas do treino ficam entre 0 e 1. Uma medida do teste que ultrapasse os limites do treino pode ficar fora desse intervalo.
3. **Consultar os vizinhos.** Para cada flor de teste, `class::knn()` mede a distância euclidiana até as flores de treino usando as quatro medidas normalizadas. Com `k = 3`, a espécie mais votada entre os vizinhos vence. Por exemplo, se dois vizinhos são *versicolor* e um é *virginica*, a previsão é *versicolor*.

## Como ler o resultado

Na matriz de confusão, escolha uma **linha** para ver a espécie observada e siga pelas **colunas** para ver o que o modelo previu. A diagonal conta os acertos.

| Observada ↓ / Prevista → | setosa | versicolor | virginica |
| --- | ---: | ---: | ---: |
| setosa | 19 | 0 | 0 |
| versicolor | 0 | 20 | 0 |
| virginica | 0 | 3 | 17 |

Das 20 flores *virginica* no teste, 17 foram classificadas corretamente e 3 foram classificadas como *versicolor*. Somando a diagonal, temos **56 acertos em 59 flores (94,9%)**. Essa acurácia descreve a divisão obtida com a semente `999`. Outra divisão pode produzir outro resultado.

No gráfico, cada ponto representa uma flor de teste e a cor indica a espécie **prevista**. O eixo horizontal mostra o comprimento da sépala e o vertical mostra a largura, ambos em centímetros. Duas flores próximas no gráfico podem receber previsões diferentes porque o modelo também usa as duas medidas da pétala.

## Licença

O código deste projeto está disponível sob a [licença MIT](LICENSE).
