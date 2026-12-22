---
name: Ultranormal R₀ spaces with open components have partition topologies
kind: implication
hypotheses: [open-components, ultranormal, r0]
conclusion: partition-topology
status: lean
lean: TopologyByExample.QuotientImplications.partitionTopology_of_openComponents_ultranormal
---
## Statement

An [ultranormal](../properties/ultranormal.md) [R₀](../properties/r0.md) space with [open components](../properties/open-components.md) has a [partition topology](../properties/partition-topology.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [has open components](kolmogorov-quotient-open-components.md) and [is ultranormal](kolmogorov-quotient-ultranormal.md).

The space $X_0$ is ultranormal and T₁. It is therefore [normal](ultranormal-implies-normal.md), hence functionally Hausdorff by Urysohn's lemma. It is also [strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), hence [totally separated](functionally-hausdorff-strongly-zero-dimensional-implies-totally-separated.md) and so [totally disconnected](totally-separated-implies-totally-disconnected.md). A totally disconnected space with open components [is discrete](open-components-totally-disconnected-implies-discrete.md). Hence $X_0$ is discrete, and therefore [$X$ has a partition topology](kolmogorov-quotient-partition-topology.md). $\blacksquare$
