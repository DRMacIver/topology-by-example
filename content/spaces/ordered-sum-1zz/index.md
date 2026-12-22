---
name: "Ordered sums of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}$"
family: finite-ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-later-least, two-translations, points-and-integers, fixed-block]
order: 15
witness:
  A: "([TopologyByExample.OrderBlock.point, TopologyByExample.OrderBlock.int, TopologyByExample.OrderBlock.int] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-later-least: "by decide"
  two-translations: "by decide"
  points-and-integers: "by decide"
  fixed-block: "by decide"
example: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}$"
example_name: "the ordered sum $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\mathbf{1}+\\mathbb{Z}+\\mathbb{Z}$"
---
## Definition

These are the [finite ordered sums of blocks](../../families/finite-ordered-sums-of-blocks/index.md) of words $A$ for which

* no block with a greatest element is immediately followed by a block with a least element,
* some block is infinite,
* no block other than the first has a least element,
* at least two blocks are $\mathbb{Z}$,
* every block is $\mathbf{1}$ or $\mathbb{Z}$, and
* some block is not $\mathbb{Z}$.

The example is $\mathbf{1}+\mathbb{Z}+\mathbb{Z}$, given by $A=(\mathbf{1}, \mathbb{Z},
\mathbb{Z})$.

## Description

Every element other than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/finite-ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), a homeomorphism of
the example maps each block to itself, and is given by independent translations of the two blocks
$\mathbb{Z}$. The homeomorphism group is
[abelian](../../families/finite-ordered-sums-of-blocks/values/abelian-homeomorphism-group.md);
every point has a [nontrivial
stabiliser](../../families/finite-ordered-sums-of-blocks/values/nontrivial-point-stabilizers.md);
there are [finitely many
orbits](../../families/finite-ordered-sums-of-blocks/values/finitely-many-orbits.md); and every
homeomorphism [has a fixed
point](../../families/finite-ordered-sums-of-blocks/values/homeomorphism-fixed-point-property.md).
