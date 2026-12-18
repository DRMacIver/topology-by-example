---
name: Metacompact Baire spaces with the countable chain condition are Lindelöf
kind: implication
hypotheses: [baire, metacompact, countable-chain-condition]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelofSpace_of_baire_ccc_metacompact
---
## Statement

Every [metacompact](../properties/metacompact.md)
[Baire space](../properties/baire.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Take a point-finite open refinement $\mathcal V$ of an open cover and
discard the empty set. The points belonging to at most $n$ members of
$\mathcal V$ form a closed set $F_n$, since any $n+1$ members containing
a point also contain a neighbourhood of it.

The sets $F_n$ cover the space. By the Baire property every nonempty open
set contains a nonempty open subset $W$ lying in some $F_n$. Choose a
point of $W$ belonging to as many members of $\mathcal V$ as possible.
Intersect $W$ with those finitely many members. The resulting nonempty
open set meets no other member, by maximality.

Take a maximal pairwise disjoint family of nonempty open sets each meeting
only finitely many members of $\mathcal V$. The preceding argument shows
that its union is dense, and the countable chain condition makes the
family countable. Every member of $\mathcal V$ meets this union, so
$\mathcal V$ is countable. Choosing one original cover member containing
each member of $\mathcal V$ gives a countable subcover. $\blacksquare$
