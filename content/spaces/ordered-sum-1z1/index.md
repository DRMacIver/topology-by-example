---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, later-least, one-translation, points-and-integers]
order: 16
witness:
  A: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  later-least: "by decide"
  one-translation: "by decide"
  points-and-integers: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has a least element,
* some block other than the first has a least element,
* exactly one block is $\mathbb{Z}$, and
* every block is $\mathbf{1}$ or $\mathbb{Z}$.

The example is $\mathbf{1}+\mathbb{Z}+\mathbf{1}$, given by $A=(\mathbf{1}, \mathbb{Z},
\mathbf{1})$.

## Description

The order has a least element, so the space is
[compact](../../families/finite-ordered-sums-of-blocks/values/compact.md). Some element other than
a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the translations of the block $\mathbb{Z}$, extended by the identity. Some point
has [trivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md)
and there are [finitely many
orbits](../../families/finite-ordered-sums-of-blocks/values/finitely-many-orbits.md).
