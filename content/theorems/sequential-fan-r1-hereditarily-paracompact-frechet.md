---
name: 'Fréchet selection from countable fan tightness in sequential hereditarily paracompact $R_1$ spaces'
kind: implication
hypotheses: [countable-fan-tightness, sequential, hereditarily-paracompact, r1]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_paracompact
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_paracompact X t h1 h2 h3 (.inl h4)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [$R_1$](../properties/r1.md) and
[hereditarily paracompact](../properties/hereditarily-paracompact.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Work on a [closed separable subspace](sequential-fan-separable.md) $C$.
It inherits [sequentiality](closed-subspace-sequential.md),
$R_1$ and countable fan tightness.
Hereditary paracompactness makes $C$
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Apply the [hereditarily Lindelöf $R_1$ case](sequential-fan-r1-hereditarily-lindelof-frechet.md). $\blacksquare$
