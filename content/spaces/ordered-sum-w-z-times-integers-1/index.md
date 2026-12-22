---
name: "Ordered sums of the type of $\\omega+\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbf{1}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, greatest, later-least, integers-repeated-both-ways, rays, gap]
order: 23
witness:
  A: "([TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  greatest: "by decide"
  later-least: "by decide"
  integers-repeated-both-ways: "by decide"
  rays: "by decide"
  gap: "by decide"
example: "the ordered sum $\\omega+\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbf{1}$"
example_name: "the ordered sum $\\omega+\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbf{1}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega+\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbf{1}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has a least element,
* there is a last block, and it has a greatest element,
* some block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $Z$,
* some block is $\omega$ or $\omega^*$, and
* among the blocks given by $A$ and $N$, or among those given by $Z$, there are two consecutive
  ones of which the first has no greatest element and the second has no least element.

The example is $\omega+\mathbb{Z}\cdot\mathbb{Z}+\mathbf{1}$, given by $A=(\omega)$,
$Z=(\mathbb{Z})$, $B=(\mathbf{1})$, with $N$ empty.

## Description

The order has a least and a greatest element, so the space is
[compact](../../families/ordered-sums-of-blocks/values/compact.md) and has a [generic
point](../../families/ordered-sums-of-blocks/values/has-generic-point.md). The order has a gap
between two consecutive blocks, and the space [lacks the fixed-point
property](../../families/ordered-sums-of-blocks/values/not-fixed-point-property.md). Some element
other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $\mathbb{Z}\cdot\mathbb{Z}$ by a whole number of copies of
$\mathbb{Z}$, maps every other block to itself, and translates each block $\mathbb{Z}$. The
homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md) and there
are [infinitely many
orbits](../../families/ordered-sums-of-blocks/values/not-finitely-many-orbits.md).
