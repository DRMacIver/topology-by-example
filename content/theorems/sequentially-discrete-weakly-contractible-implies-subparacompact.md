---
name: A space that is sequentially discrete and weakly contractible is subparacompact
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: subparacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T364
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T364 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is subparacompact](../properties/subparacompact.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is subparacompact. $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) is sequentially discrete and is not subparacompact.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is not subparacompact and is weakly contractible.
