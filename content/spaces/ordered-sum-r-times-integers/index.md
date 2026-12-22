---
name: "Ordered sums of the type of $\\omega^*\\cdot\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, no-later-least, one-translation, rays, no-fixed-point]
order: 3
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.down] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  no-later-least: "by decide"
  one-translation: "by decide"
  rays: "by decide"
  no-fixed-point: "by decide"
example: "the ordered sum $\\omega^*\\cdot\\mathbb{Z}$"
example_name: "the ordered sum $\\omega^*\\cdot\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega^*\\cdot\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* no block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is not a letter of $N$ or of $Z$, and either $Z$ is empty and $\mathbb{Z}$ occurs
  exactly once in $A$ and $B$ together, or $Z$ is nonempty and $\mathbb{Z}$ does not occur in $A$
  or $B$,
* some block is $\omega$ or $\omega^*$, and
* every letter of $A$, $N$ and $B$ is $\mathbb{Z}$.

The example is $\omega^*\cdot\mathbb{Z}$, given by $Z=(\omega^*)$, with $A$, $N$ and $B$ empty.

## Description

Every element other than a least one has an immediate predecessor, so the topology is the [Scott
topology](../../families/ordered-sums-of-blocks/values/scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the shifts of the blocks. Some point has [trivial
stabiliser](../../families/ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md);
there are [infinitely many
orbits](../../families/ordered-sums-of-blocks/values/not-finitely-many-orbits.md); and some
homeomorphism [has no fixed
point](../../families/ordered-sums-of-blocks/values/not-homeomorphism-fixed-point-property.md).
