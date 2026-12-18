---
name: A space that is arc connected and ultraparacompact has a unique path class for each pair of points
kind: implication
hypotheses:
- arc-connected
- ultraparacompact
conclusion: unique-path-class
status: lean
lean: TopologyByExample.ForbiddenTriples.T457
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T457 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is arc connected](../properties/arc-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has a unique path class for each pair of points](../properties/unique-path-class.md).

## Proof

$X$ [is injectively path connected](arc-connected-implies-injectively-path-connected.md), [is path connected](injectively-path-connected-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](arc-connected-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [has at most one point](indiscrete-t0-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has a unique path class for each pair of points. $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is arc connected and is ultraparacompact.
* [The circle](../spaces/circle/index.md) is arc connected and lacks a unique path class for some pair of points.
* [The space of rational numbers](../spaces/rationals/index.md) is ultraparacompact and lacks a unique path class for some pair of points.
