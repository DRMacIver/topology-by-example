---
name: The finite-subset order with paired leaves
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FiniteSubsetOrder.LeafPairs.nonempty}
lean:
  type: TopologyByExample.FiniteSubsetOrder.LeafPairs.Node TopologyByExample.FiniteSubsetOrder.LeafPairs.Base
  module: TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Repair
forms:
  subject: the finite-subset order with paired leaves
---
## Definition

Take a well-ordered set $I$ of order type the initial ordinal of
$\mathfrak c$. Let $G$ be the group of finite subsets of two disjoint
copies of $I$ under symmetric difference, written $+$. Denote the two
copies of $i\in I$ by $i^-$ and $i^+$. Put
$$
L=\{\{i^-\}:i\in I\},\qquad R=\{\{i^+\}:i\in I\},\qquad
B=\{\{i^-,j^+\}:i\le j\}.
$$
Use the [finite-subset order](../finite-subset-order/index.md) on
$P=G\times\{0,1,2,3\}$ with this choice of $I$. Thus $(g,a)<(h,b)$
if $a<b$ and $g+h\in D_{ab}$, where
$$
\begin{aligned}
D_{01}=D_{12}=D_{23}&=\{\varnothing\},\\
D_{02}&=\{\varnothing\}\cup L,\qquad D_{13}=\{\varnothing\}\cup R,\\
D_{03}&=\{\varnothing\}\cup L\cup R\cup B.
\end{aligned}
$$

Add two *leaves* $p^0,p^1$ for every $p\in P$ and a *selector* for
every function $f:G\to\{0,1\}$. Keep the order on $P$. A point
$q\in P$ lies below $p^i$ exactly when $q\le p$. The points strictly
above the selector $f$ are precisely the leaves $(g,3)^{f(g)}$ for
$g\in G$. There are no other strict comparisons. This defines a partial
order, since the leaves are maximal and the points of $P$ below a given
leaf form a lower set. Give the enlarged set the topology of upper sets.
Write $U_x$ for the least open neighbourhood of $x$, the set of points
greater than or equal to $x$.

## Description

The selectors give the space [$2^{\mathfrak c}$ points](cardinality-2-to-c.md),
while the leaves form a [dense set of size $\mathfrak c$](density-at-most-c.md).
There are [nine homeomorphism orbits](results/nine-orbits.md).
[Every homeomorphism has fourth power the identity](results/fourth-power.md),
and [one moves every point](homeomorphism-fixed-point-property.md).

The space is [semiregular](semiregular.md). Two distinct selectors can
agree at infinitely many places, which prevents [coherence](coherent.md).
This obstruction persists on [adjoining a least point](../open-extension-paired-leaf-order/index.md).
