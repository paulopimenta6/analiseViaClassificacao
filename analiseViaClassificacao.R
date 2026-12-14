data(iris)
print(head(iris, 10))

# Sortear o grupo de cada flor antes de calcular as escalas.
set.seed(999)
part <- sample(2, nrow(iris), replace = TRUE, prob = c(0.6, 0.4))
trainModel <- iris[part == 1, ]
testModel <- iris[part == 2, ]

# Aplicar a mesma escala do treino a cada medida nos dois grupos.
normalizeNumbers <- function(values, limits) {
    (values - limits[1]) / (limits[2] - limits[1])
}

measurements <- c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")
trainNormalized <- trainModel[measurements]
testNormalized <- testModel[measurements]

for (measure in measurements) {
  limits <- range(trainModel[[measure]])
  trainNormalized[[measure]] <- normalizeNumbers(trainModel[[measure]], limits)
  testNormalized[[measure]] <- normalizeNumbers(testModel[[measure]], limits)
}

# Prever a espécie com os três vizinhos mais próximos nas quatro medidas.
prediction <- class::knn(
  train = trainNormalized, test = testNormalized,
  cl = trainModel$Species, k = 3, prob = TRUE
)

confusion_matrix <- table(Observada = testModel$Species, Prevista = prediction)
print(confusion_matrix)
correct <- sum(diag(confusion_matrix))
total <- nrow(testModel)
percent <- formatC(100 * correct / total, format = "f", digits = 1, decimal.mark = ",")
cat(sprintf("Acurácia: %d de %d flores (%s%%)\n", correct, total, percent))

# Mostrar apenas as flores de teste, nas unidades originais.
cores <- c(setosa = "#0072B2", versicolor = "#D55E00", virginica = "#30936A")
plot(
  testModel$Sepal.Length, testModel$Sepal.Width,
  col = cores[as.character(prediction)], pch = 19,
  xlab = "Comprimento da sépala (cm)", ylab = "Largura da sépala (cm)",
  main = "Classificação das flores de teste"
)
legend("topright", title = "Espécie prevista", legend = names(cores),
       col = cores, pch = 19, bty = "n")
