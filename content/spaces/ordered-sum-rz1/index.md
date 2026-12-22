---
name: "Ordered sums of the type of $\\omega^*+\\mathbb{Z}+\\mathbf{1}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, greatest, later-least, translations, one-translation, rays]
order: 24
witness:
  A: "([TopologyByExample.OrderBlock.down, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  greatest: "by decide"
  later-least: "by decide"
  translations: "by decide"
  one-translation: "by decide"
  rays: "by decide"
example: "the ordered sum $\\omega^*+\\mathbb{Z}+\\mathbf{1}$"
example_name: "the ordered sum $\\omega^*+\\mathbb{Z}+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega^*+\\mathbb{Z}+\\mathbf{1}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has no least element,
* there is a last block, and it has a greatest element,
* some block other than the first has a least element,
* some block is $\mathbb{Z}$,
* exactly one block is $\mathbb{Z}$, and
* some block is $\omega$ or $\omega^*$.

The example is $\omega^*+\mathbb{Z}+\mathbf{1}$, given by $A=(\omega^*, \mathbb{Z}, \mathbf{1})$.

## Description

The order has a greatest element, which is a [generic
point](../../families/finite-ordered-sums-of-blocks/values/has-generic-point.md) of the space.
There is no least element, so the space is [not
compact](../../families/finite-ordered-sums-of-blocks/values/not-compact.md). Some element other
than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the translations of the block $\mathbb{Z}$, extended by the identity. The space
is [not rigid](../../families/finite-ordered-sums-of-blocks/values/not-rigid.md); some point has
[trivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md);
and there are [infinitely many
orbits](../../families/finite-ordered-sums-of-blocks/values/not-finitely-many-orbits.md).
