---
name: A space that is totally disconnected and weakly contractible is submetacompact
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: submetacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T207
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T207 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is submetacompact](../properties/submetacompact.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is submetacompact. $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not submetacompact and is totally disconnected.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is not submetacompact and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
