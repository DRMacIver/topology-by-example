---
name: A space that is basically disconnected and a $k_{\omega,3}$-space is countable-dimensional
kind: implication
hypotheses:
- basically-disconnected
- k-omega-3-space
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T105
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T105 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is countable-dimensional](../properties/countable-dimensional.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is normal](normal-hausdorff-implies-normal.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md) and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). Thus $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). $\blacksquare$

## Examples

* [The Scott topology on the real line](../spaces/real-scott/index.md) is basically disconnected and is not countable-dimensional.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is a $k_{\omega,3}$-space.
* [The Hilbert cube](../spaces/hilbert-cube/index.md) is not countable-dimensional and is a $k_{\omega,3}$-space.
