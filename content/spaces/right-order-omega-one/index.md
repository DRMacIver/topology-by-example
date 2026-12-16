---
name: Right order topology on a set with a least element in which every countable subset is bounded
aliases: [right order topology on $\omega_1$, right open-ray topology on $\omega_1$]
family: right-order-topologies
hypothesis: [has-bot, no-top, countable-bounded, countable-cofinal-below]
hypothesis_phrase: '$X$ has a least element but no greatest element, every countable subset of $X$ has an upper bound, and for every $x \in X$ the set of points below $x$ has a countable cofinal subset'
order: 6
witness: {X: "TopologyByExample.OmegaOne"}
witness_proofs:
  has-bot: "⟨⊥, isBot_bot⟩"
  countable-bounded: "fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs"
  countable-cofinal-below: TopologyByExample.RightOrderTopologies.omegaOne_countableCofinalBelow
example: 'the first uncountable ordinal $\omega_1$'
cross_ids:
  steen-seebach: [49]
  pi-base: S000221
construction: base
lean:
  module: TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
references:
  - {source: steen-seebach-2e, locator: "Example 49, p. 74", note: "the right order topology on a linearly ordered set"}
forms:
  subject: the right order topology on a set with a least element in which every countable subset is bounded
---
## Definition

The [right order topology](../../families/right-order-topologies/index.md) on a linearly ordered set
$X$ with a least element and no greatest element, in which every countable subset has an upper
bound and, for every $x \in X$, the set of points below $x$ has a countable cofinal subset. The
example is the first uncountable ordinal $\omega_1$, the set of countable ordinals: below each
countable ordinal there are only countably many, and every countable set of countable ordinals has
a countable supremum.

## Description

The space is [compact](../../families/right-order-topologies/values/compact.md), since $X$ has a
least element, and
[first countable](../../families/right-order-topologies/values/first-countable.md). It is
[not separable](../../families/right-order-topologies/values/not-separable.md): a countable set has
an upper bound $b$, and the nonempty open ray $(b, \to)$ misses it. For the same reason no countable
family of nowhere dense sets covers $X$, so the space is
[of second category](../../families/right-order-topologies/values/second-category.md). So it is a
compact, first countable,
[hyperconnected](../../theorems/hereditarily-connected-implies-hyperconnected.md) space that is not
separable.
