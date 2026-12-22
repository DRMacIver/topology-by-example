---
name: "Ordered sums of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, greatest, no-later-least, integers-repeated-both-ways]
order: 10
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  greatest: "by decide"
  no-later-least: "by decide"
  integers-repeated-both-ways: "by decide"
example: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
example_name: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega^*$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $A$, $N$ and $Z$ are not all empty, and no first block with a least element exists,
* there is a last block, and it has a greatest element,
* no block other than the first letter of $A$ has a least element, and
* $\mathbb{Z}$ is a letter of $Z$.

The example is $\mathbb{Z}\cdot\mathbb{Z}+\omega^*$, given by $Z=(\mathbb{Z})$, $B=(\omega^*)$,
with $A$ and $N$ empty.

## Description

The order has a greatest element, which is a [generic
point](../../families/ordered-sums-of-blocks/values/has-generic-point.md) of the space. There is no
least element, so the space is [not
compact](../../families/ordered-sums-of-blocks/values/not-compact.md). Every element other than a
least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $\mathbb{Z}\cdot\mathbb{Z}$ by a whole number of copies of
$\mathbb{Z}$, maps every other block to itself, and translates each block $\mathbb{Z}$. The
homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md).
