---
name: A space that is sequentially discrete and weakly contractible has a σ-locally finite $k$-network
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.ForbiddenTriples.T614
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T614 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has a σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has a σ-locally finite $k$-network. $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) is sequentially discrete and has no σ-locally finite $k$-network.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
* [Helly space](../spaces/helly-space/index.md) has no σ-locally finite $k$-network and is weakly contractible.
