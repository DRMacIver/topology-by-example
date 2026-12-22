---
name: "Ordered sums of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-later-least, only-integers, integers-repeated-both-ways]
order: 1
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-later-least: "by decide"
  only-integers: "by decide"
  integers-repeated-both-ways: "by decide"
example: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}$"
example_name: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* no block other than the first letter of $A$ has a least element,
* $A$, $N$ and $B$ are empty, and every letter of $Z$ is $\mathbb{Z}$, and
* $\mathbb{Z}$ is a letter of $Z$.

The example is $\mathbb{Z}\cdot\mathbb{Z}$, given by $Z=(\mathbb{Z})$, with $A$, $N$ and $B$ empty.

## Description

Every element other than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks by a whole number of copies of $\mathbb{Z}$ and translates each
block $\mathbb{Z}$. The homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md) and the
space is [homogeneous](../../families/ordered-sums-of-blocks/values/homogeneous.md).
