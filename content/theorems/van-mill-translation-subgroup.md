---
name: Van Mill’s translation subgroup theorem
kind: general
status: lean
lean: TopologyByExample.VanMill.exists_translation_subgroup_of_manyJoins
concerns:
  properties: [connected, locally-connected, uniquely-homogeneous, admits-topological-group-structure]
references:
- {source: van-mill-1983-translations, locator: "Theorem 3.1 and Remark 3.6"}
---
## Statement

Let $G$ be a nontrivial separable completely metrizable abelian topological group
with $x+x=0$ for every $x$. Suppose any two distinct points belong to
$\mathfrak c$ connected sets whose pairwise intersections consist of just
those two points, where $\mathfrak c=|\mathbb R|$.

There is a dense connected subgroup $H$ of $G$ whose homeomorphisms are all
translations. Moreover, $H$ can be taken locally connected if each point in
each open set $W$ has an open neighbourhood $V\subseteq W$ such that any two
distinct points of $V$ admit such a family of connected sets inside $W$.

## Proof

Any two points can be joined by a connected set avoiding a prescribed countable
set of other points. Indeed, each forbidden point rules out at most one member
of the family. In particular $G$ is connected and has cardinality $\mathfrak c$,
by separability and the intermediate value property for distance functions.

Apply the [subgroup construction](../spaces/van-mill-boolean-group/results/construction.md)
in $G$. It uses only the Boolean group law, the cardinality and the separable
complete metric. Write $S$ for the subgroup with fewer than $\mathfrak c$
points removed. It still meets every uncountable closed set. Every nonempty
open set is uncountable by connectedness and is a countable union of closed
sets, so $S$ is dense.

A separation of $S$ would come from two disjoint nonempty open sets in $G$,
disjoint by density. The closed set they miss is countable. Joining points
on opposite sides while avoiding that set contradicts connectedness of the
joining set. Thus $S$ is connected. Now the
[countable-to-one map argument](../spaces/van-mill-boolean-group/results/extension.md)
applies unchanged to each homeomorphism of $H$.

Under the local hypothesis the components of any open set are open, since
each contains a neighbourhood of each of its points. Let $W$ be open and
connected. If $W\cap H$ had a separation, the two corresponding open subsets
of $W$ would again be disjoint and miss only a countable set, since the
remainder is relatively closed in $W$. Their closures in $W$ cover $W$ and
must meet. At a common point the neighbourhood $V$ meets both sides. The
same avoidance argument inside $W$ gives a contradiction. Hence the traces of
connected open sets form a connected neighbourhood base in $H$. $\blacksquare$
