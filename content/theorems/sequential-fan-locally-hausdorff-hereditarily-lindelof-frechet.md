---
name: 'Fréchet selection from countable fan tightness in sequential hereditarily Lindelöf locally Hausdorff spaces'
kind: implication
hypotheses: [countable-fan-tightness, sequential, hereditarily-lindelof, locally-hausdorff]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_hl
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_hl X t h1 h2 h3 (.inr h4)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [locally Hausdorff](../properties/locally-hausdorff.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Each point has an open Hausdorff neighbourhood. This subspace
inherits hereditary Lindelöfness and countable fan tightness.
It is sequential since a sequentially open subset of an open
subspace is sequentially open in the whole space. Apply the
[$R_1$ case](sequential-fan-r1-hereditarily-lindelof-frechet.md)
there. For $x\in\overline A$, intersecting $A$ with the chosen neighbourhood of
$x$ retains $x$ in its relative closure, giving the desired sequence. $\blacksquare$
