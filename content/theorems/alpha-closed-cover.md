---
name: 'A closed cover computes all five $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.closed_cover_iff
---
## Statement

Suppose $X=Y\cup Z$ with $Y,Z$ closed in $X$. For each
$k\in\{1,1.5,2,3,4\}$,
$$
X\text{ has }\alpha_k
\quad\Longleftrightarrow\quad
Y\text{ and }Z\text{ both have }\alpha_k.
$$

## Proof

*From the pieces to the whole.* The cases of
[$\alpha_{1.5}$](alpha-1-5-closed-cover.md),
[$\alpha_2$](alpha-2-closed-cover.md) and
[$\alpha_3,\alpha_4$](alpha-3-4-closed-cover.md)
are proved separately.

For [$\alpha_1$](../properties/alpha-1.md), let the countably infinite
sets $S_n$ converge to $x$. If each $S_n\cap Y$ is finite, put
$A_Y=\varnothing$. Otherwise $x\in Y$ by closedness. The infinite
traces $S_n\cap Y$ converge to $x$ in $Y$. Repeat any one of them
at the indices with finite traces. By $\alpha_1$ in $Y$ there is a
subset $A_Y$ of their union converging to $x$ and containing all but
finitely many points of each trace. This last conclusion also holds
at every index with a finite trace.

Do the same in $Z$. Then $A_Y\cup A_Z$ contains almost all of every
$S_n$ and has only finitely many points outside any neighbourhood of $x$. The
union is contained in $\bigcup_n S_n$ and is countably infinite.

*From the whole to the pieces.* All five properties
[pass to subspaces](alpha-properties-hereditary.md). $\blacksquare$

Induction gives the result for any finite closed cover, since
finite unions of closed sets are closed. An empty cover forces
$X=\varnothing$, which has all five properties.
