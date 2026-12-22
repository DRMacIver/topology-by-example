---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\omega^*$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, greatest, no-later-least, two-translations]
order: 26
witness:
  A: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  greatest: "by decide"
  no-later-least: "by decide"
  two-translations: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\omega^*$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}+\\omega^*$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has a least element,
* there is a last block, and it has a greatest element,
* no block other than the first has a least element, and
* at least two blocks are $\mathbb{Z}$.

The example is $\mathbf{1}+\mathbb{Z}+\mathbb{Z}+\omega^*$, given by $A=(\mathbf{1}, \mathbb{Z},
\mathbb{Z}, \omega^*)$.

## Description

The order has a least and a greatest element, so the space is
[compact](../../families/finite-ordered-sums-of-blocks/values/compact.md) and has a [generic
point](../../families/finite-ordered-sums-of-blocks/values/has-generic-point.md). Every element
other than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/finite-ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the two blocks
$\mathbb{Z}$. The homeomorphism group is
[countable](../../families/finite-ordered-sums-of-blocks/values/countable-homeomorphism-group.md)
and every point has a [nontrivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/nontrivial-point-stabilizers.md).
