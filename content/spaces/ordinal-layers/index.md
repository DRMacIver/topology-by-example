---
name: Pseudoradial extension of $\beta\mathbb N$ by ordinal intervals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalLayers.Space
  module: TopologyByExample.Spaces.OrdinalLayers
forms:
  subject: the pseudoradial extension by ordinal intervals
---
## Definition

Let $Y$ be the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md).
For each family $F$ of subsets of $Y$, fix an enumeration of $F$ in
the least ordinal $a(F)$ of its cardinality. Use the ordinal interval
$[0,a(F)]$ with its order topology. Label each $j$ in the interval by
the family of tests occurring strictly before $j$. Thus the label at
the last point is $F$.

To $Y$ adjoin points $(i,d,F,j)$ for all $i,d\in\mathbb N$, all such
families $F$ and all $j\leq a(F)$. Call $i$ the copy and $d$ the depth.
A set $U$ in the resulting space $X$ is open when it meets the following
conditions.

1. For $y\in U\cap Y$, write $N_y$ for its family of open neighbourhoods
   in $Y$. Then $(i,0,N_y,a(N_y))\in U$ for all sufficiently large $i$.
2. The trace of $U$ on each interval at each copy and depth is open.
3. For each point $q=(i,d,F,j)$ with infinite label $L$, the map from
   $[0,a(L)]$ sending $k<a(L)$ to $(i,d+1,L,k)$ and $a(L)$ to $q$
   has open inverse image of $U$.
4. If $q\in U$ has finite label $L$, then $\bigcap L\subseteq U$,
   with $\bigcap\varnothing=Y$.

These conditions pass to arbitrary unions and finite intersections and
hold for $X$.

## Description

The [discrete layer construction](../radial-layers/index.md) uses transfinite
sequences of initial segments. Using strict initial segments on separate
ordinal intervals gives continuity at intermediate limit ordinals.
Thus [compact Hausdorff tests detect openness](k2-space.md), while
[well-ordered nets detect closed sets](pseudoradial.md).
The space is [countable-dimensional](countable-dimensional.md),
is [sober](../../theorems/quasi-sober-t0-implies-sober.md) by [the $T_0$ property](t0.md)
and [quasi-sobriety](quasi-sober.md), and [contains a copy of $\beta\mathbb N$](contains-beta-nat.md).
