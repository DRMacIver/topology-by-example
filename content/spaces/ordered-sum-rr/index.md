---
name: "Ordered sums of the type of $\\omega^*+\\omega^*$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, later-reversed, reverse-well-ordered]
order: 10
witness:
  A: "([TopologyByExample.OrderBlock.down, TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  later-reversed: "by decide"
  reverse-well-ordered: "by decide"
example: "the ordered sum $\\omega^*+\\omega^*$"
example_name: "the ordered sum $\\omega^*+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega^*+\\omega^*$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has no least element,
* some block other than the first is $\omega^*$, and
* every block has a greatest element.

The example is $\omega^*+\omega^*$, given by $A=(\omega^*, \omega^*)$.

## Description

There is no least element, so the space is [not
compact](../../families/finite-ordered-sums-of-blocks/values/not-compact.md). Every nonempty subset
has a greatest element, so the space is
[quasi-sober](../../families/finite-ordered-sums-of-blocks/values/quasi-sober.md). A point together
with a later block $\omega^*$ is an infinite compact set, so the space is [not
anticompact](../../families/finite-ordered-sums-of-blocks/values/not-anticompact.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), the identity is
the only homeomorphism of the example.
