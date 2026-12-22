---
name: One-dimensional semilocally simply connected separable locally path connected pseudometrisable spaces are locally contractible
kind: implication
hypotheses: [semilocally-simply-connected, pseudometrizable, separable, dim-at-most-one, locally-path-connected]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.QuotientImplications.localContractible_of_dimAtMostOne
---
## Statement

Every [separable](../properties/separable.md), [pseudometrisable](../properties/pseudometrizable.md), [locally path connected](../properties/locally-path-connected.md), [semilocally simply connected](../properties/semilocally-simply-connected.md) space of [dimension at most one](../properties/dim-at-most-one.md) is [locally contractible](../properties/locally-contractible.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Like $X$, the quotient [is semilocally simply connected](kolmogorov-quotient-semilocally-simply-connected.md), [is pseudometrizable](kolmogorov-quotient-pseudometrizable.md), [is separable](kolmogorov-quotient-separable.md), [has dimension at most one](kolmogorov-quotient-dim-at-most-one.md) and [is locally path connected](kolmogorov-quotient-locally-path-connected.md).

The quotient $X_0$ is metrisable, so it is [locally contractible](dimension-one-semilocal-to-local-contractible.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-locally-contractible.md). $\blacksquare$
