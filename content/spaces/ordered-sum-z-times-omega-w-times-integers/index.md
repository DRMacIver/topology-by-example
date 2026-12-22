---
name: "Ordered sums of the type of $\\mathbb{Z}\\cdot\\omega+\\omega\\cdot\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, later-least, infinitely-many-integers, no-repeated-integers-both-ways, no-fixed-point]
order: 16
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  later-least: "by decide"
  infinitely-many-integers: "by decide"
  no-repeated-integers-both-ways: "by decide"
  no-fixed-point: "by decide"
example: "the ordered sum $\\mathbb{Z}\\cdot\\omega+\\omega\\cdot\\mathbb{Z}$"
example_name: "the ordered sum $\\mathbb{Z}\\cdot\\omega+\\omega\\cdot\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}\\cdot\\omega+\\omega\\cdot\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* some block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $N$ or of $Z$,
* $\mathbb{Z}$ is not a letter of $Z$, and
* every letter of $A$, $N$ and $B$ is $\mathbb{Z}$.

The example is $\mathbb{Z}\cdot\omega+\omega\cdot\mathbb{Z}$, given by $N=(\mathbb{Z})$,
$Z=(\omega)$, with $A$ and $B$ empty.

## Description

Some element other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $\omega\cdot\mathbb{Z}$ by a whole number of copies of
$\omega$, maps every other block to itself, and translates each block $\mathbb{Z}$. Some
homeomorphism [has no fixed
point](../../families/ordered-sums-of-blocks/values/not-homeomorphism-fixed-point-property.md) and
the homeomorphism group is
[abelian](../../families/ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
[uncountable](../../families/ordered-sums-of-blocks/values/not-countable-homeomorphism-group.md).
