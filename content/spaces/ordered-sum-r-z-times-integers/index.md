---
name: "Ordered sums of the type of $\\omega^*+\\mathbb{Z}\\cdot\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, no-greatest, no-later-least, integers-repeated-both-ways, fixed-block]
order: 14
witness:
  A: "([TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  no-greatest: "by decide"
  no-later-least: "by decide"
  integers-repeated-both-ways: "by decide"
  fixed-block: "by decide"
example: "the ordered sum $\\omega^*+\\mathbb{Z}\\cdot\\mathbb{Z}$"
example_name: "the ordered sum $\\omega^*+\\mathbb{Z}\\cdot\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega^*+\\mathbb{Z}\\cdot\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $A$, $N$ and $Z$ are not all empty, and no first block with a least element exists,
* there is no last block, or the last block has no greatest element,
* no block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $Z$, and
* some letter of $A$, $N$ or $B$ is not $\mathbb{Z}$.

The example is $\omega^*+\mathbb{Z}\cdot\mathbb{Z}$, given by $A=(\omega^*)$, $Z=(\mathbb{Z})$,
with $N$ and $B$ empty.

## Description

The order has neither a least nor a greatest element, so the space is [not
compact](../../families/ordered-sums-of-blocks/values/not-compact.md) and has [no generic
point](../../families/ordered-sums-of-blocks/values/not-has-generic-point.md). Every element other
than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $\mathbb{Z}\cdot\mathbb{Z}$ by a whole number of copies of
$\mathbb{Z}$, maps every other block to itself, and translates each block $\mathbb{Z}$. The
homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md) and every
homeomorphism [has a fixed
point](../../families/ordered-sums-of-blocks/values/homeomorphism-fixed-point-property.md).
