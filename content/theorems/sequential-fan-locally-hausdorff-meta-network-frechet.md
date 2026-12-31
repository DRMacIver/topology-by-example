---
name: 'Fréchet selection from countable fan tightness in sequential meta-Lindelöf locally Hausdorff spaces with a $\sigma$-locally finite network'
kind: implication
hypotheses: [countable-fan-tightness, sequential, meta-lindelof, sigma-locally-finite-network, locally-hausdorff]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_meta_network
lean_proof: >-
  @TopologyByExample.FanTightness.frechet_meta_network X t h1 h2 h3 h4 (.inr h5)
---
## Statement

Let $X$ be [sequential](../properties/sequential.md),
[meta-Lindelöf](../properties/meta-lindelof.md) and
[locally Hausdorff](../properties/locally-hausdorff.md), with a
[$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [countable fan tightness](../properties/countable-fan-tightness.md),
it is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Take a closed separable subspace $C$. It inherits meta-Lindelöfness,
so is [Lindelöf](meta-lindelof-separable-implies-lindelof.md). The
network restricts to $C$, giving a
[countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md)
there. Thus $C$ is hereditarily Lindelöf. It also inherits
sequentiality, countable fan tightness and the separation hypothesis.
The [hereditarily Lindelöf case](sequential-fan-locally-hausdorff-hereditarily-lindelof-frechet.md)
gives Fréchet selection on $C$. Now apply the
[closed separable subspace test](sequential-fan-separable.md). $\blacksquare$
