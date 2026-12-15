---
name: A space that has cardinality less than $\mathfrak{c}$ and is a $k_{\omega,3}$-space is totally disconnected
kind: implication
hypotheses:
- cardinality-less-than-c
- k-omega-3-space
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T286
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T286 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [has cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is totally disconnected](../properties/totally-disconnected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is normal](normal-hausdorff-implies-normal.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is sober](t2-implies-sober.md), [is T₀](sober-implies-t0.md), and [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). It follows that $X$ [is totally separated](functionally-hausdorff-cardinality-less-than-c-implies-totally-separated.md).

Thus $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has cardinality less than $\mathfrak{c}$ and is a $k_{\omega,3}$-space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has cardinality less than $\mathfrak{c}$ and is not totally disconnected.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally disconnected.
