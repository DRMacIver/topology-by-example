---
name: 'Fréchet selection from countable fan tightness in regular sequential $G_\delta$ spaces'
kind: implication
hypotheses: [countable-fan-tightness, sequential, regular, gdelta-space]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_regular
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_regular X t h1 h2 h3 h4
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is a [regular](../properties/regular.md)
[$G_\delta$ space](../properties/gdelta-space.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Its Kolmogorov quotient is [regular](kolmogorov-quotient-regular.md)
and a [$G_\delta$ space](kolmogorov-quotient-gdelta-space.md).
A regular $T_0$ space is $T_1$, so all its points are $G_\delta$.
The quotient therefore has
[countable closed pseudocharacter](regular-t1-gdelta-points-imply-countable-closed-pseudocharacter.md).
Apply the [quotient argument](sequential-fan-quotient.md). $\blacksquare$
