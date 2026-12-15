---
name: A space that is totally path disconnected and weakly contractible has no cut point
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-contractible
conclusion: ~has-cut-point
status: lean
lean: TopologyByExample.ForbiddenTriples.T546
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T546 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has no cut point](../properties/has-cut-point.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md) and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has no cut point. $\blacksquare$

## Examples

* [The long lexicographic ray](../spaces/long-lexicographic-ray/index.md) has a cut point and is totally path disconnected.
* [The real line](../spaces/real-line/index.md) has a cut point and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly contractible.
