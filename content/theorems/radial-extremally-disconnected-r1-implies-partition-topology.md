---
name: Radial extremally disconnected R₁ spaces have partition topologies
kind: implication
hypotheses: [radial, extremally-disconnected, r1]
conclusion: partition-topology
status: lean
lean: TopologyByExample.QuotientImplications.partitionTopology_of_radial_extremallyDisconnected
---
## Statement

Every [radial](../properties/radial.md) [extremally disconnected](../properties/extremally-disconnected.md) [R₁](../properties/r1.md) space has a [partition topology](../properties/partition-topology.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [is radial](kolmogorov-quotient-radial.md) and [is extremally disconnected](kolmogorov-quotient-extremally-disconnected.md).

A radial extremally disconnected space [is locally connected](extremally-disconnected-radial-implies-locally-connected.md), so the components of $X_0$ are [open](locally-connected-implies-open-components.md). Having open components [passes back from $X_0$ to $X$](kolmogorov-quotient-open-components.md), so $X$ has a partition topology [by the case of open components](open-components-extremally-disconnected-r1-implies-partition-topology.md). $\blacksquare$
