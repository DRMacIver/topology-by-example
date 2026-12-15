---
name: A space that is a continuum and ultraparacompact has at most one point
kind: implication
hypotheses:
- continuum-space
- ultraparacompact
conclusion: subsingleton
status: lean
lean: TopologyByExample.ForbiddenTriples.T196
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T196 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a continuum](../properties/continuum-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has at most one point](../properties/subsingleton.md).

## Proof

$X$ [is connected](continuum-space-implies-connected.md), [is compact](continuum-space-implies-compact.md), and [is Hausdorff](continuum-space-implies-t2.md). It follows that $X$ [is realcompact](compact-hausdorff-implies-realcompact.md), [is completely regular](realcompact-implies-completely-regular.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is sober](t2-implies-sober.md) and [is T₀](sober-implies-t0.md).

Thus $X$ [has at most one point](indiscrete-t0-implies-subsingleton.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a continuum and has at least two points.
* [The empty space](../spaces/empty-space/index.md) is a continuum and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) has at least two points and is ultraparacompact.
