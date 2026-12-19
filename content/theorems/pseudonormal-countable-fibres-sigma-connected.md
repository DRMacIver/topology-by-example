---
name: σ-connectedness in pseudonormal spaces with countable Kolmogorov fibres
kind: general
concerns:
  operators: [kolmogorov-quotient]
  properties: [pseudonormal, locally-relatively-compact, connected, locally-connected, sigma-connected]
status: lean
lean: TopologyByExample.QuotientPseudoNormal.sigma
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md).
If every fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
map is countable, then $X$ is [σ-connected](../properties/sigma-connected.md).

## Proof

The Kolmogorov quotient $X_0$ is [$T_0$](../properties/t0.md).
The countability of the fibres makes $X_0$
[pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).
The quotient also inherits
[local relative compactness](kolmogorov-quotient-locally-relatively-compact.md),
[connectedness](kolmogorov-quotient-connected.md)
and [local connectedness](kolmogorov-quotient-locally-connected.md).
Hence the [$T_0$ σ-connectedness criterion](t0-pseudonormal-locally-relatively-compact-connected-locally-connected-implies-sigma-connected.md)
shows that $X_0$ is σ-connected. This property
[passes back to $X$](kolmogorov-quotient-sigma-connected.md). $\blacksquare$
