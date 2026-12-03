---
name: Composants of metric indecomposable continua are proper
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.composant_ne_univ
references:
- source: nadler-continuum-theory
  locator: 11.15, p. 204
---
## Statement

Every [composant](composants-dense.md) of a nonempty compact connected
[second-countable](../properties/second-countable.md)
[Hausdorff](../properties/t2.md) indecomposable space is a proper subset.

## Proof

Each composant is a
[countable union of proper compact connected sets](composants-countable-compact-union.md).
Every nonempty term is
[nowhere dense](indecomposable-subcontinua-nowhere-dense.md), and any empty
term is nowhere dense as well; moreover, every compact subset of a Hausdorff
space is closed. Because a compact Hausdorff space is a
[Baire](../properties/baire.md) space, this countable union of closed nowhere
dense sets has empty interior and therefore cannot equal the nonempty space.
$\blacksquare$
