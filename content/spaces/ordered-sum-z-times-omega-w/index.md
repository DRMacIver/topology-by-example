---
name: "Ordered sums of the type of $\\mathbb{Z}\\cdot\\omega+\\omega$"
family: omega-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, no-greatest, later-least, infinitely-many-integers, fixed-block]
order: 6
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  infinitely-many-integers: "by decide"
  fixed-block: "by decide"
example: "the ordered sum $\\mathbb{Z}\\cdot\\omega+\\omega$"
example_name: "the ordered sum $\\mathbb{Z}\\cdot\\omega+\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}\\cdot\\omega+\\omega$"
---
## Definition

These are the [ordered sums of blocks](../../families/omega-ordered-sums-of-blocks/index.md) $A+N\cdot\omega+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ is,
* $N$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has no least element,
* there is no last block, or the last block has no greatest element,
* some block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $N$, and
* some block is not $\mathbb{Z}$.

The example is $\mathbb{Z}\cdot\omega+\omega$, given by $N=(\mathbb{Z})$, $B=(\omega)$, with $A$
empty.

## Description

The order has neither a least nor a greatest element, so the space is [not
compact](../../families/omega-ordered-sums-of-blocks/values/not-compact.md) and has [no generic
point](../../families/omega-ordered-sums-of-blocks/values/not-has-generic-point.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/omega-ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the infinitely
many blocks $\mathbb{Z}$. Every homeomorphism [has a fixed
point](../../families/omega-ordered-sums-of-blocks/values/homeomorphism-fixed-point-property.md)
and the homeomorphism group is
[abelian](../../families/omega-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
[uncountable](../../families/omega-ordered-sums-of-blocks/values/not-countable-homeomorphism-group.md).
