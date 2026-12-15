---
name: A space that is totally disconnected and weakly contractible is countably metacompact
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T412
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T412 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is countably metacompact](../properties/countably-metacompact.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is countably metacompact. $\blacksquare$

## Examples

* [Balogh’s Dowker space](../spaces/balogh-dowker/index.md) is not countably metacompact and is totally disconnected.
* [The countable nested interval model](../spaces/nested-interval/index.md) is not countably metacompact and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
