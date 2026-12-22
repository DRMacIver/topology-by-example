---
name: "Ordered sums of the type of $\\omega^*\\cdot\\omega$"
family: omega-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, no-greatest, no-later-least, no-translations]
order: 2
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  no-greatest: "by decide"
  no-later-least: "by decide"
  no-translations: "by decide"
example: "the ordered sum $\\omega^*\\cdot\\omega$"
example_name: "the ordered sum $\\omega^*\\cdot\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega^*\\cdot\\omega$"
---
## Definition

These are the [ordered sums of blocks](../../families/omega-ordered-sums-of-blocks/index.md) $A+N\cdot\omega+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ is,
* $N$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has no least element,
* there is no last block, or the last block has no greatest element,
* no block other than the first letter of $A$ has a least element, and
* no block is $\mathbb{Z}$.

The example is $\omega^*\cdot\omega$, given by $N=(\omega^*)$, with $A$ and $B$ empty.

## Description

The order has neither a least nor a greatest element, so the space is [not
compact](../../families/omega-ordered-sums-of-blocks/values/not-compact.md) and has [no generic
point](../../families/omega-ordered-sums-of-blocks/values/not-has-generic-point.md). Every element
other than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/omega-ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), the identity is
the only homeomorphism of the example. The space is
[rigid](../../families/omega-ordered-sums-of-blocks/values/rigid.md).
