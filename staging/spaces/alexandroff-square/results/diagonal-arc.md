---
name: The diagonal is an arc
status: lean
lean: TopologyByExample.AlexandroffSquare.isClosedEmbedding_diagonal
order: 2
---
## Statement

The map $t \mapsto (t, t)$ is a closed embedding of $[0, 1]$ into $X$.

## Proof

The preimage of a strip $[0, 1] \times U$ is $U$, that of the complement of the vertical line
through $x'$ is $[0, 1] \setminus \{x'\}$, and that of a punctured vertical line is empty. So the
map is continuous; it is injective, $[0, 1]$ is compact and $X$ is [Hausdorff](../t2.md), so it is a
closed embedding. $\blacksquare$
