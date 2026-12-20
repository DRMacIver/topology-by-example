---
name: Finitely many components give finitely many clopen sets
kind: general
concerns: {properties: [connected]}
status: lean
lean: TopologyByExample.IndependentProjection.finiteClopens_of_finite_components
---
## Statement

A space with finitely many [connected components](../glossary/component-and-quasicomponent.md)
has only finitely many [clopen subsets](../glossary/clopen-set.md).

## Proof

Each component lies wholly inside or wholly outside a clopen set, since
otherwise the set and its complement would separate the component.
A clopen set is therefore determined by the components it meets, and
there are only finitely many subfamilies of the components. $\blacksquare$
