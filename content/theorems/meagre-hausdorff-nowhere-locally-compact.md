---
name: "Compact sets in meagre Hausdorff spaces"
kind: implication
hypotheses: [t2, ~second-category]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.nowhereLocallyCompact_of_meagre
lean_proof: "TopologyByExample.nowhereLocallyCompact_of_meagre (not_not.mp h2)"
---
## Statement

Every [Hausdorff](../properties/t2.md) space that is
[meagre in itself](../properties/second-category.md) is
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

The interior of a compact set is open in a compact Hausdorff space
and hence is a Baire space. As an open subspace of the original
space it is also meagre in itself. It must therefore be empty. $\blacksquare$
