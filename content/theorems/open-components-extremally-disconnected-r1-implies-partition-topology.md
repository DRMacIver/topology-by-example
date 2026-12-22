---
name: Extremally disconnected R₁ spaces with open components have partition topologies
kind: implication
hypotheses: [open-components, extremally-disconnected, r1]
conclusion: partition-topology
status: lean
lean: TopologyByExample.QuotientImplications.partitionTopology_of_openComponents_extremallyDisconnected
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md) [R₁](../properties/r1.md) space with [open components](../properties/open-components.md) has a [partition topology](../properties/partition-topology.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₁, [the space $X_0$ is Hausdorff](kolmogorov-quotient-r1.md). Like $X$, the quotient [has open components](kolmogorov-quotient-open-components.md) and [is extremally disconnected](kolmogorov-quotient-extremally-disconnected.md).

A Hausdorff space is [locally Hausdorff](t2-implies-locally-hausdorff.md), and an extremally disconnected locally Hausdorff space [is sequentially discrete](extremally-disconnected-locally-hausdorff-implies-sequentially-discrete.md). So $X_0$ is sequentially discrete, hence [totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). A locally Hausdorff space is [quasi-sober](locally-hausdorff-implies-quasi-sober.md), and a quasi-sober extremally disconnected space with open components [is locally contractible](quasi-sober-extremally-disconnected-open-components-implies-locally-contractible.md), hence [$LC$](locally-contractible-implies-lc.md) and so [locally path connected](lc-implies-locally-path-connected.md). A totally path disconnected locally path connected space [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). Hence $X_0$ is discrete, and therefore [$X$ has a partition topology](kolmogorov-quotient-partition-topology.md). $\blacksquare$
