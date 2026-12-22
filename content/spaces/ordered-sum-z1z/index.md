---
name: "Ordered sums of the type of $\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, no-greatest, later-least, points-and-integers]
order: 13
witness:
  A: "([TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  points-and-integers: "by decide"
example: "the ordered sum $\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}$"
example_name: "the ordered sum $\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has no least element,
* there is no last block, or the last block has no greatest element,
* some block other than the first has a least element, and
* every block is $\mathbf{1}$ or $\mathbb{Z}$.

The example is $\mathbb{Z}+\mathbf{1}+\mathbb{Z}$, given by $A=(\mathbb{Z}, \mathbf{1},
\mathbb{Z})$.

## Description

The order has neither a least nor a greatest element, so the space is [not
compact](../../families/finite-ordered-sums-of-blocks/values/not-compact.md) and has [no generic
point](../../families/finite-ordered-sums-of-blocks/values/not-has-generic-point.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the two blocks
$\mathbb{Z}$. The homeomorphism group is
[abelian](../../families/finite-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
there are [finitely many
orbits](../../families/finite-ordered-sums-of-blocks/values/finitely-many-orbits.md).
