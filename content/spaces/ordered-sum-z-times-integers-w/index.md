---
name: "Ordered sums of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-least, no-greatest, later-least, integers-repeated-both-ways, rays, fixed-block]
order: 9
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
  B: "([TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-least: "by decide"
  no-greatest: "by decide"
  later-least: "by decide"
  integers-repeated-both-ways: "by decide"
  rays: "by decide"
  fixed-block: "by decide"
example: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega$"
example_name: "the ordered sum $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbb{Z}\\cdot\\mathbb{Z}+\\omega$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* $A$, $N$ and $Z$ are not all empty, and no first block with a least element exists,
* there is no last block, or the last block has no greatest element,
* some block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is a letter of $Z$,
* some block is $\omega$ or $\omega^*$, and
* some letter of $A$, $N$ or $B$ is not $\mathbb{Z}$.

The example is $\mathbb{Z}\cdot\mathbb{Z}+\omega$, given by $Z=(\mathbb{Z})$, $B=(\omega)$, with
$A$ and $N$ empty.

## Description

The order has neither a least nor a greatest element, so the space is [not
compact](../../families/ordered-sums-of-blocks/values/not-compact.md) and has [no generic
point](../../families/ordered-sums-of-blocks/values/not-has-generic-point.md). Some element other
than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md), a homeomorphism
of the example shifts the blocks of $\mathbb{Z}\cdot\mathbb{Z}$ by a whole number of copies of
$\mathbb{Z}$, maps every other block to itself, and translates each block $\mathbb{Z}$. The
homeomorphism group is [not
abelian](../../families/ordered-sums-of-blocks/values/not-abelian-homeomorphism-group.md); there
are [infinitely many
orbits](../../families/ordered-sums-of-blocks/values/not-finitely-many-orbits.md); and every
homeomorphism [has a fixed
point](../../families/ordered-sums-of-blocks/values/homeomorphism-fixed-point-property.md).
