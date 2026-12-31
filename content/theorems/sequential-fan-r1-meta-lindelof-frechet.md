---
name: 'Fréchet selection from countable fan tightness in sequential meta-Lindelöf $R_1$ $G_\delta$ spaces'
kind: implication
hypotheses: [countable-fan-tightness, sequential, meta-lindelof, gdelta-space, r1]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_meta_gdelta
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_meta_gdelta X t h1 h2 h3 h4 (.inl h5)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Assume $X$ is an [$R_1$](../properties/r1.md) [meta-Lindelöf](../properties/meta-lindelof.md)
[$G_\delta$ space](../properties/gdelta-space.md).
Then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Work on a [closed separable subspace](sequential-fan-separable.md) $C$.
It inherits [sequentiality](closed-subspace-sequential.md),
$R_1$, countable fan tightness and the $G_\delta$ property.
Given an open cover of $C$, lift its members to open sets in $X$ and
add $X\setminus C$. Restrict a point-countable open refinement to $C$
to see that $C$ is meta-Lindelöf. Thus $C$ is
[Lindelöf](meta-lindelof-separable-implies-lindelof.md) and hence
[hereditarily Lindelöf](gdelta-space-lindelof-implies-hereditarily-lindelof.md).
Apply the [hereditarily Lindelöf $R_1$ case](sequential-fan-r1-hereditarily-lindelof-frechet.md). $\blacksquare$
