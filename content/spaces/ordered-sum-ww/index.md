---
name: "Ordered sums of the type of $\\omega+\\omega$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-greatest, later-least, well-ordered]
order: 7
witness:
  A: "([TopologyByExample.OrderBlock.up, TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  well-ordered: "by decide"
example: "the ordered sum $\\omega+\\omega$"
example_name: "the ordered sum $\\omega+\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega+\\omega$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is no last block, or the last block has no greatest element,
* some block other than the first has a least element, and
* every block has a least element.

The example is $\omega+\omega$, given by $A=(\omega, \omega)$.

## Description

There is no greatest element, so the space has [no generic
point](../../families/finite-ordered-sums-of-blocks/values/not-has-generic-point.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md). The order is a
well-order, so the space is
[Noetherian](../../families/finite-ordered-sums-of-blocks/values/noetherian.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), the identity is
the only homeomorphism of the example.
