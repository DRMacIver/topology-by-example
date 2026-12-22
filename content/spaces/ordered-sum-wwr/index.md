---
name: "Ordered sums of the type of $\\omega+\\omega+\\omega^*$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, greatest, later-least, no-translations, gap]
order: 22
witness:
  A: "([TopologyByExample.OrderBlock.up, TopologyByExample.OrderBlock.up, TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  greatest: "by decide"
  later-least: "by decide"
  no-translations: "by decide"
  gap: "by decide"
example: "the ordered sum $\\omega+\\omega+\\omega^*$"
example_name: "the ordered sum $\\omega+\\omega+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega+\\omega+\\omega^*$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has a least element,
* there is a last block, and it has a greatest element,
* some block other than the first has a least element,
* no block is $\mathbb{Z}$, and
* there are two consecutive blocks of which the first has no greatest element and the second has no
  least element.

The example is $\omega+\omega+\omega^*$, given by $A=(\omega, \omega, \omega^*)$.

## Description

The order has a least and a greatest element, so the space is
[compact](../../families/finite-ordered-sums-of-blocks/values/compact.md) and has a [generic
point](../../families/finite-ordered-sums-of-blocks/values/has-generic-point.md). The order has a
gap between two consecutive blocks, and the space [lacks the fixed-point
property](../../families/finite-ordered-sums-of-blocks/values/not-fixed-point-property.md). Some
element other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), the identity is
the only homeomorphism of the example. The space is
[rigid](../../families/finite-ordered-sums-of-blocks/values/rigid.md).
