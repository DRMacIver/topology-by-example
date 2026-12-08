---
name: Connected locally compact countable dense homogeneous Polish spaces are bihomogeneous
kind: implication
hypotheses:
- completely-metrizable
- separable
- connected
- locally-compact
- countable-dense-homogeneous
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_bihomogeneous
---
## Statement

Every [connected](../properties/connected.md), [locally compact](../properties/locally-compact.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md), [completely metrizable](../properties/completely-metrizable.md), [separable](../properties/separable.md) space is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

If the space has a cut point then local connectedness and homogeneity force linear orderability and hence bihomogeneity; otherwise the off-diagonal square is connected and Effros's open orbit theorem together with countable dense homogeneity shows that it forms a single orbit under the homeomorphism group. $\blacksquare$
