---
name: "Ordered sums of the type of $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
family: omega-ordered-sums-of-blocks
hypothesis: [reduced, infinite, infinitely-many-integers, complete]
order: 13
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  infinitely-many-integers: "by decide"
  complete: "by decide"
example: "the ordered sum $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
example_name: "the ordered sum $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
---
## Definition

These are the [ordered sums of blocks](../../families/omega-ordered-sums-of-blocks/index.md) $A+N\cdot\omega+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ is,
* $N$ is nonempty, or some block is infinite,
* $\mathbb{Z}$ is a letter of $N$, and
* $A$ or $N$ is nonempty, and the first block has a least element; there is a last block, and it
  has a greatest element; of any two consecutive blocks, the first has a greatest element or the
  second a least; the first letter of $B$, if any, has a least element; and $B$ is empty if $N$ is.

The example is $(\mathbf{1}+\mathbb{Z})\cdot\omega+\mathbf{1}$, given by $N=(\mathbf{1},
\mathbb{Z})$, $B=(\mathbf{1})$, with $A$ empty.

## Description

Every nonempty subset has a least upper bound, there is a least element, and the space has the
[fixed-point property](../../families/omega-ordered-sums-of-blocks/values/fixed-point-property.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the infinitely
many blocks $\mathbb{Z}$. The homeomorphism group is
[abelian](../../families/omega-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
[uncountable](../../families/omega-ordered-sums-of-blocks/values/not-countable-homeomorphism-group.md).
