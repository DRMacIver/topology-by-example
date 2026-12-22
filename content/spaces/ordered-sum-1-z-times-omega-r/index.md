---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}\\cdot\\omega+\\omega^*$"
family: omega-ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, greatest, no-later-least, infinitely-many-integers]
order: 15
witness:
  A: "([TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  greatest: "by decide"
  no-later-least: "by decide"
  infinitely-many-integers: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}\\cdot\\omega+\\omega^*$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}\\cdot\\omega+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}\\cdot\\omega+\\omega^*$"
---
## Definition

These are the [ordered sums of blocks](../../families/omega-ordered-sums-of-blocks/index.md) $A+N\cdot\omega+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ is,
* $N$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has a least element,
* there is a last block, and it has a greatest element,
* no block other than the first letter of $A$ has a least element, and
* $\mathbb{Z}$ is a letter of $N$.

The example is $\mathbf{1}+\mathbb{Z}\cdot\omega+\omega^*$, given by $A=(\mathbf{1})$,
$N=(\mathbb{Z})$, $B=(\omega^*)$.

## Description

The order has a least and a greatest element, so the space is
[compact](../../families/omega-ordered-sums-of-blocks/values/compact.md) and has a [generic
point](../../families/omega-ordered-sums-of-blocks/values/has-generic-point.md). Every element
other than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/omega-ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the infinitely
many blocks $\mathbb{Z}$. The homeomorphism group is
[abelian](../../families/omega-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
[uncountable](../../families/omega-ordered-sums-of-blocks/values/not-countable-homeomorphism-group.md).
