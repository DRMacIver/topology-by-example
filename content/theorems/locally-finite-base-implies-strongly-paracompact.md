---
name: 'Star-finite refinements from a locally finite base'
kind: implication
hypotheses: [locally-finite-base]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.stronglyParacompact
---
## Statement

Every space with a [locally finite base](../properties/locally-finite-base.md)
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Given an open cover, retain those basic open sets which lie inside
a cover member and meet only finitely many basic open sets.
To see that they cover, intersect a cover member at $x$ with a
neighbourhood witnessing local finiteness at $x$. A basic open set
through $x$ inside the intersection is retained. The resulting
refinement is star-finite by construction. $\blacksquare$
