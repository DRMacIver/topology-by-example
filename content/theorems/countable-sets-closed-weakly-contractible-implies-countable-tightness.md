---
name: A space that has all countable subsets closed and is weakly contractible has countable tightness
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: countable-tightness
status: lean
lean: TopologyByExample.ForbiddenTriples.T563
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T563 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has countable tightness](../properties/countable-tightness.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has countable tightness. $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and does not have countable tightness.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
* [The continuum cube](../spaces/continuum-cube/index.md) does not have countable tightness and is weakly contractible.
