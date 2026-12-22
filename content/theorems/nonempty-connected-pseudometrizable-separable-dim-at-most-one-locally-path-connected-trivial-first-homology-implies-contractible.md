---
name: One-dimensional connected separable locally path connected pseudometrizable spaces with trivial first homology are contractible
kind: implication
hypotheses: [connected, pseudometrizable, separable, dim-at-most-one, locally-path-connected, trivial-first-homology]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.QuotientImplications.contractibleSpace_of_dimAtMostOne
---
## Statement

Every nonempty [connected](../properties/connected.md), [separable](../properties/separable.md), [pseudometrizable](../properties/pseudometrizable.md), [locally path connected](../properties/locally-path-connected.md) space of [dimension at most one](../properties/dim-at-most-one.md) with [trivial first homology](../properties/trivial-first-homology.md) is [contractible](../properties/contractible.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Since $X$ is pseudometrizable, [the space $X_0$ is metrizable](kolmogorov-quotient-pseudometrizable.md). Like $X$, the quotient [is connected](kolmogorov-quotient-connected.md), [is separable](kolmogorov-quotient-separable.md), [has dimension at most one](kolmogorov-quotient-dim-at-most-one.md), [is locally path connected](kolmogorov-quotient-locally-path-connected.md) and [has trivial first homology](kolmogorov-quotient-trivial-first-homology.md).

Since $X$ is nonempty, so is $X_0$. Hence $X_0$ is [contractible](dimension-one-trivial-first-contractible.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-contractible.md). $\blacksquare$
