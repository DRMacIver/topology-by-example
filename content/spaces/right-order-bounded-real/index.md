---
name: Right order topology on a set of reals with a least and a greatest element, not conversely well-ordered
aliases: ['right order topology on $\omega + 1$', 'right order topology on $[0, 1]$']
family: right-order-topologies
hypothesis: [has-bot, has-top, not-reverse-well-ordered, embeds-in-reals]
hypothesis_phrase: "$X$ is order-isomorphic to a subset of the real line, has a least and a greatest element, and some nonempty subset of $X$ has no greatest element"
order: 4
witness: {X: "WithTop ℕ"}
witness_proofs:
  has-bot: "⟨⊥, isBot_bot⟩"
  has-top: "⟨⊤, isTop_top⟩"
  not-reverse-well-ordered: TopologyByExample.RightOrderTopologies.withTopNat_not_wellFoundedGT
  embeds-in-reals: TopologyByExample.RightOrderTopologies.withTopNat_exists_strictMono
example: 'the ordinal $\omega + 1$'
cross_ids:
  steen-seebach: [49]
  pi-base: [S000160, S000167, S000159, S000151]
construction: base
lean:
  module: TopologyByExample.Theorems.RightOrderTopologies
references:
  - {source: steen-seebach-2e, locator: "Example 49, p. 74", note: "the right order topology on a linearly ordered set"}
forms:
  subject: the right order topology on a set of reals with a least and a greatest element, not conversely well-ordered
---
## Definition

The [right order topology](../../families/right-order-topologies/index.md) on a linearly ordered
set $X$ that is order-isomorphic to a subset of the real line, has a least and a greatest element,
and has a nonempty subset with no greatest element. The example is the ordinal
$\omega + 1 = \{0, 1, 2, \dots, \omega\}$, in which $\{0, 1, 2, \dots\}$ has no greatest element.
The closed interval $[0, 1]$ and its rational points are other examples.

## Description

The space is [compact](../../families/right-order-topologies/values/compact.md), since $X$ has a
least element, and
[second countable](../../families/right-order-topologies/values/second-countable.md), since $X$
embeds in the real line. Its greatest element lies in every nonempty open set, so a set containing it
is dense and not nowhere dense; hence no countable family of nowhere dense sets covers the space,
and it is
[of second category](../../families/right-order-topologies/values/second-category.md). Yet it is
[not scattered](../../families/right-order-topologies/values/not-scattered.md). So, unlike the
[right order topology on the natural numbers](../right-order-naturals/index.md), it is of second
category, and unlike the [finite chains](../right-order-reverse-well-ordered/index.md) it is not
scattered.
