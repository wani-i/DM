install.packages("arules")
install.packages("arulesViz")

data("Groceries")
summary(Groceries)

frequent_items <- apriori(Groceries, parameter = list(supp = 0.01, target = "frequent itemsets"))
inspect(head(frequent_items))

rules <- apriori(Groceries, parameter = list(supp = 0.01, conf = 0.5))
inspect(head(rules))

frequent_items <- eclat(Groceries,
                        parameter = list(support = 0.01))
inspect(head(frequent_items))
plot(rules, method = "scatterplot")
plot(rules, method = "graph", engine = "htmlwidget")
plot(rules, method = "grouped")
rules_lift <- sort(rules, by = "lift", decreasing = TRUE)
plot(rules_lift[1:20], method = "graph", engine =
       "htmlwidget")