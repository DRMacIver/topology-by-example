---
name: 'When the core is a $G_\delta$'
order: 3
status: lean
lean: TopologyByExample.MichaelScale.Family.gdelta_iff
---
## Statement

In the [modification $M(A)$](bounds.md), $\mathrm{Fin}$ is a
$G_\delta$ if and only if the increasing enumerations of $A$ have
a common eventual bound.

## Proof

*An eventual bound.* Each open neighbourhood of $\mathrm{Fin}$ misses a pointwise bounded
family by the compactness argument in the [pointwise test](bounds.md).
A countable intersection gives countably many such bounds, say $g_k$.
Then $n\mapsto\max_{k\le n}g_k(n)$ eventually bounds every enumeration.

*A $G_\delta$ representation.* From an eventual bound $g$ form the countably many pointwise
bounds $\max(g,k)$. Their closed sets of codes cover the isolated part
and avoid the core. $\blacksquare$
