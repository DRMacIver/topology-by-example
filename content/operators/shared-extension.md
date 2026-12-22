---
name: Shared extension
arity: 1
lean: TopologyByExample.SharedExtension {arg1}
notation: 'H({arg1})'
phrase: the shared extension of {arg1}
---
## Definition

The **shared extension** $H(X)$ consists of $X$, one private leaf $l_x$
for each $x\in X$, and countably infinitely many shared points $h_n$.
Write $D=\{h_n:n\in\mathbb N\}$ and put
$$
E(A)=A\cup\{l_x:x\in A\}\cup D
$$
for $A\subseteq X$. A set $V$ is open when $V\cap X$ is open in $X$
and $E(\{x\})\subseteq V$ for every $x\in V\cap X$. These conditions
are preserved by arbitrary unions and finite intersections.

All added points are isolated. At an original point $x$ the sets $E(U)$
for open neighbourhoods $U$ of $x$ form a basis. Hence the original
space is a closed subspace with its given topology.

## Notes

The leaves give a [regular open basis](../theorems/shared-extension-basis.md).
The shared points [join the original points by paths](../theorems/shared-extension-paths.md).
Over a $T_1$ space with at least two points, the saturations of two distinct original
points have [noncompact intersection](../theorems/shared-extension-separation.md).
