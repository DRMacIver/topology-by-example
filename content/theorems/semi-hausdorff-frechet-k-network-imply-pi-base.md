---
name: 'σ-locally finite $\pi$-bases in semi-Hausdorff Fréchet–Urysohn spaces'
kind: implication
hypotheses: [semi-hausdorff, frechet-urysohn, sigma-locally-finite-k-network]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.piBase_of_frechet_semiHausdorff
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space with a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Apply the [Fréchet–Urysohn $\pi$-base criterion](frechet-k-network-pi-base-criterion.md)
using the separation of ordered pairs by regular open sets. $\blacksquare$
