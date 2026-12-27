---
name: Powers of closed-ray spaces
parameters: 'an infinite set $I$ and a linear order $A$ with at least two elements'
conditions:
  - id: few
    statement: '$I$ is countable'
    lean: 'Countable I'
  - id: many
    statement: '$I$ is uncountable'
    lean: 'Uncountable I'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#I = 𝔠'
    implies: [many]
    implies_proof: 'TopologyByExample.RayPowers.uncountable_of_size h_continuum'
  - id: countable
    statement: '$A$ is countable'
    lean: 'Countable A'
    implies: [small, cofinal, coinitial]
    implies_proof: 'by first | exact TopologyByExample.RayPowers.cofinal_of_countable | exact TopologyByExample.RayPowers.coinitial_of_countable | exact TopologyByExample.RayPowers.size_of_countable'
  - id: uncountable
    statement: '$A$ is uncountable'
    lean: 'Uncountable A'
  - id: small
    statement: '$|A|\le\mathfrak c$'
    lean: '#A ≤ 𝔠'
  - id: cofinal
    statement: '$A$ has a countable cofinal subset'
    lean: '(TopologyByExample.RayPowers.SmallCof A)'
  - id: coinitial
    statement: '$A$ has a countable coinitial subset'
    lean: '(TopologyByExample.RayPowers.SmallCoinit A)'
  - id: bottom
    statement: '$A$ has a least element'
    lean: '∃ a : A, IsBot a'
    implies: [coinitial, lower]
    implies_proof: 'by first | exact TopologyByExample.RayPowers.coinitial_of_bot h_bottom | exact TopologyByExample.RayPowers.lower_of_bot h_bottom'
  - id: top
    statement: '$A$ has a greatest element'
    lean: '∃ a : A, IsTop a'
    implies: [cofinal, upper]
    implies_proof: 'by first | exact TopologyByExample.RayPowers.cofinal_of_top h_top | exact TopologyByExample.RayPowers.upper_of_top h_top'
  - id: no-bottom
    statement: '$A$ has no least element'
    lean: '¬ ∃ a : A, IsBot a'
    implies: [incomplete]
    implies_proof: 'TopologyByExample.RayPowers.incomplete_of_no_bot h_no_bottom'
  - id: no-top
    statement: '$A$ has no greatest element'
    lean: '¬ ∃ a : A, IsTop a'
    implies: [incomplete, not-reverse]
    implies_proof: 'by first | exact TopologyByExample.RayPowers.incomplete_of_no_top h_no_top | exact TopologyByExample.RayPowers.not_reverse h_no_top'
  - id: lower
    statement: 'every countable subset of $A$ is bounded below'
    lean: '∀ s : Set A, s.Countable → BddBelow s'
  - id: upper
    statement: 'every countable subset of $A$ is bounded above'
    lean: '∀ s : Set A, s.Countable → BddAbove s'
  - id: reverse
    statement: 'every nonempty subset of $A$ has a greatest element'
    lean: 'WellFoundedGT A'
  - id: not-reverse
    statement: 'some nonempty subset of $A$ has no greatest element'
    lean: '¬ WellFoundedGT A'
  - id: complete
    statement: 'every subset of $A$, including $\varnothing$, has a supremum'
    lean: '∀ s : Set A, ∃ a, IsLUB s a'
  - id: incomplete
    statement: 'some subset of $A$ has no supremum'
    lean: '¬ ∀ s : Set A, ∃ a, IsLUB s a'
  - id: transitive
    statement: 'the order automorphisms of $A$ act transitively'
    lean: '(TopologyByExample.RayPowers.TransitiveOrder A)'
lean:
  binders: '(I A : Type) [Infinite I] [LinearOrder A] [Nontrivial A]'
  space: TopologyByExample.RayPowers.Space I A
  module: TopologyByExample.Spaces.RayPowerWitnesses
forms:
  subject: an infinite power of a nondegenerate closed-ray space
---
## Definition

Let $I$ be an infinite set and $A$ a linear order with at least two
elements. Give $A$ its [closed-ray topology](../closed-ray-topologies/index.md),
in which the open sets are the upper sets. Give $X=A^I$ the product
topology. Thus a [basic neighbourhood](results/cylinders.md) of $x$
requires $y_i\ge x_i$ at finitely many indices $i$.

## Description

The [specialisation order](results/specialisation.md) on $X$ is the
pointwise order. Every nonempty open set is
[contractible](results/open-contraction.md), and the whole space is
both [hyperconnected](values/hyperconnected.md) and
[ultraconnected](values/ultraconnected.md).
The [fixed-point property](results/fixed.md) is equivalent to
completeness of $A$ as a lattice.

For countable $I$, lexicographic comparison gives $X$ an
[$\alpha$-left ordering](results/left-order.md). The same comparison works on
[any space continuously injected](../../theorems/closed-ray-power-injection.md)
into such a power.
[Spaces with a $G_\delta$-diagonal](../../theorems/closed-ray-power-diagonal.md)
admit such injections, giving an
[$\alpha$-left ordering of every Moore space](../../theorems/closed-ray-power-moore.md).
For uncountable $I$ even the existence of an
[$\alpha$-left ordering](results/left-order.md) fails.

Two order conditions govern [sequential compactness](results/sequence.md)
and the [Baire property](results/baire.md). The former asks for lower
bounds of countable subsets of $A$, the latter for upper bounds.
[Compactness](results/compact.md), [local compactness](results/local.md)
and the [Menger property](results/menger.md) all require a least
element, which also suffices. Without one the power is
[Lindelöf](results/lindelof.md) exactly when $I$ is countable and
$A$ has a countable coinitial subset.
