---
name: "Ordered sums of the type of $\\mathbb{Z}+\\omega$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, no-greatest, later-least, translations, one-translation, fixed-block]
order: 3
witness:
  A: "([TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  translations: "by decide"
  one-translation: "by decide"
  fixed-block: "by decide"
example: "the ordered sum $\\mathbb{Z}+\\omega$"
example_name: "the ordered sum $\\mathbb{Z}+\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}+\\omega$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has no least element,
* there is no last block, or the last block has no greatest element,
* some block other than the first has a least element,
* some block is $\mathbb{Z}$,
* exactly one block is $\mathbb{Z}$, and
* some block is not $\mathbb{Z}$.

The example is $\mathbb{Z}+\omega$, given by $A=(\mathbb{Z}, \omega)$.

## Description

The order has neither a least nor a greatest element, so the space is [not
compact](../../families/finite-ordered-sums-of-blocks/values/not-compact.md) and has [no generic
point](../../families/finite-ordered-sums-of-blocks/values/not-has-generic-point.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the translations of the block $\mathbb{Z}$, extended by the identity. The space
is [not rigid](../../families/finite-ordered-sums-of-blocks/values/not-rigid.md); some point has
[trivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md);
and every homeomorphism [has a fixed
point](../../families/finite-ordered-sums-of-blocks/values/homeomorphism-fixed-point-property.md).
