---
name: Cofinite layer extension
arity: 1
lean: TopologyByExample.CofiniteLayer {arg1} ℝ
notation: 'L({arg1})'
phrase: the cofinite layer extension of {arg1}
---
## Definition

Adjoin to a space $X$ a disjoint set $D$ in bijection with $\mathbb R$.
In the **cofinite layer extension** $L(X)=X\cup D$, the open sets are the
empty set and the sets $U$ such that $U\cap X$ is open in $X$ and
$D\setminus U$ is finite.

Taking traces on $X$ commutes with unions and finite intersections.
A nonempty union of open sets contains a nonempty member, so it misses
only finitely many points of $D$. A finite intersection of nonempty
open sets misses only finitely many points of $D$, since the exceptional
sets have finite union. Thus these sets form
a topology. The set $D$ is open and carries the cofinite topology.
Each open set $V$ of $X$ is the trace of $V\cup D$, so $X$ is a closed
subspace with its original topology.

## Notes

The extension is always [Baire](../theorems/cofinite-layer-baire.md) and
[hyperconnected](../theorems/cofinite-layer-hyperconnected.md).
[Compactness of a subset](../theorems/cofinite-layer-compact-trace.md)
depends only on its intersection with $X$. The same is true of
[saturation](../theorems/cofinite-layer-saturated-trace.md), so the
extension preserves and reflects [coherence](../theorems/cofinite-layer-coherent.md).
It also preserves and reflects [core-compactness](../theorems/cofinite-layer-core-compact.md)
and [local compactness](../theorems/cofinite-layer-locally-compact.md).
