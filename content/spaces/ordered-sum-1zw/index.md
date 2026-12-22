---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}+\\omega$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, no-greatest, later-least, translations, one-translation]
order: 17
witness:
  A: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  translations: "by decide"
  one-translation: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\omega$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}+\\omega$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has a least element,
* there is no last block, or the last block has no greatest element,
* some block other than the first has a least element,
* some block is $\mathbb{Z}$, and
* exactly one block is $\mathbb{Z}$.

The example is $\mathbf{1}+\mathbb{Z}+\omega$, given by $A=(\mathbf{1}, \mathbb{Z}, \omega)$.

## Description

The order has a least element, so the space is
[compact](../../families/finite-ordered-sums-of-blocks/values/compact.md). There is no greatest
element, so the space has [no generic
point](../../families/finite-ordered-sums-of-blocks/values/not-has-generic-point.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the translations of the block $\mathbb{Z}$, extended by the identity. The space
is [not rigid](../../families/finite-ordered-sums-of-blocks/values/not-rigid.md) and some point has
[trivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md).
