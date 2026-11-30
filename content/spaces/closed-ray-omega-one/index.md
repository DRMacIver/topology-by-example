---
name: Closed-ray topology on a set with a least element in which every countable subset is bounded
aliases: [closed-ray topology on $\omega_1$, right closed-ray topology on $\omega_1$, upper set topology on $\omega_1$]
family: closed-ray-topologies
hypothesis: [has-bot, no-top, countable-bounded]
hypothesis_phrase: '$X$ has a least element but no greatest element, and every countable subset of $X$ has an upper bound'
order: 2
witness: {X: "TopologyByExample.OmegaOne"}
witness_proofs:
  has-bot: "⟨⊥, isBot_bot⟩"
  countable-bounded: "fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs"
example: 'the first uncountable ordinal $\omega_1$'
example_name: 'the closed-ray topology on $\omega_1$'
cross_ids:
  pi-base: S000220
construction: base
lean:
  module: TopologyByExample.Theorems.ClosedRayTopologies
forms:
  subject: the closed-ray topology on a set with a least element in which every countable subset is bounded
---
## Definition

The space is the [closed-ray topology](../../families/closed-ray-topologies/index.md) on the first
uncountable ordinal $\omega_1$, the set of countable ordinals, with its usual order: the open sets
are the upper sets. The order has a least element $0$ and no greatest element, and every countable
subset has an upper bound, since a countable set of countable ordinals has a countable supremum.
Since every nonempty set of ordinals has a least element, the open sets are $\emptyset$ and the
tails $[\alpha, \omega_1)$, $\alpha < \omega_1$.

Every property of this space recorded here follows from three facts about the order alone (a least
element, no greatest element, and an upper bound for every countable subset), so the same holds of
the closed-ray topology on any linearly ordered set with these three properties.

## Description

The space is [compact](../../families/closed-ray-topologies/values/compact.md), since the only open
set containing the least element is the whole space. It is
[not separable](../../families/closed-ray-topologies/values/not-separable.md): a countable set has an
upper bound $b$, and a closed ray above $b$ misses it. For the same reason it is
[a Baire space](../../families/closed-ray-topologies/values/baire.md): the points of countably many
dense open sets chosen above a given point have a common upper bound, which lies in all of them.
Like every closed-ray topology it is
[hereditarily connected](../../families/closed-ray-topologies/values/hereditarily-connected.md) and
[an Alexandrov space](../../families/closed-ray-topologies/values/alexandrov.md), the closed ray at a
point being its smallest neighbourhood.
