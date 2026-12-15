---
name: CW complexes are submetrizable
kind: implication
hypotheses: [cw-complex]
conclusion: submetrizable
status: lean
lean: TopologyByExample.cw_submetrizable
---
## Statement

Every [CW complex](../properties/cw-complex.md) is [submetrizable](../properties/submetrizable.md): its topology is finer than a metrizable topology.

## Proof

A CW complex admits a continuous injection into a normed space of bounded families indexed by the cells; pulling back the norm metric gives a metrizable topology coarser than that of the complex. The injection is the limit of maps built by recursion on dimension, each map agreeing with the previous one outside the open cells of the new dimension and sending a point of an open $n$-cell, given in polar form $\|v\| \cdot u$ for a characteristic map $\Phi$, to $\|v\|$ times the previous map at $\Phi(u)$ plus $(1 - \|v\|)$ times a vector recording the cell and the point $v$. The maps are eventually constant on each closed cell, so the limit is defined, it is continuous because the complex has the weak topology, and it is injective because the new term determines the cell and $v$. $\blacksquare$
