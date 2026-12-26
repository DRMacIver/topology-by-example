---
name: Moore spaces with sequences over compact columns
parameters: 'a label set $I$ and, for each $i\in I$ and $n\in\mathbb N$, a position $p_i(n)\in(\omega+1)^n$ and a height $h_i(n)\in\mathbb N$'
conditions:
  - id: countable
    statement: '$I$ is countable'
    lean: 'Countable I'
    implies: [countable-bands]
    implies_proof: 'by have := A.countable h_countable; exact fun _ ↦ ⟨0, Set.to_countable _⟩'
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: '¬Countable I'
  - id: aleph-one
    statement: '$|I|=\aleph_1$'
    lean: '#I = ℵ₁'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.ColumnSequences.Data.uncountable_of_aleph_one h_aleph_one'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#I = 𝔠'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.ColumnSequences.Data.uncountable_of_continuum h_continuum'
  - id: finite-levels
    statement: 'in each column all sufficiently high levels are finite'
    lean: 'A.FiniteLevels'
    implies: [countable-bands]
    implies_proof: 'h_finite_levels.countableBands'
  - id: infinite-levels
    statement: 'some column has infinite levels at arbitrarily large heights'
    lean: '¬A.FiniteLevels'
  - id: countable-bands
    statement: 'each column has a countable band over it'
    lean: 'A.CountableBands'
    implies: [bounded]
    implies_proof: 'h_countable_bands.bounded'
  - id: no-countable-bands
    statement: 'some column has no countable band over it'
    lean: '¬A.CountableBands'
    implies: [infinite-levels]
    implies_proof: 'fun h ↦ h_no_countable_bands h.countableBands'
  - id: bounded
    statement: 'the heights have a common eventual bound'
    lean: 'A.Bounded'
    implies: [finite-separation]
    implies_proof: 'h_bounded.finiteTest'
  - id: unbounded
    statement: 'the heights have no common eventual bound'
    lean: '¬A.Bounded'
    implies: [no-countable-bands]
    implies_proof: 'fun h ↦ h_unbounded h.bounded'
  - id: finite-separation
    statement: 'the avoidance condition holds for every finite selection'
    lean: 'A.FiniteTest'
  - id: failed-separation
    statement: 'the avoidance condition fails for some finite selection'
    lean: '¬A.FiniteTest'
    implies: [unbounded]
    implies_proof: 'fun h ↦ h_failed_separation h.finiteTest'
lean:
  binders: '(I : Type) (A : TopologyByExample.ColumnSequences.Data I)'
  space: TopologyByExample.ColumnSequences.Data.Space A
  module: TopologyByExample.Spaces.ColumnSequenceExamples
references:
  - source: van-douwen-wage-1979-small-subsets
    locator: 'Examples 1.1 and 1.2, pp. 103–104, Lemma 3.2 and §3.3, pp. 106–107'
    note: 'The separation questions and the use of separate copies of isolated points come from this construction. The compact columns and the choice of positions from a dominating family are a variation.'
forms:
  subject: a Moore space with sequences over compact columns
---
## Definition

Give $\omega+1=\mathbb N\cup\{\infty\}$ the topology of a convergent
sequence with limit $\infty$. Take pairwise disjoint copies of the
[compact spaces](results/columns.md) $K_n=(\omega+1)^n$ for
$n\in\mathbb N$, including the singleton $K_0$. Write $Q=\bigcup_n K_n$.
For each $i\in I$ adjoin a *tip* $y_i$ and a sequence of isolated points
$x_{i,n}$, all distinct. Write $Y=\{y_i:i\in I\}$.

Choose positions $p_i(n)\in K_n$ and heights $h_i(n)\in\mathbb N$.
At $y_i$ use the tails
$$
T_i(k)=\{y_i\}\cup\{x_{i,n}:n\ge k\}.
$$
At $q\in K_n$ use the *bands*
$$
B_n(U,k)=U\cup\{x_{i,n}:p_i(n)\in U,\ h_i(n)>k\},
$$
where $U$ is an open neighbourhood of $q$ in $K_n$ and $k\in\mathbb N$.
In both cases one can intersect two basic neighbourhoods by using the
larger cutoff and, for bands, intersecting the two open sets. A *level*
at height $m$ in column $n$ consists of the $x_{i,n}$ with $h_i(n)=m$.

The heights have a *common eventual bound* if there is a function
$g:\mathbb N\to\mathbb N$ such that each $h_i(n)\le g(n)$ for all
sufficiently large $n$, with the starting point allowed to depend on $i$.

A *finite selection* is a choice of a finite set $D_n\subseteq K_n$
for each $n$. The *avoidance condition* for a selection asks for clopen
sets $U_n\supseteq D_n$ in $K_n$ and a function $g:\mathbb N\to\mathbb N$
such that for every $i$, eventually
$$
p_i(n)\in U_n\quad\Longrightarrow\quad h_i(n)\le g(n).
$$
In other words, each sequence eventually misses the union of the bands
$B_n(U_n,g(n))$.

## Description

These [Moore spaces](values/moore-space.md) are
[scattered](values/scattered.md), [metacompact](values/metacompact.md)
and [locally metrizable](values/locally-metrizable.md).
Each is a [countable union of closed discrete sets](results/discrete-cover.md).

[Collectionwise Hausdorffness](results/collectionwise-hausdorff.md)
and [property D](results/property-d.md) are each equivalent to avoidance
for all finite selections. The same condition with $D_n=K_n$ asks
for a common eventual bound. It characterizes
[metrizability](results/metrizability.md) and
[pseudonormality](results/pseudonormality.md).

When [$\mathfrak d=\aleph_1$](../../axioms/dominating-number-aleph-one.md),
the [example using a dominating list](../../spaces/column-sequence-aleph-one/index.md)
passes every finite selection and has no common eventual bound.
Thus its closed discrete sets have disjoint open expansions, while a
[discrete family of compact sets](results/compact-expansions.md) has none.
