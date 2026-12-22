---
name: "Ordered sums of the type of $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}+\\mathbf{1}+\\omega^*$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, integers-repeated-both-ways, rays, complete]
order: 25
witness:
  A: "([TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  integers-repeated-both-ways: "by decide"
  rays: "by decide"
  complete: "by decide"
example: "the ordered sum $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}+\\mathbf{1}+\\omega^*$"
example_name: "the ordered sum $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}+\\mathbf{1}+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}+\\mathbf{1}+\\omega^*$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $\mathbb{Z}$ is a letter of $Z$,
* some block is $\omega$ or $\omega^*$, and
* the first block has a least element and the last block a greatest; of any two consecutive blocks,
  the first has a greatest element or the second a least; the first letter of $B$, if any, has a
  least element; if $Z$ is nonempty, then $N$ is empty and the last letter of $A$ has a greatest
  element; and $B$ is empty if $N$ and $Z$ are.

The example is $\mathbf{1}+(\mathbf{1}+\mathbb{Z})\cdot\mathbb{Z}+\mathbf{1}+\omega^*$, given by
$A=(\mathbf{1})$, $Z=(\mathbf{1}, \mathbb{Z})$, $B=(\mathbf{1}, \omega^*)$, with $N$ empty.

## Description

Every nonempty subset has a least upper bound, there is a least element, and the space has the
[fixed-point property](../../families/ordered-sums-of-blocks/values/fixed-point-property.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $(\mathbf{1}+\mathbb{Z})\cdot\mathbb{Z}$ by a whole number of
copies of $\mathbf{1}+\mathbb{Z}$, maps every other block to itself, and translates each block
$\mathbb{Z}$. The homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md) and there
are [infinitely many
orbits](../../families/ordered-sums-of-blocks/values/not-finitely-many-orbits.md).
