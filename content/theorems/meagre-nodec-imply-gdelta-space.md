---
name: 'Meagre nodec spaces are $G_\delta$ spaces'
kind: implication
hypotheses: [nodec, ~second-category]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.NodecSpace.gDeltaSpace
lean_proof: TopologyByExample.NodecSpace.gDeltaSpace h1 (not_not.mp h2)
---
## Statement

Every [nodec](../properties/nodec.md) space that is
[meagre in itself](../properties/second-category.md) is a
[$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Every closed set is $G_\delta$ because in this case
[every subset is $G_\delta$](meagre-nodec-subsets-gdelta.md). $\blacksquare$
