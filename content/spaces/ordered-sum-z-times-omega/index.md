---
name: "Ordered sums of the type of $\\mathbb{Z}\\cdot\\omega$"
family: omega-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-later-least, infinitely-many-integers, no-fixed-point]
order: 1
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-later-least: "by decide"
  infinitely-many-integers: "by decide"
  no-fixed-point: "by decide"
example: "the ordered sum $\\mathbb{Z}\\cdot\\omega$"
example_name: "the ordered sum $\\mathbb{Z}\\cdot\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}\\cdot\\omega$"
---
## Definition

These are the [ordered sums of blocks](../../families/omega-ordered-sums-of-blocks/index.md) $A+N\cdot\omega+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ is,
* $N$ is nonempty, or some block is infinite,
* no block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $N$, and
* every block is $\mathbb{Z}$.

The example is $\mathbb{Z}\cdot\omega$, given by $N=(\mathbb{Z})$, with $A$ and $B$ empty.

## Description

Every element other than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/omega-ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the infinitely
many blocks $\mathbb{Z}$. Some homeomorphism [has no fixed
point](../../families/omega-ordered-sums-of-blocks/values/not-homeomorphism-fixed-point-property.md)
and the homeomorphism group is
[abelian](../../families/omega-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md) and
[uncountable](../../families/omega-ordered-sums-of-blocks/values/not-countable-homeomorphism-group.md).
