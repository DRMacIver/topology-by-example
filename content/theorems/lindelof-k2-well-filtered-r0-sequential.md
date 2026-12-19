---
name: Sequentiality in hereditarily Lindelöf well-filtered compactly generated R₀ spaces
kind: implication
hypotheses: [k2-space, well-filtered, r0, hereditarily-lindelof]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_of_wellFiltered_r0
lean_proof: "@TopologyByExample.CompactRadialLayers.sequential_of_wellFiltered_r0 X t h1 h2 h3 h4"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[well-filtered](../properties/well-filtered.md)
[compactly generated](../properties/k2-space.md)
[R₀](../properties/r0.md) space is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. By hereditary Lindelöfness, its
[intersection with every compact set is compact](sequentially-closed-compact-intersections.md).
The [compact intersection criterion](compact-tests-well-filtered-r0.md)
now gives closedness of $A$. $\blacksquare$
