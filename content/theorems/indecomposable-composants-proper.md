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

Every [composant](composants-dense.md) of a compact connected second
countable Hausdorff indecomposable space is proper.

## Proof

Each composant is a
[countable union of proper compact connected sets](composants-countable-compact-union.md).
Every nonempty term is
[nowhere dense](indecomposable-subcontinua-nowhere-dense.md); an empty
term is nowhere dense as well. A compact Hausdorff space is a Baire
space. Thus this union has empty interior and cannot equal the nonempty
space. $\blacksquare$
