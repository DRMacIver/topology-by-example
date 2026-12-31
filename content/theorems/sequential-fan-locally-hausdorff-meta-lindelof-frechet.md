---
name: 'Fréchet selection in sequential meta-Lindelöf locally Hausdorff $G_\delta$ spaces'
kind: implication
hypotheses: [countable-fan-tightness, sequential, meta-lindelof, gdelta-space, locally-hausdorff]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_meta_gdelta
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_meta_gdelta X t h1 h2 h3 h4 (.inr h5)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is a [locally Hausdorff](../properties/locally-hausdorff.md) [meta-Lindelöf](../properties/meta-lindelof.md)
[$G_\delta$ space](../properties/gdelta-space.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Work on a [closed separable subspace](sequential-fan-separable.md) $C$.
It inherits [sequentiality](closed-subspace-sequential.md),
locally Hausdorff and countable fan tightness.
It also inherits the $G_\delta$ property and is meta-Lindelöf
by extending open covers by the exterior and restricting their
refinements. Thus $C$ is
[Lindelöf](meta-lindelof-separable-implies-lindelof.md) and hence
[hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).
Apply the [hereditarily Lindelöf locally Hausdorff case](sequential-fan-locally-hausdorff-hereditarily-lindelof-frechet.md). $\blacksquare$
