---
name: A space that has all countable subsets closed and has a unique path class for each pair of points has no closed discrete subset of cardinality $\mathfrak{c}$
kind: implication
hypotheses:
- countable-sets-closed
- unique-path-class
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.ForbiddenTriples.T519
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T519 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [has a unique path class for each pair of points](../properties/unique-path-class.md), then $X$ [has no closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](unique-path-class-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has no closed discrete subset of cardinality $\mathfrak{c}$. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and has all countable subsets closed.
* [The radial metric space](../spaces/radial-metric/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and has a unique path class for each pair of points.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and has a unique path class for each pair of points.
