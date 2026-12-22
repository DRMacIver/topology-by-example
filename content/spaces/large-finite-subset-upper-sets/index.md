---
name: 'Upper sets of a large finite-subset order'
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FiniteSubsetOrder.Upper.nonempty}
lean:
  type: TopologyByExample.FiniteSubsetOrder.Upper TopologyByExample.FiniteSubsetOrder.Index
  module: TopologyByExample.Spaces.FiniteSubsetOrder.Upper
forms:
  subject: 'the space of upper sets of the large finite-subset order'
---
## Definition

Let $I$ be the least ordinal of cardinality $2^{2^{\mathfrak c}}$, with its well-order. Take two disjoint copies of $I$, and write $i^-$ and $i^+$ for the *left* and *right* elements corresponding to $i\in I$. Let $G$ be the group of finite subsets of the union of the two copies under symmetric difference, written $+$. Put
$$
L=\{\{i^-\}:i\in I\},\qquad R=\{\{j^+\}:j\in I\},\qquad P=\{\{i^-,j^+\}:i\le j\}.
$$

The points of the space are the pairs in $G\times\{0,1,2,3\}$, and the second coordinate is called the *level*. For $a<b$ put $(x,a)<(y,b)$ if $x+y\in D_{ab}$, where
$$
\begin{aligned}
D_{01}&=D_{12}=D_{23}=\{\varnothing\},& D_{02}&=\{\varnothing\}\cup L,\\
D_{13}&=\{\varnothing\}\cup R,& D_{03}&=\{\varnothing\}\cup L\cup R\cup P.
\end{aligned}
$$
This is a partial order. For transitivity, of two consecutive steps at most one changes the first coordinate, and the sets $D_{ab}$ grow when $a$ decreases or $b$ increases.

The open sets are the [upper sets](../../glossary/specialisation-preorder.md) of this order, that is, the sets which contain $q$ whenever they contain some $p\le q$. The least neighbourhood of a point $p$ is ${\uparrow}p=\{q:p\le q\}$, and the closure of $p$ is the set of points below or equal to $p$. The points of level $3$ are isolated. The points of level $0$ are minimal in the order, so $(x,0)$ belongs to ${\uparrow}p$ only if $p=(x,0)$. The sets ${\uparrow}(x,0)$ with $x\in G$ cover the space, since $(x,0)\le(x,a)$ for every level $a$.

## Description

The only homeomorphisms are the translations $(x,a)\mapsto(g+x,a)$ by elements of $G$, which have [order at most two](torsion-homeomorphism-group.md). Their [orbits](finitely-many-orbits.md) are the four levels. The space is [path connected](path-connected.md), and its [fundamental group is not finitely generated](finitely-generated-fundamental-group.md).

Uncountably many points of level $0$ lie below $(\varnothing,3)$. For this reason the space is not [meta-Lindelöf](meta-lindelof.md), not [countably metacompact](countably-metacompact.md) and not [finite-dimensional](finite-dimensional.md). It is not [weakly Lindelöf](weakly-lindelof.md) either. The space has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md) and [no dense set of cardinality at most $\mathfrak c$](density-at-most-c.md).
