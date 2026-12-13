---
name: Shrinking spaces are normal
kind: implication
hypotheses: [shrinking]
conclusion: normal
status: lean
lean: TopologyByExample.normal_of_shrinking
---
## Statement

Shrinking spaces are normal.

## Proof

Given disjoint closed sets $A,B$, shrink the cover $X\setminus A,X\setminus B$ to $U,V$ respectively. Then $X\setminus\overline U$ is an open neighbourhood of $A$ disjoint from $U$, which contains $B$ because $V$ misses $B$. $\blacksquare$
