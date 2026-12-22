---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, greatest, no-later-least, integers-repeated-both-ways]
order: 22
witness:
  A: "([TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  greatest: "by decide"
  no-later-least: "by decide"
  integers-repeated-both-ways: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has a least element,
* there is a last block, and it has a greatest element,
* no block other than the first letter of $A$ has a least element, and
* $\mathbb{Z}$ is a letter of $Z$.

The example is $\mathbf{1}+\mathbb{Z}\cdot\mathbb{Z}+\omega^*$, given by $A=(\mathbf{1})$,
$Z=(\mathbb{Z})$, $B=(\omega^*)$, with $N$ empty.

## Description

The order has a least and a greatest element, so the space is
[compact](../../families/ordered-sums-of-blocks/values/compact.md) and has a [generic
point](../../families/ordered-sums-of-blocks/values/has-generic-point.md). Every element other than
a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $\mathbb{Z}\cdot\mathbb{Z}$ by a whole number of copies of
$\mathbb{Z}$, maps every other block to itself, and translates each block $\mathbb{Z}$. The
homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md).
