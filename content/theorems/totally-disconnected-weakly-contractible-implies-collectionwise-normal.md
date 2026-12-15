---
name: A space that is totally disconnected and weakly contractible is collectionwise normal
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T277
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T277 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is collectionwise normal](../properties/collectionwise-normal.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is collectionwise normal. $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not collectionwise normal and is totally disconnected.
* [The telophase space](../spaces/telophase/index.md) is not collectionwise normal and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
