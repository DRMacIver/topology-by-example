---
name: A space that is punctiform and weakly contractible is not countably infinite
kind: implication
hypotheses:
- punctiform
- weakly-contractible
conclusion: ~countably-infinite
status: lean
lean: TopologyByExample.ForbiddenTriples.T623
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T623 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is not countably infinite](../properties/countably-infinite.md).

## Proof

$X$ [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is not countably infinite. $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is countably infinite and is punctiform.
* [Integer broom](../spaces/integer-broom/index.md) is countably infinite and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly contractible.
