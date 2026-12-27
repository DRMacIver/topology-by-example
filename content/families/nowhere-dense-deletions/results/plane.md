---
name: 'Countable dense homogeneity with uncountable tightness'
order: 27
status: lean
lean: TopologyByExample.ThinDeletion.plane
---
## Statement

The [plane refined by countable nowhere dense deletions](../../../spaces/nd-countable-plane/index.md)
is separable and countable dense homogeneous, with uncountable
tightness.

## Proof

Start with the [Euclidean plane](../../../spaces/plane/index.md).
The rational pairs remain [dense](density.md). The plane is
[countable dense homogeneous](../../../spaces/plane/countable-dense-homogeneous.md),
and [this passes to the refinement](cdh.md).

Fix $p$ on a vertical line $L$. Every ordinary neighbourhood
of $p$ meets $L\setminus\{p\}$ in uncountably many points.
Thus $p$ belongs to its [refined closure](closure.md).
The line is nowhere dense in the plane, so every countable
subset of $L\setminus\{p\}$ is [refined closed](closed-discrete.md)
and misses $p$. $\blacksquare$
