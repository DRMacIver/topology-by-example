---
name: A space that is $LC$ and zero-dimensional has a σ-locally finite $k$-network
kind: implication
hypotheses:
- lc
- zero-dimensional
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.ForbiddenTriples.T146
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T146 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [has a σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

$X$ [is locally path connected](lc-implies-locally-path-connected.md), [is locally connected](locally-path-connected-implies-locally-connected.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is regular](completely-regular-implies-regular.md), and [is R₀](regular-implies-r0.md).

It follows that $X$ [is a partition space](alexandrov-r0-implies-partition-topology.md), [is pseudometrizable](partition-topology-implies-pseudometrizable.md), and [has a σ-locally finite base](pseudometrizable-implies-sigma-locally-finite-base.md). Thus $X$ [has a σ-locally finite $k$-network](sigma-locally-finite-base-implies-sigma-locally-finite-k-network.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is $LC$ and has no σ-locally finite $k$-network.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is zero-dimensional.
* [The first uncountable ordinal](../spaces/omega-one/index.md) has no σ-locally finite $k$-network and is zero-dimensional.
