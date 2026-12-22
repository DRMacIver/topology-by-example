---
name: "Ordered sums of the type of $(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, later-least, different-blocks, points-and-integers, no-fixed-point]
order: 4
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  later-least: "by decide"
  different-blocks: "by decide"
  points-and-integers: "by decide"
  no-fixed-point: "by decide"
example: "the ordered sum $(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
example_name: "the ordered sum $(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $(\\mathbf{1}+\\mathbb{Z})\\cdot\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* some block other than the first letter of $A$ has a least element,
* $Z$ is nonempty, and either $A$, $N$ and $B$ are not all empty or $Z$ contains $\mathbb{Z}$ and
  another letter,
* $N$ is empty, and every block is $\mathbf{1}$ or $\mathbb{Z}$, and
* every letter of $A$, $N$ and $B$ is $\mathbb{Z}$.

The example is $(\mathbf{1}+\mathbb{Z})\cdot\mathbb{Z}$, given by $Z=(\mathbf{1}, \mathbb{Z})$,
with $A$, $N$ and $B$ empty.

## Description

Some element other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks by a whole number of copies of $\mathbf{1}+\mathbb{Z}$ and
translates each block $\mathbb{Z}$. There are [finitely many
orbits](../../families/ordered-sums-of-blocks/values/finitely-many-orbits.md); some homeomorphism
[has no fixed
point](../../families/ordered-sums-of-blocks/values/not-homeomorphism-fixed-point-property.md); and
the space is [not homogeneous](../../families/ordered-sums-of-blocks/values/not-homogeneous.md).
