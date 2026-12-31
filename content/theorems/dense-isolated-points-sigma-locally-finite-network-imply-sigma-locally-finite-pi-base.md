---
name: A $\pi$-base from network members with nonempty interior
kind: implication
hypotheses: [dense-isolated-points, sigma-locally-finite-network]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.DenseIsolatedPoints.sigmaLocallyFinitePiBase_of_network
---
## Statement

A space with [dense isolated points](../properties/dense-isolated-points.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Replace the members of each locally finite layer of the network by their
interiors and discard the empty sets. Local finiteness is preserved.
If $x$ is isolated, the only network member that can contain $x$ and
lie inside $\{x\}$ is $\{x\}$ itself. Thus every open singleton occurs
in the resulting family, and every nonempty open set contains one.
$\blacksquare$
