---
name: "Separating closed sets while covering a prescribed subspace"
kind: general
concerns: {properties: [normal, ultranormal]}
status: lean
lean: TopologyByExample.UltranormalSpace.separate_cover
---
## Statement

Let $X$ be [normal](../properties/normal.md), $F$ a closed [ultranormal](../properties/ultranormal.md)
subspace, and $A,B$ disjoint closed subsets of $X$.
Then $A,B$ have open neighbourhoods $U,V$ respectively with
disjoint closures and $F\subseteq U\cup V$.

## Proof

Separate $A\cap F$ from $B\cap F$ by a clopen partition of $F$.
Adjoin each part to the corresponding closed set. The enlarged
sets $C,D$ are disjoint and closed in $X$ because $F$ is closed.
Normality gives an open $U\supseteq C$ whose closure misses $D$.
Apply normality again to obtain an open $V\supseteq D$ whose closure
misses $\overline U$. $\blacksquare$
