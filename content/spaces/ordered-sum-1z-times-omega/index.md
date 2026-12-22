---
name: "Ordered sums of the type of $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega$"
family: omega-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, no-greatest, later-least, infinitely-many-integers]
order: 3
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  infinitely-many-integers: "by decide"
example: "the ordered sum $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega$"
example_name: "the ordered sum $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $(\\mathbf{1}+\\mathbb{Z})\\cdot\\omega$"
---
## Definition

These are the [ordered sums of blocks](../../families/omega-ordered-sums-of-blocks/index.md) $A+N\cdot\omega+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ is,
* $N$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has a least element,
* there is no last block, or the last block has no greatest element,
* some block other than the first letter of $A$ has a least element, and
* $\mathbb{Z}$ is a letter of $N$.

The example is $(\mathbf{1}+\mathbb{Z})\cdot\omega$, given by $N=(\mathbf{1}, \mathbb{Z})$, with
$A$ and $B$ empty.

## Description

The order has a least element, so the space is
[compact](../../families/omega-ordered-sums-of-blocks/values/compact.md). There is no greatest
element, so the space has [no generic
point](../../families/omega-ordered-sums-of-blocks/values/not-has-generic-point.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/omega-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the infinitely
many blocks $\mathbb{Z}$. The homeomorphism group is
[abelian](../../families/omega-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
[uncountable](../../families/omega-ordered-sums-of-blocks/values/not-countable-homeomorphism-group.md).
