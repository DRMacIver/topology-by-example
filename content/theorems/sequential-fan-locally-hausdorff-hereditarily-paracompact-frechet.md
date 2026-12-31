---
name: 'Fréchet selection from countable fan tightness in sequential hereditarily paracompact locally Hausdorff spaces'
kind: implication
hypotheses: [countable-fan-tightness, sequential, hereditarily-paracompact, locally-hausdorff]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_paracompact
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_paracompact X t h1 h2 h3 (.inr h4)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [locally Hausdorff](../properties/locally-hausdorff.md) and
[hereditarily paracompact](../properties/hereditarily-paracompact.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Work on a [closed separable subspace](sequential-fan-separable.md) $C$.
It inherits [sequentiality](closed-subspace-sequential.md),
local Hausdorffness and countable fan tightness.
Hereditary paracompactness makes $C$
[hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
Apply the [hereditarily Lindelöf locally Hausdorff case](sequential-fan-locally-hausdorff-hereditarily-lindelof-frechet.md). $\blacksquare$
