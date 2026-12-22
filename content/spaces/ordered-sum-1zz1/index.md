---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\mathbf{1}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, greatest, points-and-integers, gap]
order: 25
witness:
  A: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  greatest: "by decide"
  points-and-integers: "by decide"
  gap: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\mathbf{1}$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\mathbf{1}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has a least element,
* there is a last block, and it has a greatest element,
* every block is $\mathbf{1}$ or $\mathbb{Z}$, and
* there are two consecutive blocks of which the first has no greatest element and the second has no
  least element.

The example is $\mathbf{1}+\mathbb{Z}+\mathbb{Z}+\mathbf{1}$, given by $A=(\mathbf{1}, \mathbb{Z},
\mathbb{Z}, \mathbf{1})$.

## Description

The order has a least and a greatest element, so the space is
[compact](../../families/finite-ordered-sums-of-blocks/values/compact.md) and has a [generic
point](../../families/finite-ordered-sums-of-blocks/values/has-generic-point.md). The order has a
gap between two consecutive blocks, and the space [lacks the fixed-point
property](../../families/finite-ordered-sums-of-blocks/values/not-fixed-point-property.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the two blocks
$\mathbb{Z}$. The homeomorphism group is
[abelian](../../families/finite-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
there are [finitely many
orbits](../../families/finite-ordered-sums-of-blocks/values/finitely-many-orbits.md).
