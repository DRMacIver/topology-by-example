---
name: Meagre locally Hausdorff spaces are nowhere locally compact
kind: implication
hypotheses: [locally-hausdorff, ~second-category]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.CompactCharts.nowhere_of_locallyHausdorff
lean_proof: "TopologyByExample.CompactCharts.nowhere_of_locallyHausdorff (not_not.mp h2)"
---
## Statement

A [locally Hausdorff](../properties/locally-hausdorff.md) space
[meagre in itself](../properties/second-category.md) is
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Every Hausdorff neighbourhood is [preregular](t2-implies-r1.md).
Apply the [compact interior obstruction](meagre-preregular-neighbourhoods.md).
$\blacksquare$
