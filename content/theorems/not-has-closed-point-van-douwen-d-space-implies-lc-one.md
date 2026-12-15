---
name: A space that has no closed point and is a D-space in the sense of van Douwen is $LC^1$
kind: implication
hypotheses:
- ~has-closed-point
- van-douwen-d-space
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T696
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T696 _ _ h1 hn h2)
---
## Statement

If a space $X$ [has no closed point](../properties/has-closed-point.md) and [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is empty](van-douwen-d-space-not-empty-space-property-implies-has-closed-point.md) and [has at most one point](empty-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally orderable and is locally path connected.

It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md) and [is $LC$](locally-contractible-implies-lc.md). Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [Gao's space of binary functions](../spaces/gao-space/index.md) has no closed point and is not $LC^1$.
* [The empty space](../spaces/empty-space/index.md) has no closed point and is a D-space in the sense of van Douwen.
* [The space of rational numbers](../spaces/rationals/index.md) is not $LC^1$ and is a D-space in the sense of van Douwen.
