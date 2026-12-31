---
name: 'Fréchet selection using the closed pseudocharacter of the Kolmogorov quotient'
kind: general
concerns:
  properties: [countable-fan-tightness, sequential, frechet-urysohn, countable-closed-pseudocharacter]
status: lean
lean: TopologyByExample.FanTightness.frechet_of_quotient
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md),
then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The quotient retains both [sequentiality](kolmogorov-quotient-sequential.md)
and [fan tightness](kolmogorov-quotient-countable-fan-tightness.md).
Thus the [closed neighbourhood argument](sequential-fan-closed-pseudocharacter-frechet.md)
makes it Fréchet–Urysohn, and this property
[lifts to $X$](kolmogorov-quotient-frechet-urysohn.md). $\blacksquare$
