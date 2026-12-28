---
name: A closed copy of the space of labels
status: lean
lean: TopologyByExample.JoinedGolomb.closedEmbedding_labels
order: 1
---
## Statement

The map $y\mapsto[1,y]$ is a closed embedding of $Y$ in $X$.

## Proof

The second condition on open sets makes this injection continuous.
Every open $U\subseteq Y$ is the inverse image of the open strip $S(U)$,
so the map is an embedding. Its image is closed as the inverse image of
$\{1\}$ under projection to the [Hausdorff](../../golomb-space/t2.md)
Golomb space. $\blacksquare$
