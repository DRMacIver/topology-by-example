---
name: 'The tower number is $\aleph_1$'
abbreviation: '$\mathfrak{t} = \aleph_1$'
negation: '$\mathfrak{t} > \aleph_1$'
consistency: '$\mathfrak{t} = \aleph_1$ is consistent with ZFC, for instance because it follows from CH; so is $\mathfrak{t} > \aleph_1$, which holds in models with $\mathfrak{t} = \mathfrak{c} = \aleph_2$. Both relative to the consistency of ZFC.'
lean: "TopologyByExample.towerNumber = Cardinal.aleph 1"
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), §3, p. 115", note: "definition of towers and of the tower number 𝔱"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1, p. 116", note: '$\omega_1 \le \mathfrak{t} \le \mathfrak{c}$, and $\mathfrak{t}$ is regular'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 5.1, p. 127", note: 'consistency of $\mathfrak{t} = \aleph_1$ (with $\kappa = \lambda = \omega_1$), relative to the consistency of ZFC'}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 5.1, p. 127", note: 'consistency of the negation: with $\kappa = \lambda = \omega_2$, a model of $\mathfrak{c} = \mathfrak{t} = \omega_2$'}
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

Equivalently, a tower may be taken to be a set $\mathcal{T}$ of infinite subsets
of $\mathbb{N}$, with no infinite pseudo-intersection, that is well ordered by
reverse almost containment: the relation "$B \subseteq^* A$" on $\mathcal{T}$ is
reflexive, transitive, antisymmetric and total, and every nonempty subset of
$\mathcal{T}$ has a member $A$ with $B \subseteq^* A$ for all its members $B$.
The members of a tower $(T_i)_{i \in L}$ are pairwise distinct, since
$T_i \setminus T_j$ is infinite for $i < j$, and for $i < j$ we have
$T_j \subseteq^* T_i$ but not $T_i \subseteq^* T_j$; so $\{T_i : i \in L\}$ is
such a set, of the same cardinality as $L$. Conversely, such a set
$\mathcal{T}$, indexed by itself in this well order, is a tower: if $A$ precedes
$B$, then $B \subseteq^* A$ and $A \ne B$, so $A \subseteq^* B$ fails by
antisymmetry, that is, $A \setminus B$ is infinite. So both formulations give
the same least cardinality $\mathfrak{t}$.

The axiom **$\mathfrak{t} = \aleph_1$** states that $\mathfrak{t} = \aleph_1$. Since
[the tower number is uncountable](../theorems/tower-number-uncountable.md), it
says exactly that some tower is indexed by a well-ordered set of cardinality
$\aleph_1$. By the same theorem its negation says that $\mathfrak{t} > \aleph_1$,
and it is written **$\mathfrak{t} > \aleph_1$**. It follows from the [continuum hypothesis](ch.md), by the theorem that
[the continuum hypothesis implies $\mathfrak{t} = \aleph_1$](../theorems/ch-implies-tower-number-aleph-one.md).

