---
name: 'Every subset is a $G_\delta$ for discrete fibres'
order: 13
when: [discrete-fibre]
status: lean
lean: TopologyByExample.SplitSequences.Data.all_gdelta
---
## Statement

If $F$ is discrete, every subset of the fan is a $G_\delta$.

## Proof

Given a subset $A$, let $U_n$ be the union of $A$ and all
cells of level at least $n$. This set contains the corresponding
tails at all special points of $A$, and its trace on each discrete
cell is open. Thus $U_n$ is open. Each point of the complement of
$A$ is absent from some $U_n$, so $A=\bigcap_n U_n$. $\blacksquare$
