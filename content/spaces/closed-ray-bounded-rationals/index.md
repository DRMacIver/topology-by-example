---
name: Closed-ray topology on a countable set with a least and a greatest element, not conversely well-ordered
aliases: ['closed-ray topology on $[0, 1] \cap \mathbb{Q}$', 'right closed-ray topology on the rationals in the unit interval', 'closed-ray topology on $\omega + 1$']
family: closed-ray-topologies
hypothesis: [has-bot, has-top, not-reverse-well-ordered, countable]
hypothesis_phrase: '$X$ is countable, has a least and a greatest element, and some nonempty subset of $X$ has no greatest element'
order: 1
witness: {X: "Set.Icc (0 : ℚ) 1"}
witness_proofs:
  has-bot: TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  has-top: TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  not-reverse-well-ordered: TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
example: 'the rational points of the unit interval, $[0, 1] \cap \mathbb{Q}$'
example_name: 'the closed-ray topology on $[0, 1] \cap \mathbb{Q}$'
cross_ids:
  pi-base: S000150
construction: base
lean:
  module: TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
forms:
  subject: the closed-ray topology on a countable set with a least and a greatest element, not conversely well-ordered
---
## Definition

The space is the [closed-ray topology](../../families/closed-ray-topologies/index.md) on the set
$X = [0, 1] \cap \mathbb{Q}$ of rational numbers between $0$ and $1$, with its usual order: the open
sets are the upper sets. The set $X$ is countable and has a least element $0$ and a greatest
element $1$, and the nonempty set of rationals in $X$ below $1$ has no greatest element.

Every property of this space recorded here follows from these four facts about the order alone,
so the same holds of the closed-ray topology on any countable linearly ordered set with a least
and a greatest element, some nonempty subset of which has no greatest element. Another such order is the ordinal
$\omega + 1 = \{0, 1, 2, \dots, \omega\}$, in which the set of natural numbers has no greatest
element.

## Description

The space is [compact](../../families/closed-ray-topologies/values/compact.md), since the only
open set containing the least element is the whole space, and
[second countable](../../families/closed-ray-topologies/values/second-countable.md), the countably
many closed rays forming a base. Every set is bounded above by the greatest element, so the space
is [a Baire space](../../families/closed-ray-topologies/values/baire.md). Yet the space is
[not scattered](../../families/closed-ray-topologies/values/not-scattered.md): a point of a nonempty set with
no greatest element, such as the rationals below $1$, is never isolated in it.
