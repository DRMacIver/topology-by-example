---
name: A space that is anticompact and a $k_{\omega,1}$-space has a σ-locally finite $k$-network
kind: implication
hypotheses:
- anticompact
- k-omega-1-space
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.ForbiddenTriples.T458
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T458 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [has a σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

$X$ [is σ-compact](k-omega-1-space-implies-sigma-compact.md), [is countable](anticompact-sigma-compact-implies-countable.md), and [has a countable network](countable-implies-countable-network.md). It follows that $X$ [has a countable $k$-network](anticompact-countable-network-implies-countable-k-network.md).

Thus $X$ [has a σ-locally finite $k$-network](countable-k-network-implies-sigma-locally-finite-k-network.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is anticompact and is a $k_{\omega,1}$-space.
* [Novak's space](../spaces/novak-space/index.md) is anticompact and has no σ-locally finite $k$-network.
* [The either–or topology](../spaces/either-or/index.md) is a $k_{\omega,1}$-space and has no σ-locally finite $k$-network.
