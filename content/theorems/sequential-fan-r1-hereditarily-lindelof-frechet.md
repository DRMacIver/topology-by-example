---
name: 'Fréchet selection from countable fan tightness in sequential hereditarily Lindelöf $R_1$ spaces'
kind: implication
hypotheses: [countable-fan-tightness, sequential, hereditarily-lindelof, r1]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_hl
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_hl X t h1 h2 h3 (.inl h4)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [$R_1$](../properties/r1.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The Kolmogorov quotient $Q$ is Hausdorff and hereditarily
Lindelöf. For each $x\in Q$ separate every other point from $x$
by disjoint open sets. Countably many of the sets missing $x$
cover $Q\setminus\{x\}$. The closures of the corresponding
neighbourhoods of $x$ have intersection $\{x\}$. Apply the
[quotient argument](sequential-fan-quotient.md). $\blacksquare$
