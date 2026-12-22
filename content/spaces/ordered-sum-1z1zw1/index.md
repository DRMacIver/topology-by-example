---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbf{1}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, two-translations, rays, complete]
order: 33
witness:
  A: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.up, TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  two-translations: "by decide"
  rays: "by decide"
  complete: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbf{1}$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbf{1}+\\mathbb{Z}+\\omega+\\mathbf{1}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* at least two blocks are $\mathbb{Z}$,
* some block is $\omega$ or $\omega^*$, and
* there is a first block, and it has a least element; the last block has a greatest element; and of
  any two consecutive blocks, the first has a greatest element or the second a least.

The example is $\mathbf{1}+\mathbb{Z}+\mathbf{1}+\mathbb{Z}+\omega+\mathbf{1}$, given by
$A=(\mathbf{1}, \mathbb{Z}, \mathbf{1}, \mathbb{Z}, \omega, \mathbf{1})$.

## Description

Every nonempty subset has a least upper bound, there is a least element, and the space has the
[fixed-point
property](../../families/finite-ordered-sums-of-blocks/values/fixed-point-property.md).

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
