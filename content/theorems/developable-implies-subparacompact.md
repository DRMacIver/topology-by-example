---
name: 'Developable spaces are subparacompact'
kind: implication
hypotheses: [developable]
conclusion: subparacompact
status: lean
lean: TopologyByExample.NetworkPairs.subpara_developable
---
## Statement

Developable spaces are subparacompact.

## Proof

A [development](development-discrete-closed-refinements.md) provides a
refinement of any open cover by countably many discrete families of
closed sets, together covering the space. Each such family is locally
finite and pairwise disjoint. For each family take an
[open cover refining the original cover](order-one-on-disjoint-closed-family.md)
of order one on the union of that family. This sequence witnesses
subparacompactness. $\blacksquare$
