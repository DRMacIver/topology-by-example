---
name: "Ordered sums of the type of $\\mathbb{Z}+\\omega^*$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, greatest, no-later-least, translations, one-translation]
order: 4
witness:
  A: "([TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  greatest: "by decide"
  no-later-least: "by decide"
  translations: "by decide"
  one-translation: "by decide"
example: "the ordered sum $\\mathbb{Z}+\\omega^*$"
example_name: "the ordered sum $\\mathbb{Z}+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}+\\omega^*$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has no least element,
* there is a last block, and it has a greatest element,
* no block other than the first has a least element,
* some block is $\mathbb{Z}$, and
* exactly one block is $\mathbb{Z}$.

The example is $\mathbb{Z}+\omega^*$, given by $A=(\mathbb{Z}, \omega^*)$.

## Description

The order has a greatest element, which is a [generic
point](../../families/finite-ordered-sums-of-blocks/values/has-generic-point.md) of the space.
There is no least element, so the space is [not
compact](../../families/finite-ordered-sums-of-blocks/values/not-compact.md). Every element other
than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/finite-ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the translations of the block $\mathbb{Z}$, extended by the identity. The space
is [not rigid](../../families/finite-ordered-sums-of-blocks/values/not-rigid.md) and some point has
[trivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md).
