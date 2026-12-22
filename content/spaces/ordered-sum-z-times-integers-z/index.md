---
name: "Ordered sums of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, no-later-least, different-blocks, integers-repeated-both-ways, points-and-integers]
order: 7
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  no-later-least: "by decide"
  different-blocks: "by decide"
  integers-repeated-both-ways: "by decide"
  points-and-integers: "by decide"
example: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbb{Z}$"
example_name: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}+\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $A$, $N$ and $Z$ are not all empty, and no first block with a least element exists,
* no block other than the first letter of $A$ has a least element,
* $Z$ is nonempty, and either $A$, $N$ and $B$ are not all empty or $Z$ contains $\mathbb{Z}$ and
  another letter,
* $\mathbb{Z}$ is a letter of $Z$, and
* $N$ is empty, and every block is $\mathbf{1}$ or $\mathbb{Z}$.

The example is $\mathbb{Z}\cdot\mathbb{Z}+\mathbb{Z}$, given by $Z=(\mathbb{Z})$, $B=(\mathbb{Z})$,
with $A$ and $N$ empty.

## Description

There is no least element, so the space is [not
compact](../../families/ordered-sums-of-blocks/values/not-compact.md). Every element other than a
least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $\mathbb{Z}\cdot\mathbb{Z}$ by a whole number of copies of
$\mathbb{Z}$, maps every other block to itself, and translates each block $\mathbb{Z}$. The
homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md); there
are [finitely many orbits](../../families/ordered-sums-of-blocks/values/finitely-many-orbits.md);
and the space is [not
homogeneous](../../families/ordered-sums-of-blocks/values/not-homogeneous.md).
