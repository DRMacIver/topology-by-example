---
name: A space that is $LC$ and totally path disconnected has a σ-locally finite $k$-network
kind: implication
hypotheses:
- lc
- totally-path-disconnected
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.ForbiddenTriples.T295
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T295 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [has a σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [has a σ-locally finite base](discrete-implies-sigma-locally-finite-base.md).

Thus $X$ [has a σ-locally finite $k$-network](sigma-locally-finite-base-implies-sigma-locally-finite-k-network.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is $LC$ and has no σ-locally finite $k$-network.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally path disconnected.
* [The first uncountable ordinal](../spaces/omega-one/index.md) has no σ-locally finite $k$-network and is totally path disconnected.
