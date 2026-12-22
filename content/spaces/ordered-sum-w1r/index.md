---
name: "Ordered sums of the type of $\\omega+\\mathbf{1}+\\omega^*$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, later-least, not-well-ordered, no-translations, complete]
order: 21
witness:
  A: "([TopologyByExample.OrderBlock.up, TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  later-least: "by decide"
  not-well-ordered: "by decide"
  no-translations: "by decide"
  complete: "by decide"
example: "the ordered sum $\\omega+\\mathbf{1}+\\omega^*$"
example_name: "the ordered sum $\\omega+\\mathbf{1}+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega+\\mathbf{1}+\\omega^*$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* some block other than the first has a least element,
* some block has no least element,
* no block is $\mathbb{Z}$, and
* there is a first block, and it has a least element; the last block has a greatest element; and of
  any two consecutive blocks, the first has a greatest element or the second a least.

The example is $\omega+\mathbf{1}+\omega^*$, given by $A=(\omega, \mathbf{1}, \omega^*)$.

## Description

Every nonempty subset has a least upper bound, there is a least element, and the space has the
[fixed-point
property](../../families/finite-ordered-sums-of-blocks/values/fixed-point-property.md). Some
element other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md). The order is not a
well-order, so the space is [not
Noetherian](../../families/finite-ordered-sums-of-blocks/values/not-noetherian.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), the identity is
the only homeomorphism of the example. The space is
[rigid](../../families/finite-ordered-sums-of-blocks/values/rigid.md).
