---
name: 'Dense countable character below the covering number of the meagre ideal'
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.dense_countable_character_of_weight_lt_covering
concerns:
  properties: [regular, countably-compact, countable-pi-character, first-countable]
---
## Statement

Let $X$ be a [regular](../properties/regular.md),
[countably compact](../properties/countably-compact.md) space of weight
less than $\operatorname{cov}(\mathcal M)$, the smallest size of a
cover of Baire space by meagre sets. If the points of
[countable $\pi$-character](../properties/countable-pi-character.md)
are dense in $X$, then the points with a countable neighbourhood base
are dense in $X$.

## Proof

Start with any nonempty open set. At a node $W$ choose a point of
countable $\pi$-character in $W$. As children take a countable family
of nonempty open sets with closures inside $W$, such that each
neighbourhood of the chosen point contains a child. To do this,
retain the members of a countable local $\pi$-base that lie in $W$,
and shrink each one by regularity. Allow repetitions so that the
branches are indexed by Baire space $\mathbb N^{\mathbb N}$.

Fix a base of size less than $\operatorname{cov}(\mathcal M)$. For
each pair $B,V$ of basic sets with $\overline B\subseteq V$, require
a node of the branch to lie in $V$ or miss $\overline B$. This is
open in the branch parameter and dense, since at any node one of
these two open alternatives contains the chosen point. There are
fewer than $\operatorname{cov}(\mathcal M)$ requirements, so some
branch meets them all.

Countable compactness gives a point $x$ in all the node closures on
this branch, hence in the nodes themselves. Given a neighbourhood of
$x$, take $x\in B\subseteq\overline B\subseteq V$ with $V$ inside
it. A node deciding this pair must lie in $V$, so the nodes are a
countable local base at $x$. $\blacksquare$
