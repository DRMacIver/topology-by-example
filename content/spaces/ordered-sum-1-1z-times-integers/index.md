---
name: "Ordered sums of the type of $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, least, no-greatest, later-least, integers-repeated-both-ways, points-and-integers]
order: 20
witness:
  A: "([TopologyByExample.OrderBlock.point] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  integers-repeated-both-ways: "by decide"
  points-and-integers: "by decide"
example: "the ordered sum $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
example_name: "the ordered sum $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $A$ or $N$ is nonempty, and the first block has a least element,
* there is no last block, or the last block has no greatest element,
* some block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $Z$, and
* $N$ is empty, and every block is $\mathbf{1}$ or $\mathbb{Z}$.

The example is $\mathbf{1}+(\mathbf{1}+\mathbb{Z})\cdot\mathbb{Z}$, given by $A=(\mathbf{1})$,
$Z=(\mathbf{1}, \mathbb{Z})$, with $N$ and $B$ empty.

## Description

The order has a least element, so the space is
[compact](../../families/ordered-sums-of-blocks/values/compact.md). There is no greatest element,
so the space has [no generic
point](../../families/ordered-sums-of-blocks/values/not-has-generic-point.md). Some element other
than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $(\mathbf{1}+\mathbb{Z})\cdot\mathbb{Z}$ by a whole number of
copies of $\mathbf{1}+\mathbb{Z}$, maps every other block to itself, and translates each block
$\mathbb{Z}$. The homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md) and there
are [finitely many orbits](../../families/ordered-sums-of-blocks/values/finitely-many-orbits.md).
