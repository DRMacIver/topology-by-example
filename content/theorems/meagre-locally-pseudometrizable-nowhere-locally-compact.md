---
name: Meagre locally pseudometrizable spaces are nowhere locally compact
kind: implication
hypotheses: [locally-pseudometrizable, ~second-category]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.CompactCharts.nowhere_of_locallyPseudoMetrizable
lean_proof: "TopologyByExample.CompactCharts.nowhere_of_locallyPseudoMetrizable (not_not.mp h2)"
---
## Statement

A [locally pseudometrizable](../properties/locally-pseudometrizable.md)
space [meagre in itself](../properties/second-category.md) is
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Pseudometrizable neighbourhoods are [regular](pseudometrizable-implies-regular.md)
and hence [preregular](regular-implies-r1.md). Apply the
[compact interior obstruction](meagre-preregular-neighbourhoods.md).
$\blacksquare$
