---
name: "Ordered sums of the type of $\\omega\\cdot\\mathbb{Z}$"
family: ordered-sums-of-blocks
hypothesis: [reduced, infinite, later-least, one-translation, no-fixed-point]
order: 2
witness:
  A: "([] : List TopologyByExample.OrderBlock)"
  N: "([] : List TopologyByExample.OrderBlock)"
  Z: "([TopologyByExample.OrderBlock.up] : List TopologyByExample.OrderBlock)"
  B: "([] : List TopologyByExample.OrderBlock)"
witness_proofs:
  reduced: "by decide"
  infinite: "by decide"
  later-least: "by decide"
  one-translation: "by decide"
  no-fixed-point: "by decide"
example: "the ordered sum $\\omega\\cdot\\mathbb{Z}$"
example_name: "the ordered sum $\\omega\\cdot\\mathbb{Z}$"
construction: base
lean:
  module: TopologyByExample.Theorems.BlockSumWords
forms:
  subject: "an ordered sum of the type of $\\omega\\cdot\\mathbb{Z}$"
---
## Definition

These are the [ordered sums of blocks](../../families/ordered-sums-of-blocks/index.md) $A+N\cdot\omega+Z\cdot\mathbb{Z}+B$ for which

* no block with a greatest element is immediately followed by a block with a least element, and $B$
  is empty if $N$ and $Z$ are,
* $N$ or $Z$ is nonempty, or some block is infinite,
* some block other than the first letter of $A$ has a least element,
* $\mathbb{Z}$ is not a letter of $N$ or of $Z$, and either $Z$ is empty and $\mathbb{Z}$ occurs
  exactly once in $A$ and $B$ together, or $Z$ is nonempty and $\mathbb{Z}$ does not occur in $A$
  or $B$, and
* every letter of $A$, $N$ and $B$ is $\mathbb{Z}$.

The example is $\omega\cdot\mathbb{Z}$, given by $Z=(\omega)$, with $A$, $N$ and $B$ empty.

## Description

Some element other than a least one has no immediate predecessor, so the topology is [not the Scott
topology](../../families/ordered-sums-of-blocks/values/not-scott.md).

By the [description of the
homeomorphisms](../../families/ordered-sums-of-blocks/results/homeomorphisms.md) and the result on
[translations](../../families/ordered-sums-of-blocks/results/translations.md), the homeomorphisms
of the example are the shifts of the blocks. Some point has [trivial
stabiliser](../../families/ordered-sums-of-blocks/values/not-nontrivial-point-stabilizers.md) and
some homeomorphism [has no fixed
point](../../families/ordered-sums-of-blocks/values/not-homeomorphism-fixed-point-property.md).
