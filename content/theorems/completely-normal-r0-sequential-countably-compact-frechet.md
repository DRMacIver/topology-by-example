---
name: 'Countably compact sequential completely normal $R_0$ spaces are Fréchet–Urysohn'
kind: implication
hypotheses: [completely-normal, r0, sequential, countably-compact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.QuotientSelection.frechet_countablyCompact
lean_proof: >-
  @TopologyByExample.QuotientSelection.frechet_countablyCompact X t h1 h2 h3 h4
---
## Statement

Suppose $X$ is [completely normal](../properties/completely-normal.md),
[$R_0$](../properties/r0.md) and [sequential](../properties/sequential.md).
If $X$ is [countably compact](../properties/countably-compact.md), then $X$ is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is
[$T_1$](kolmogorov-quotient-r0.md) and
[completely normal](kolmogorov-quotient-completely-normal.md), hence
Hausdorff. It is [sequential](kolmogorov-quotient-sequential.md),
so it is [strongly KC](t2-sequential-implies-strongly-kc.md).
It is also [countably compact](kolmogorov-quotient-countably-compact.md).
The [strongly KC case](completely-normal-strongly-kc-countably-compact-implies-frechet.md)
therefore gives the Fréchet–Urysohn property on the quotient, and
[this property lifts](kolmogorov-quotient-frechet-urysohn.md) to $X$.
$\blacksquare$
