---
name: Homogeneity and separation in sharp amalgam bouquets
kind: transfer
operator: sharp-amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.separable]
  - [~result.homogeneous, arg1.locally-metrizable]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.LiphamSharp.locallyMetrizable_of_homogeneous
lean_proof: >-
  ⟨TopologyByExample.LiphamAmalgam.not_separableSpace X,
  TopologyByExample.LiphamSharp.locallyMetrizable_of_homogeneous X
  TopologyByExample.LiphamAmalgam.ports_closed TopologyByExample.LiphamAmalgam.exists_notMem,
  TopologyByExample.LiphamSharp.separation X _ _ TopologyByExample.LiphamAmalgam.ports_closed⟩
---
## Statement

For nonempty $X$, the [sharp amalgam bouquet](../operators/sharp-amalgam-bouquet.md)
is nonseparable, can be [homogeneous](../properties/homogeneous.md) only if $X$ is
[locally metrizable](../properties/locally-metrizable.md), preserves complete regularity
and reflects normality and [paracompactness](../properties/paracompact.md).

## Proof

Apply the [argument for sharp countable metric bridge bouquets](sharp-countable-metric-bridge-bouquet-symmetry.md)
with the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md) in place of
the tree. This is again a connected nondegenerate metrizable model with closed discrete ports.
The projection onto it rules out separability of the bouquet since the amalgam is
[nonseparable](../spaces/cantor-tree-metric-amalgam/separable.md). The same neighbourhoods
away from the ports and the same product neighbourhoods at points of $X$ give the other
conclusions. $\blacksquare$
