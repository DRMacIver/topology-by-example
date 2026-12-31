---
name: 'Fréchet selection from countable fan tightness in sequential meta-Lindelöf Hausdorff spaces with $G_\delta$ points'
kind: implication
hypotheses: [countable-fan-tightness, sequential, meta-lindelof, t2, gdelta-points]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_meta
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_meta X t h1 h2 h3 h4 h5
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is [meta-Lindelöf](../properties/meta-lindelof.md),
[Hausdorff](../properties/t2.md) and has [$G_\delta$ points](../properties/gdelta-points.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

It suffices to consider a [closed separable subspace](sequential-fan-separable.md)
$C$. Given an open cover of $C$, lift its members to open sets
in $X$ and add $X\setminus C$. Restrict a point-countable open
refinement to $C$ to see that $C$ is meta-Lindelöf. Thus $C$ is
[Lindelöf](meta-lindelof-separable-implies-lindelof.md). It inherits
Hausdorffness and $G_\delta$ points, so has
[countable closed pseudocharacter](lindelof-t2-gdelta-points-imply-countable-closed-pseudocharacter.md).
Apply the [closed neighbourhood argument](sequential-fan-closed-pseudocharacter-frechet.md)
on $C$, which inherits [sequentiality](closed-subspace-sequential.md)
and countable fan tightness. $\blacksquare$
