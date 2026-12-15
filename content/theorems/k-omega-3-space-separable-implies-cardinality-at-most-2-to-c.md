---
name: A space that is a $k_{\omega,3}$-space and separable has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- k-omega-3-space
- separable
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T240
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T240 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is separable](../properties/separable.md), then $X$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md) and [is Hausdorff](normal-hausdorff-implies-t2.md). Thus $X$ [has cardinality at most $2^{\mathfrak{c}}$](separable-t2-implies-cardinality-at-most-2-to-c.md). $\blacksquare$

## Examples

* [The Cantor cube of weight $2^{\mathfrak{c}}$](../spaces/cantor-cube-two-to-c/index.md) does not have cardinality at most $2^{\mathfrak{c}}$ and is a $k_{\omega,3}$-space.
* [He's locally compact dcpo](../spaces/he-dcpo/index.md) does not have cardinality at most $2^{\mathfrak{c}}$ and is separable.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is separable.
