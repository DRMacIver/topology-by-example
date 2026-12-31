---
name: Bridges with large downward jumps give injective paths between all points
kind: general
concerns:
  properties: [injectively-path-connected, locally-one-euclidean]
status: lean
lean: TopologyByExample.LineBridges.Pattern.injective_paths
---
## Statement

In a [line with translated rows of bridges](translated-line-bridge-periods.md),
suppose for any $u,v\in\mathbb R$ some bridge has its first mark
above $u$ and its second mark below $v$. Then the space is
[injectively path connected](../properties/injectively-path-connected.md).

## Proof

For a point $x$ let $L(x),R(x)$ denote the real coordinates at
which one can approach $x$ from the left and right respectively.
For ordinary points both coordinates equal $x$. For a bridge
they are its first and second marks, in that order.

Take distinct $x,y$. If $R(x)<L(y)$, follow the increasing
interval $(R(x),L(y))$ with endpoints $x,y$. The neighbourhoods
at both endpoints give continuity.

Otherwise choose a bridge $b$ with $L(b)$ above both coordinates
of $x$ and $R(b)$ below both coordinates of $y$. In particular
$b$ differs from $x$ and $y$. Use the preceding increasing path
from $x$ to $b$, then the one from $b$ to $y$. Their interiors
lie in $(R(x),L(b))$ and $(R(b),L(y))$ respectively, disjoint
since $L(y)\leq R(x)$. Neither interval contains either endpoint
$x,y$, so the concatenation is injective. $\blacksquare$
