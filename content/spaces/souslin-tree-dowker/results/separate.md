---
name: Separation by strict cones
status: lean
lean: TopologyByExample.SouslinDowker.Point.separate_cones
---
## Statement

If $A$ and $B$ are disjoint closed subsets of $X$, then for some
$a<\omega_1$ no strict cone rooted at level $a$ meets both sets.

## Proof

For $H=A,B$ take all traces $Q_{H,n}=\{x:(x,n)\in H\}$. Choose a
[common deciding level](deciding-level.md) $a$ for these traces, then a
[level of simultaneous accumulation](simultaneous.md) $b>a$.

Suppose $C_s$ for a node of height $a$ meets $H$ at rank $n$. Then
$Q_{H,n}$ is full above $s$. At each node $y$ extending $s$ at height
$b$, points of $H$ at rank $n$ occur cofinally along the branch below
$y$. The vertical neighbourhood condition and closedness put $(y,n)$
in $H$. This holds simultaneously for every such $y$. Now each basic
neighbourhood of $(y,n+1)$ can be shrunk inside
[the cone](cones.md) $C_s$. The horizontal condition gives a point in
it of height $b$ and rank $n$, hence a point of $H$. Thus $H$ contains
$(y,n+1)$ as well. Induction gives all higher ranks. If the cone met
both closed sets this would put a common point in them. $\blacksquare$
