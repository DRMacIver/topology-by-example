---
name: A space that has all countable subsets closed and has a unique path class for each pair of points is $LC^1$
kind: implication
hypotheses:
- countable-sets-closed
- unique-path-class
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T145
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T145 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [has a unique path class for each pair of points](../properties/unique-path-class.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](unique-path-class-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally orderable and is locally path connected. It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md) and [is $LC$](locally-contractible-implies-lc.md).

Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has a unique path class for each pair of points.
* [Gao's space of binary functions](../spaces/gao-space/index.md) is not $LC^1$ and has a unique path class for each pair of points.
