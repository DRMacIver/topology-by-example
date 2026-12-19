---
name: Double away from a dispersion point
arity: 1
lean: TopologyByExample.DispersionDouble {arg1}
notation: '\Delta({arg1})'
phrase: the double of {arg1} away from a dispersion point
---
## Definition

Let $X$ be a nondegenerate [$T_1$ space](../properties/t1.md) with a
[dispersion point](../properties/has-dispersion-point.md) $p$.
Choose $a,b\in X\setminus\{p\}$. If $X$ is
[rigid](../properties/rigid.md), choose them distinct. Otherwise take
$a=b$. The **double away from a dispersion point** $\Delta(X)$ is the
quotient of two disjoint copies of $X$ obtained by identifying $a$ in
the first copy with $b$ in the second. Write $g$ for the identified point.

The choice is possible since a finite $T_1$ space is discrete and a
connected discrete space has at most one point. For spaces outside
these hypotheses put $\Delta(X)=X$.

## Description

Each copy is closed. The two copies meet only at $g$, which is a
[cut point](../theorems/dispersion-double-connectedness.md).
Gluing away from $p$ gives a space that is no longer biconnected.
The choice of $a$ and $b$ ensures that
[rigidity is preserved and reflected](../theorems/dispersion-double-rigidity.md).
