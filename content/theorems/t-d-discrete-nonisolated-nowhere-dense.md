---
name: "Discrete sets of nonisolated points in $T_D$ spaces"
kind: general
concerns: {properties: [t-d, discrete, has-isolated-point]}
status: lean
lean: TopologyByExample.TDSpace.nowhereDense_of_discrete
---
## Statement

In a [$T_D$](../properties/t-d.md) space, every [discrete](../properties/discrete.md)
subspace consisting entirely of nonisolated points of the ambient
space is nowhere dense.

## Proof

Suppose a nonempty open $U$ lies in the closure of the discrete
set $D$. Choose $x\in U\cap D$. Shrink $U$ about $x$ so that it
meets $D$ only in $x$. Since $D$ is still dense in this open set,
$U\subseteq\overline{\{x\}}$. Local closedness makes $\{x\}$
open in $\overline{\{x\}}$, hence open in $U$ and in the whole
space, a contradiction. $\blacksquare$
