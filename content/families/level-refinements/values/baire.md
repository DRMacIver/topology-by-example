---
property: baire
value: true
status: lean
lean: TopologyByExample.LevelRefinement.Beta.baire
---
Let $U$ be nonempty and open, and let $(W_n)$ be a sequence of dense
open sets in $X_h$. Any principal point of $U$ lies in every $W_n$,
since it is [isolated](../results/isolated.md). Otherwise $U$ is an
open subspace of the [Baire remainder](../results/remainder-baire.md),
so it is Baire. Each $W_n\cap U$ is open and dense there because $U$
is open in $X_h$. The intersection of these traces is nonempty. $\blacksquare$
