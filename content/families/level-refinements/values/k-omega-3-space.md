---
property: k-omega-3-space
value: true
when: [bounded-remainder]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.kOmega
---
Use the [compact sets $K_n$](../results/compact-stages.md), each
consisting of the free points and all principal points up to height $n$.
They are [Hausdorff](t2.md) and increase to $X_h$.

Suppose $A\cap K_n$ is closed in $K_n$ for every $n$. Then $A\cap R$
is closed in the [compact remainder](../results/compact-remainder.md),
since $R\subseteq K_0$. It is compact and thus closed also in the
ordinary topology of $\beta\mathbb N$.

Each principal point outside $A$ is [isolated](../results/isolated.md).
For a free point $p$ outside $A$, take an ordinary clopen neighbourhood
$C$ of $p$ disjoint from $A\cap R$. For each $n$ the set
$C\cap A\cap K_n$ is compact and consists only of isolated points, so
it is finite. Thus $C\cap A$ consists of principal points and meets
each level in a finite set. Its disjoint singleton neighbourhoods
make it small. Consequently $C\setminus A$ is refined open. This proves
that $A$ is closed, so these compact sets test closedness. $\blacksquare$
