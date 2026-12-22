---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbb{Z}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, no-greatest, later-least, two-translations, rays]
order: 28
witness:
  A: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.up, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  two-translations: "by decide"
  rays: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbb{Z}$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbb{Z}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* there is a first block, and it has a least element,
* there is no last block, or the last block has no greatest element,
* some block other than the first has a least element,
* at least two blocks are $\mathbb{Z}$, and
* some block is $\omega$ or $\omega^*$.

The example is $\mathbf{1}+\mathbb{Z}+\omega+\mathbb{Z}$, given by $A=(\mathbf{1}, \mathbb{Z},
\omega, \mathbb{Z})$.

## Description

The order has a least element, so the space is
[compact](../../families/finite-ordered-sums-of-blocks/values/compact.md). There is no greatest
element, so the space has [no generic
point](../../families/finite-ordered-sums-of-blocks/values/not-has-generic-point.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/finite-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the two blocks
$\mathbb{Z}$. The homeomorphism group is
[countable](../../families/finite-ordered-sums-of-blocks/values/countable-homeomorphism-group.md);
every point has a [nontrivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/nontrivial-point-stabilizers.md);
and there are [infinitely many
orbits](../../families/finite-ordered-sums-of-blocks/values/not-finitely-many-orbits.md).
