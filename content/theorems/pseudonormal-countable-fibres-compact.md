---
name: Compactness in pseudonormal spaces with countable Kolmogorov fibres
kind: general
concerns:
  operators: [kolmogorov-quotient]
  properties: [pseudonormal, locally-relatively-compact, pseudocompact, metacompact, compact]
status: lean
lean: TopologyByExample.QuotientPseudoNormal.compact
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[metacompact](../properties/metacompact.md).
If every fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
map is countable, then $X$ is [compact](../properties/compact.md).

## Proof

The Kolmogorov quotient $X_0$ is [$T_0$](../properties/t0.md).
The countability of the fibres makes $X_0$
[pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).
The quotient also inherits
[local relative compactness](kolmogorov-quotient-locally-relatively-compact.md),
[pseudocompactness](kolmogorov-quotient-pseudocompact.md)
and [metacompactness](kolmogorov-quotient-metacompact.md).
Hence the [$T_0$ compactness criterion](t0-pseudonormal-locally-relatively-compact-pseudocompact-metacompact-implies-compact.md)
shows that $X_0$ is compact. This property
[passes back to $X$](kolmogorov-quotient-compact.md). $\blacksquare$
