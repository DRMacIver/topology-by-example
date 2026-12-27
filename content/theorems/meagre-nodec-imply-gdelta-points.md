---
name: 'Points of a meagre nodec space'
kind: implication
hypotheses: [nodec, ~second-category]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.NodecSpace.isGδ_of_meagre
lean_proof: fun x ↦ TopologyByExample.NodecSpace.isGδ_of_meagre h1 (not_not.mp h2) {x}
---
## Statement

Every [nodec](../properties/nodec.md) space that is
[meagre in itself](../properties/second-category.md) has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Apply the [result for all subsets](meagre-nodec-subsets-gdelta.md)
to the singletons. $\blacksquare$
