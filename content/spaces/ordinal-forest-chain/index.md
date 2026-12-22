---
name: Forest of ordinal intervals over $\beta\mathbb N$ under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ForestChain.Point
  module: TopologyByExample.Spaces.UpperChain.Forest
forms:
  subject: the forest of ordinal intervals under a Scott chain
---
## Definition

Let $Y$ be the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md).
For each family $F$ of clopen subsets of $Y$, fix an enumeration in the
least ordinal $a(F)$ of its cardinality.

Form a forest $H$ with one root $r_y$ for each $y\in Y$. Every vertex
$v$ has a separate child $vW$ for every clopen $W\subseteq Y$.
Only finite paths are used. Label $r_y$ by the family of all clopen
neighbourhoods of $y$. Given the label $F(v)$ at $v$, label $vW$ by
the strict initial segment of $F(v)$ before $W$ if $W\in F(v)$, and
by the empty family otherwise.

To each $v$ associate a map from the ordinal interval $[0,a(F(v))]$
with its order topology. Send the last point to $v$ and the point
indexing $W$ to $vW$. A set in $H$ is open if it has open inverse
image under every such map.

Adjoin disjoint copies $H_i$ of $H$ for $i\in\mathbb N$ to $Y$, writing
$v_i$ for the copy of $v$. In the resulting space $K$ a set $U$ is open if

1. $U\cap H_i$ is open in $H_i$ for every $i$,
2. for $y\in U\cap Y$ the roots $(r_y)_i$ belong to $U$ for all sufficiently large $i$, and
3. if $v_i\in U$ and $F(v)$ is finite, then $\bigcap F(v)\subseteq U$,
   taking $\bigcap\varnothing=Y$.

These conditions pass to arbitrary unions and finite intersections.
Each $H_i$ is closed, and each open set of $H_i$ extends to an open set
by adjoining all points outside $H_i$.

Finally adjoin a disjoint [Scott chain](../nat-top-scott/index.md)
$T=\mathbb N\cup\{\top\}$ to $K$. Take as open sets of $X=K\cup T$
the empty set, the rays $R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\}$,
and $V\cup T$ for $V$ open in $K$.

## Description

Giving each child a unique parent makes the individual forests
[Hausdorff](countable-dimensional.md). Using clopen tests makes it
possible to control the traces of compact saturated sets on $Y$,
giving [coherence](coherent.md). The space
[contains a copy of $\beta\mathbb N$](contains-beta-nat.md) and is
[countable-dimensional](countable-dimensional.md),
[pseudoradial](pseudoradial.md) and [compactly generated](k2-space.md).
