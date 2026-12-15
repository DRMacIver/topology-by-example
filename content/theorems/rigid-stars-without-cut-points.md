---
name: Trees of rigid stars without cut points
kind: general
concerns:
  properties: [rigid, t1, connected, has-cut-point, uniquely-homogeneous]
status: lean
lean: TopologyByExample.RigidStarTree.noCutUnique
---
## Statement

Suppose $B$ is a nontrivial [rigid](../properties/rigid.md)
[connected](../properties/connected.md) [$T_1$](../properties/t1.md)
space without [cut points](../properties/has-cut-point.md).
Choose a centre $o\in B$ and form the [tree of stars](rigid-star-tree.md)
on the free group $G$ with generators $a_b$ for $b\in B\setminus\{o\}$.
This tree is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Write $s_j:B\to G$ for the star at $j$ and $D_j:G\to B$ for the
corresponding projection. As in the [coordinate argument](rigid-star-tree.md),
these projections are continuous, separate points and satisfy
$D_js_j=\mathrm{id}_B$. Each $D_j$ is constant on every other star.

Let $h$ be a homeomorphism, and let $S$ be the image of a star under
$h$. Choose $j$ so that $D_j$ varies on $S$. Suppose some $z\in S$
lies outside the star at $j$, and set $b=D_j(z)$. Delete $s_j(b)$.
The remaining fibre of $D_j$ over $b$ is open, since it misses the
star at $j$ and meets each other star in the empty set, the whole
star or the star minus a point. The set $\{w:D_j(w)\ne b\}$ is also
open. Their traces separate $S\setminus\{s_j(b)\}$, since the first
contains $z$ and the second meets $S$. This contradicts connectedness
of $S$ if the deleted point lay outside $S$, and absence of cut points
otherwise.

Thus $S$ lies in the star at $j$. Applying this to $h^{-1}$ shows
that stars map onto stars, since no star contains another. Rigidity
now forces preservation of the labels on every star. Hence $h$ is a
left translation, and the translations act simply transitively.
$\blacksquare$
