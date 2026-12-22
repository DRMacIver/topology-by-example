---
name: One-dimensional semilocally simply connected separable locally path connected pseudometrizable spaces are locally contractible
kind: implication
hypotheses: [semilocally-simply-connected, pseudometrizable, separable, dim-at-most-one, locally-path-connected]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.QuotientImplications.localContractible_of_dimAtMostOne
---
## Statement

Every [separable](../properties/separable.md), [pseudometrizable](../properties/pseudometrizable.md), [locally path connected](../properties/locally-path-connected.md), [semilocally simply connected](../properties/semilocally-simply-connected.md) space of [dimension at most one](../properties/dim-at-most-one.md) is [locally contractible](../properties/locally-contractible.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is pseudometrizable, [the space $X_0$ is metrizable](kolmogorov-quotient-pseudometrizable.md). Like $X$, the quotient [is semilocally simply connected](kolmogorov-quotient-semilocally-simply-connected.md), [is separable](kolmogorov-quotient-separable.md), [has dimension at most one](kolmogorov-quotient-dim-at-most-one.md) and [is locally path connected](kolmogorov-quotient-locally-path-connected.md).

A separable metrizable space with these properties is [locally contractible](dimension-one-semilocal-to-local-contractible.md), so $X_0$ is. Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-locally-contractible.md). $\blacksquare$
