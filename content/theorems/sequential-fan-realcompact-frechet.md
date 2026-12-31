---
name: 'Hereditarily realcompact sequential spaces with countable fan tightness are Fréchet–Urysohn'
kind: implication
hypotheses: [countable-fan-tightness, sequential, hereditarily-realcompact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_realcompact
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_realcompact X t h1 h2 h3
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [hereditarily realcompact](../properties/hereditarily-realcompact.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The space is [realcompact](hereditarily-realcompact-implies-realcompact.md),
hence Hausdorff, and every punctured subspace is realcompact too.
Apply the [punctured space theorem](sequential-fan-punctures.md). $\blacksquare$
