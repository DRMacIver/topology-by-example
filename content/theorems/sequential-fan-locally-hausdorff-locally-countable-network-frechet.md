---
name: 'Fréchet selection from countable fan tightness in sequential locally Hausdorff spaces locally having a countable network'
kind: implication
hypotheses: [countable-fan-tightness, sequential, locally-countable-network, locally-hausdorff]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_network
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_network X t h1 h2 h3 (.inr h4)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [locally Hausdorff](../properties/locally-hausdorff.md) and
[locally has a countable network](../properties/locally-countable-network.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Around each point take an open neighbourhood with a countable
network. It is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md)
and inherits both local Hausdorffness and countable fan tightness.
It is sequential since a sequentially open subset of an open
subspace is sequentially open in the whole space. Apply the
[hereditarily Lindelöf locally Hausdorff case](sequential-fan-locally-hausdorff-hereditarily-lindelof-frechet.md) there.
For $x\in\overline A$, intersect $A$ with this neighbourhood
of $x$ and take a sequence converging to $x$ in the subspace. $\blacksquare$
