---
name: Distinct late fibres obstruct an H-space multiplication
kind: general
concerns: {properties: [t2, separable, path-connected, h-space]}
status: lean
lean: TopologyByExample.FibreHomotopy.no_hspace
---
## Statement

Under the [late fibre hypotheses](homotopies-preserve-late-fibres.md)
suppose the filter is proper and, for each $i$, eventually
$a_j\ne a_i$ as $j$ varies. If $X$ is
[separable](../properties/separable.md) and
[path connected](../properties/path-connected.md), it admits
[no H-space structure](../properties/h-space.md).

## Proof

Suppose $m$ is such a multiplication. Each left or right translation is
homotopic to the identity. Indeed, move its fixed argument to the unit
along a path, then use the corresponding unit homotopy.

Take a countable dense set $D$. By
[preservation under homotopy](homotopies-preserve-late-fibres.md)
and countable intersections, eventually $S_i$ is preserved by every
left and right translation by a member of $D$. Each $S_i$ is closed,
so continuity in the translating point extends this assertion to
every translation.

Take two such nonempty fibres with $a_i\ne a_j$. For $x\in S_i$ and
$y\in S_j$, right translation by $y$ puts $m(x,y)$ in $S_i$, while
left translation by $x$ puts it in $S_j$. This contradicts disjointness. $\blacksquare$
