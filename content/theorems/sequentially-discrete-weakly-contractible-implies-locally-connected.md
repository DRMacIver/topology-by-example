---
name: A space that is sequentially discrete and weakly contractible is locally connected
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: locally-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T233
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T233 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is locally connected](../properties/locally-connected.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally connected. $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not locally connected and is sequentially discrete.
* [The comb space](../spaces/comb-space/index.md) is not locally connected and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
