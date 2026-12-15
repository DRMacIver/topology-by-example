---
name: A space that has a focal point and is a $k_{\omega,3}$-space is locally simply connected
kind: implication
hypotheses:
- has-focal-point
- k-omega-3-space
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T811
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T811 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a focal point](../properties/has-focal-point.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

$X$ [is ultraconnected](has-focal-point-implies-ultraconnected.md), [is $k_1$-Hausdorff](k-omega-3-space-implies-k1-hausdorff.md), and [is $k_2$-Hausdorff](k1-hausdorff-implies-k2-hausdorff.md). It follows that $X$ [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md), [is T₁](unique-sequential-limits-implies-t1.md), and [is R₀](t1-implies-r0.md).

It follows that $X$ [is indiscrete](ultraconnected-r0-implies-indiscrete.md), [is T₀](t1-implies-t0.md), and [has at most one point](indiscrete-t0-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally orderable.

It follows that $X$ [is locally path connected](indiscrete-implies-locally-path-connected.md) and [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md). Thus $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has a focal point and is a $k_{\omega,3}$-space.
* [Integer broom](../spaces/integer-broom/index.md) has a focal point and is not locally simply connected.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not locally simply connected.
