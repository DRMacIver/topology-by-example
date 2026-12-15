---
name: A space that is totally disconnected and weakly contractible is strongly KC
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: strongly-kc
status: lean
lean: TopologyByExample.ForbiddenTriples.T589
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T589 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is strongly KC](../properties/strongly-kc.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is strongly KC. $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not strongly KC and is totally disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not strongly KC and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
