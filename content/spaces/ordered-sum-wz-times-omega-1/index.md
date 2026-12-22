---
name: "Ordered sums of the type of $(\\omega+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
family: omega-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, greatest, later-least, infinitely-many-integers, gap]
order: 14
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.up, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  greatest: "by decide"
  later-least: "by decide"
  infinitely-many-integers: "by decide"
  gap: "by decide"
example: "the ordered sum $(\\omega+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
example_name: "the ordered sum $(\\omega+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $(\\omega+\\mathbb{Z})\\cdot\\omega+\\mathbf{1}$"
---
## Definition

These are the [ordered sums of blocks](../../families/omega-ordered-sums-of-blocks/index.md) $A+N\cdot\omega+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ is,
* $N$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has a least element,
* there is a last block, and it has a greatest element,
* some block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $N$, and
* among the blocks given by $A$ and $N$ there are two consecutive ones of which the first has no
  greatest element and the second has no least element.

The example is $(\omega+\mathbb{Z})\cdot\omega+\mathbf{1}$, given by $N=(\omega, \mathbb{Z})$,
$B=(\mathbf{1})$, with $A$ empty.

## Description

The order has a least and a greatest element, so the space is
[compact](../../families/omega-ordered-sums-of-blocks/values/compact.md) and has a [generic
point](../../families/omega-ordered-sums-of-blocks/values/has-generic-point.md). The order has a
gap between two consecutive blocks, and the space [lacks the fixed-point
property](../../families/omega-ordered-sums-of-blocks/values/not-fixed-point-property.md). Some
element other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/omega-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the infinitely
many blocks $\mathbb{Z}$. The homeomorphism group is
[abelian](../../families/omega-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
[uncountable](../../families/omega-ordered-sums-of-blocks/values/not-countable-homeomorphism-group.md).
