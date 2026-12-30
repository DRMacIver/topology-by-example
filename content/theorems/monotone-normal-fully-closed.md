---
name: 'Monotone normality, the ccc cube and fibres with three points'
kind: general
concerns:
  properties: [monotonically-normal, countable-chain-condition, regular-hausdorff, t1]
status: lean
lean: TopologyByExample.FullyClosedMaps.countable_mn
---
## Statement

Let $f:X\to Y$ be a continuous map from a
[regular Hausdorff](../properties/regular-hausdorff.md),
[monotonically normal](../properties/monotonically-normal.md)
space to a [$T_1$](../properties/t1.md) space. Suppose that
$f[A]\cap f[B]$ is finite whenever $A,B$ are disjoint closed
subsets of $X$. If $X^3$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md),
only countably many fibres contain three or more points.

In particular this applies to every
[fully closed map](oca-fully-closed-three-point-fibres.md) from a
[separable](../properties/separable.md) monotonically normal space to
a $T_1$ space, since the cube of a separable space is separable and
so satisfies the countable chain condition.

## Proof

Write $F_y=f^{-1}\{y\}$. For $p\in F_y$ and an open neighbourhood
$U$ of $p$, choose a closed neighbourhood $C\subseteq U$.
The finite set

$$
D=(f[C]\cap f[X\setminus U])\setminus\{y\}
$$

is closed. Hence $V=\operatorname{int} C\setminus f^{-1}[D]$ is
open and contains $p$. Every other fibre meeting $V$ lies wholly
in $U$.

For each $y$ with $|F_y|\ge 3$ choose three distinct points
$p_y^i\in F_y$ in pairwise disjoint open sets $U_y^i$, for
$i=1,2,3$. Form $V_y^i$ as above. Using a monotone normality
operator $H$, put

$$
R_y=\prod_{i=1}^3 H(p_y^i,V_y^i).
$$

If $R_y$ meets $R_z$ for $y\ne z$, then in each coordinate either
$p_y^i\in V_z^i$ or $p_z^i\in V_y^i$. Thus either $F_y\subseteq U_z^i$
or $F_z\subseteq U_y^i$. Each direction can hold for at most one
$i$ because the three open sets were disjoint. This cannot account
for all three coordinates. The rectangles are therefore disjoint
nonempty open sets in $X^3$, so there are only countably many.
$\blacksquare$
