---
name: Countable compactness in pseudonormal spaces with countable Kolmogorov fibres
kind: general
concerns:
  operators: [kolmogorov-quotient]
  properties: [pseudonormal, locally-relatively-compact, pseudocompact, countably-paracompact, countably-compact]
status: lean
lean: TopologyByExample.QuotientPseudoNormal.countablyCompact
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md),
[locally relatively compact](../properties/locally-relatively-compact.md),
[pseudocompact](../properties/pseudocompact.md) and
[countably paracompact](../properties/countably-paracompact.md).
If every fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
map is countable, then $X$ is [countably compact](../properties/countably-compact.md).

## Proof

The Kolmogorov quotient $X_0$ is [$T_0$](../properties/t0.md).
The countability of the fibres makes $X_0$
[pseudonormal](kolmogorov-quotient-pseudonormal-countable-fibres.md).
The quotient also inherits
[local relative compactness](kolmogorov-quotient-locally-relatively-compact.md),
[pseudocompactness](kolmogorov-quotient-pseudocompact.md)
and [countable paracompactness](kolmogorov-quotient-countably-paracompact.md).
Hence the [$T_0$ countable compactness criterion](t0-pseudonormal-locally-relatively-compact-pseudocompact-countably-paracompact-implies-countably-compact.md)
shows that $X_0$ is countably compact. This property
[passes back to $X$](kolmogorov-quotient-countably-compact.md). $\blacksquare$
