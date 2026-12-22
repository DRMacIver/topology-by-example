---
name: Separable R₀ P-spaces have partition topologies
kind: implication
hypotheses: [separable, p-space, r0]
conclusion: partition-topology
status: lean
lean: TopologyByExample.QuotientImplications.partitionTopology_of_separable_pSpace
---
## Statement

Every [separable](../properties/separable.md) [R₀](../properties/r0.md) [P-space](../properties/p-space.md) has a [partition topology](../properties/partition-topology.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is R₀, [the space $X_0$ is T₁](kolmogorov-quotient-r0.md). Like $X$, the quotient [is separable](kolmogorov-quotient-separable.md) and [is a P-space](kolmogorov-quotient-p-space.md).

In the T₁ P-space $X_0$ [countable sets are closed](t1-p-space-implies-countable-sets-closed.md), so separability makes $X_0$ [countable](separable-countable-sets-closed-implies-countable.md). A T₁ P-space is also [countable dense homogeneous](t1-p-space-implies-countable-dense-homogeneous.md), and [a countable space that is not discrete is not countable dense homogeneous](countable-not-discrete-not-cdh.md). Hence $X_0$ is discrete, and therefore [$X$ has a partition topology](kolmogorov-quotient-partition-topology.md). $\blacksquare$
