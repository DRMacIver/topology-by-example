---
name: The vertical lines are arcs
status: lean
lean: TopologyByExample.AlexandroffSquare.isClosedEmbedding_vertical
order: 1
---
## Statement

For each $x \in [0, 1]$, the map $t \mapsto (x, t)$ is a closed embedding of $[0, 1]$ into $X$.

## Proof

It suffices to check that the preimages of the generating sets are open. The preimage of a strip
$[0, 1] \times U$ is $U$. The preimage of the complement of the vertical line through $x'$ is empty
if $x' = x$ and everything otherwise. The preimage of the punctured vertical line through $x'$ is
$[0, 1] \setminus \{x\}$ if $x' = x$ and empty otherwise. So the map is continuous; it is injective,
$[0, 1]$ is compact and $X$ is [Hausdorff](../t2.md), so it is a closed embedding.
$\blacksquare$
