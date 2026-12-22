---
name: "Ordered sums of the type of $\\mathbb{Z}+\\mathbf{1}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, greatest, one-translation, points-and-integers]
order: 2
witness:
  A: "([TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  greatest: "by decide"
  one-translation: "by decide"
  points-and-integers: "by decide"
example: "the ordered sum $\\mathbb{Z}+\\mathbf{1}$"
example_name: "the ordered sum $\\mathbb{Z}+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}+\\mathbf{1}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has no least element,
* there is a last block, and it has a greatest element,
* exactly one block is $\mathbb{Z}$, and
* every block is $\mathbf{1}$ or $\mathbb{Z}$.

The example is $\mathbb{Z}+\mathbf{1}$, given by $A=(\mathbb{Z}, \mathbf{1})$.

## Description

The order has a greatest element, which is a [generic
point](../../families/finite-ordered-sums-of-blocks/values/has-generic-point.md) of the space.
There is no least element, so the space is [not
compact](../../families/finite-ordered-sums-of-blocks/values/not-compact.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the translations of the block $\mathbb{Z}$, extended by the identity. Some point
has [trivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md)
and there are [finitely many
orbits](../../families/finite-ordered-sums-of-blocks/values/finitely-many-orbits.md).
