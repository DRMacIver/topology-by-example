---
name: The tower number is ℵ₁
abbreviation: 𝔱 = ℵ₁
consistency: "𝔱 = ℵ₁ is consistent with ZFC, for instance because it follows from CH; so is 𝔱 > ℵ₁, which holds in models with 𝔱 = 𝔠 = ℵ₂. Both relative to the consistency of ZFC."
lean: "TopologyByExample.towerNumber = Cardinal.aleph 1"
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §3, p. 115", note: "definition of towers and of the tower number 𝔱"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1, p. 116", note: "ω₁ ≤ 𝔱 ≤ 𝔠, and 𝔱 is regular"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 5.1, p. 127", note: "consistency of 𝔱 = ℵ₁ (with κ = λ = ω₁), relative to the consistency of ZFC"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 5.1, p. 127", note: "consistency of the negation: with κ = λ = ω₂, a model of 𝔠 = 𝔱 = ω₂"}
---
## Statement

For subsets $A, B \subseteq \mathbb{N}$ write $A \subseteq^* B$, and say that $A$
is *almost contained* in $B$, if $A \setminus B$ is finite. A *pseudo-intersection*
of a family of subsets of $\mathbb{N}$ is a set $S \subseteq \mathbb{N}$ that is
almost contained in every member of the family.

A *tower* is a family $(T_i)_{i \in L}$ of infinite subsets of $\mathbb{N}$,
indexed by a well-ordered set $L$, that is strictly almost decreasing and has no
infinite pseudo-intersection: for $i < j$ in $L$ we have $T_j \subseteq^* T_i$
and $T_i \setminus T_j$ is infinite, and no infinite $S \subseteq \mathbb{N}$
satisfies $S \subseteq^* T_i$ for every $i \in L$.
[Towers exist](../theorems/towers-exist.md), indexed by ordinals. The *tower
number* $\mathfrak{t}$ is the cardinality of the least ordinal that indexes a
tower.

Equivalently, $\mathfrak{t}$ is the least cardinality of a tower indexed by any
well-ordered set: such a set is order-isomorphic to an ordinal, and reindexing a
tower along an order isomorphism gives a tower, so a tower indexed by a
well-ordered set of cardinality $\kappa$ gives a tower indexed by an ordinal of
cardinality $\kappa$.

The axiom **𝔱 = ℵ₁** states that $\mathfrak{t} = \aleph_1$. Since
[the tower number is uncountable](../theorems/tower-number-uncountable.md), it
says exactly that some tower is indexed by a well-ordered set of cardinality
$\aleph_1$. It follows from the [continuum hypothesis](ch.md), by the theorem that
[the continuum hypothesis implies 𝔱 = ℵ₁](../theorems/ch-implies-tower-number-aleph-one.md).

