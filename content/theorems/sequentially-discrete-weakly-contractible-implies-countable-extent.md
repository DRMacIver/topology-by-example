---
name: A space that is sequentially discrete and weakly contractible has countable extent
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: countable-extent
status: lean
lean: TopologyByExample.ForbiddenTriples.T187
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T187 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has countable extent](../properties/countable-extent.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has countable extent. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) does not have countable extent and is sequentially discrete.
* [The radial metric space](../spaces/radial-metric/index.md) does not have countable extent and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
