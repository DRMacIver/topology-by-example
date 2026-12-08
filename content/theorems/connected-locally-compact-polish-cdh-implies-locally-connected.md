---
name: Connected locally compact countable dense homogeneous Polish spaces are locally connected
kind: implication
hypotheses:
- completely-metrizable
- separable
- connected
- locally-compact
- countable-dense-homogeneous
conclusion: locally-connected
status: lean
lean: TopologyByExample.PolishSpaces.connected_locallyCompact_polish_cdh_locallyConnected
---
## Statement

Every [connected](../properties/connected.md), [locally compact](../properties/locally-compact.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md), [completely metrizable](../properties/completely-metrizable.md), [separable](../properties/separable.md) space is [locally connected](../properties/locally-connected.md).

## Proof

The homeomorphism group acts as a Polish group via the one-point compactification; Effros's open mapping theorem combined with boundary bumping and countable dense homogeneity forces connected neighbourhoods around every point. $\blacksquare$
