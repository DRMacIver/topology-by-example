---
name: Powers of Michael scale spaces
aliases: [Michael modifications of bounding scales]
parameters: 'a scale $s$ of length $\mathfrak b$ and a nonempty index set $I$'
conditions:
  - id: single
    statement: '$I$ has one element'
    lean: 'Subsingleton I'
    implies: [finite]
  - id: finite
    statement: '$I$ is finite'
    lean: 'Finite I'
    implies: [countable]
  - id: countable
    statement: '$I$ is countable'
    lean: 'Countable I'
    implies: [small]
    implies_proof: 'Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum'
  - id: infinite
    statement: '$I$ is infinite'
    lean: 'Infinite I'
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: 'Uncountable I'
    implies: [infinite]
  - id: small
    statement: '$|I|\leq\mathfrak c$'
    lean: '#I ≤ 𝔠'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#I = 𝔠'
    implies: [uncountable, small]
    implies_proof: 'by first | exact TopologyByExample.MichaelScale.uncountable_of_size h_continuum | exact h_continuum.le'
  - id: dense
    statement: 'the range codes are dense in Cantor space'
    lean: '(Dense s.family.codes)'
  - id: thin
    statement: 'the range codes miss a nonempty open set of Cantor space'
    lean: '¬Dense s.family.codes'
  - id: odd
    statement: 'each range contains an odd number'
    lean: '∀ x ∈ s.family.codes, ∃ i : ℕ, x (2 * i + 1) = true'
  - id: cofinal
    statement: 'if $\mathfrak b=\mathfrak d$, the scale is dominating'
    lean: 'TopologyByExample.CardinalCharacteristics.boundingNumber = TopologyByExample.CardinalCharacteristics.dominatingNumber → TopologyByExample.CardinalCharacteristics.IsDominating (Set.range s.seq)'
lean:
  binders: '(s : TopologyByExample.MichaelScale.Scale) (I : Type) [Nonempty I]'
  space: 's.Power I'
  module: TopologyByExample.Spaces.MichaelScaleExamples
forms:
  subject: 'a power of a Michael scale space'
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: '§2, Lemma 2.2, Proposition 2.4 and Definition 2.6, and §3, Theorems 3.2 and 3.13'
    note: 'Michael topology on families of infinite subsets, concentration, the product obstruction and selection principles.'
  - source: tall-2011-productively
    locator: 'Theorems 7 and 10 and Corollary 8'
    note: 'Covering consequences of productive Lindelöfness for $T_3$ spaces.'
  - source: tall-tsaban-2011-productively
    locator: 'Theorem 2.8, the discussion after Definition 2.9, Definition 4.4 and Theorem 4.6'
    note: 'Michael topology and a tower example. Under CH the finite powers of a productively Lindelöf sequential $T_3$ space are Hurewicz.'
---
## Definition

Identify a subset of $\mathbb N$ with its characteristic function in
Cantor space. Write $\mathrm{Fin}$ for the finite subsets. For functions
on $\mathbb N$, write $f<^*g$ when $f(n)<g(n)$ for all but finitely
many $n$, and define $\leq^*$ likewise. The bounding number
$\mathfrak b$ is the least size of a family with no common
$\leq^*$-upper bound. The dominating number $\mathfrak d$ is the
least size of a cofinal family for $\leq^*$.

Take strictly increasing functions $s_\alpha:\mathbb N\to\mathbb N$
for $\alpha<\mathfrak b$, unbounded for $\leq^*$ and satisfying
$s_\alpha<^*s_\beta$ whenever $\alpha<\beta$. Put
$A_s=\{\operatorname{ran}s_\alpha:\alpha<\mathfrak b\}$.
The *Michael scale space* $M_s$ is $\mathrm{Fin}\cup A_s$ with each
point of $A_s$ isolated. At $F\in\mathrm{Fin}$ use the ordinary
Cantor neighbourhoods, specifying membership below some integer.
This is a [Michael modification](../michael-modifications/index.md).

Use the product topology on $M_s^I$, where $I$ is nonempty.

## Description

The countable core $\mathrm{Fin}$ controls open covers. For finite
$I$, [Lindelöfness](results/lindelof.md) is equivalent to
$\mathfrak b=\aleph_1$. In that case every finite power is both
[Hurewicz and Rothberger](results/finite.md). Every infinite power
contains a [closed subspace](results/closed.md) witnessing failure of
normality and Lindelöfness.

The [category test](results/category.md) depends on which finite
patterns occur in the ranges. One can [change the patterns](results/patterns.md)
while preserving the eventual inequalities. This gives a
[space with dense isolated points](../../spaces/michael-scale-dense/index.md)
and a [non-Baire space](../../spaces/michael-scale-thin/index.md)
with the same covering thresholds.
