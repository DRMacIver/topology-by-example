---
name: Additive transversal graphs
parameters: 'a countable field $F$, a countable set $D$, a topological vector space $U$ and the choice whether to add a translate'
conditions:
  - id: characteristic-zero
    statement: '$F$ has characteristic $0$'
    lean: 'CharZero F'
    implies: [two-nonzero]
    implies_proof: 'two_ne_zero'
  - id: positive-characteristic
    statement: '$F$ has positive characteristic'
    lean: '∃ n : ℕ, 0 < n ∧ (n : F) = 0'
  - id: two-nonzero
    statement: 'the characteristic of $F$ is not $2$'
    lean: '(2 : F) ≠ 0'
  - id: two-elements
    statement: '$F$ has two elements'
    lean: '∀ t : F, t ≠ 0 → t = 1'
    implies: [positive-characteristic, rigid-scalars]
    implies_proof: 'by first | exact Or.inr h_two_elements | exact ⟨2, two_pos, by by_contra h; exact one_ne_zero (α := F) (by have := h_two_elements 2 (by exact_mod_cast h); linear_combination this)⟩'
  - id: translated
    statement: 'a translate is added'
    lean: 'r = true'
    implies: [rigid-scalars]
    implies_proof: 'Or.inl h_translated'
  - id: untranslated
    statement: 'no translate is added'
    lean: 'r = false'
  - id: rigid-scalars
    statement: 'a translate is added or $F$ has two elements'
    lean: 'r = true ∨ ∀ t : F, t ≠ 0 → t = 1'
  - id: finite-index
    statement: '$D$ is finite'
    lean: 'Finite D'
  - id: infinite-index
    statement: '$D$ is infinite'
    lean: 'Infinite D'
  - id: second-countable-target
    statement: '$U$ has a countable base'
    lean: 'SecondCountableTopology U'
  - id: metrizable-target
    statement: '$U$ is metrizable'
    lean: 'TopologicalSpace.MetrizableSpace U'
  - id: nonmetrizable-target
    statement: '$U$ is not metrizable'
    lean: '¬ TopologicalSpace.MetrizableSpace U'
lean:
  binders: '(F D U : Type) [NormedField F] [TopologyByExample.SharpGraphs.TrivialNorm F] [CompleteSpace F] [Countable F] [TopologicalSpace D] [DiscreteTopology D] [Countable D] [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U] [Fact (#U ≤ 𝔠)] (r : Bool)'
  space: TopologyByExample.SharpGraphs.AdditiveGraph F D U r
  module: TopologyByExample.Spaces.SharpGraphs.AdditiveGraphs
forms:
  subject: an additive transversal graph
references:
- source: van-mill-1983-translations
  locator: 'Theorem 3.1'
  note: 'A subgroup whose homeomorphisms are translations is constructed there by a transfinite recursion.'
---
## Definition

Let $F$ be a countable field and $D$ a countable set. Let $U$ be a vector space over $F$ with at most $\mathfrak c$
elements and with a path connected Hausdorff topology in which addition, negation and multiplication by each scalar are continuous.

Let $W$ be the vector space of measurable functions $[0,1]\to F$, where functions that agree almost everywhere are identified. The
norm $\|w\|$ is the Lebesgue measure of $\{w\ne0\}$. Write $\chi_t$ for the indicator function of $[0,t]$. Let $G_D$ be the space of all families in
$W$ indexed by $D$, with the supremum norm. Put
$$
V=W^5\times G_D,\qquad \theta=\big((\chi_1,0,0,0,0),0\big)\in V .
$$

The [construction of transversal graphs](../../theorems/transversal-graph-construction.md) for a single visible coordinate, for the function $Q=0$ on $G_D$ and without
prescribed vectors gives a linear subspace $B\subseteq V$ with $\theta\notin B$ and a linear map $\lambda\colon V\to U$ with $\lambda(\theta)=0$.
We fix such a $B$ and $\lambda$. The proofs use only the properties given by the construction.
The set $G_D$ has at most $\mathfrak c$ elements, as required there. Indeed, the separable metric space $W$ has at most $\mathfrak c$ elements, and
$\mathfrak c^{\aleph_0}=\mathfrak c$.

Let $S=B$, or let $S=B\cup(B+\theta)$ if *a translate is added*. The space is
$$
X=\{(v,\lambda(v)):v\in S\}\subseteq V\times U
$$
with the subspace topology.

## Description

The graph meets every Cantor set in $V\times U$ on which the projection to $V$ is injective. Therefore every continuous self-map of $X$ acts on the coordinate $v\in V$ as an
[affine map](../../theorems/transversal-sets-affine-maps.md) $v\mapsto tv+c$ with $t\in F$ and $c\in V$. If a translate is added or $F$ has two
elements, then every homeomorphism of $X$ is the restriction of a map $e\mapsto\pm e+x$ on $V\times U$, and $X$ is
[uniquely homogeneous](values/uniquely-homogeneous.md).

Without the translate $X$ is a subgroup of $V\times U$ and hence [a topological group](values/admits-topological-group-structure.md). With the translate and in
characteristic other than $2$, the group of homeomorphisms contains both translations and reflections and is
[not abelian](values/not-abelian-homeomorphism-group.md). The space is [not separable](values/not-separable.md) for infinite $D$, and it is
[separable](values/separable.md) if $D$ is finite and $U$ has a countable base. It is [metrizable](values/metrizable.md) if $U$ is metrizable, and
[not metrizable](values/not-metrizable.md) otherwise.
