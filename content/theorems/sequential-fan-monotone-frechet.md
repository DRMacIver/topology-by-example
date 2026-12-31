---
name: 'Monotonically normal sequential spaces with countable fan tightness are Fréchet–Urysohn'
kind: implication
hypotheses: [countable-fan-tightness, sequential, monotonically-normal]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_monotone
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_monotone X t h1 h2 h3
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [monotonically normal](../properties/monotonically-normal.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Use the identity map in the
[injection theorem](sequential-fan-monotone-injection.md). $\blacksquare$
