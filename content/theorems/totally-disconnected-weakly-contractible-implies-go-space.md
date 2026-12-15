---
name: A space that is totally disconnected and weakly contractible is a GO-space
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: go-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T432
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T432 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is a GO-space](../properties/go-space.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is a GO-space. $\blacksquare$

## Examples

* [The cross fan](../spaces/cross-fan/index.md) is not a GO-space and is totally disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not a GO-space and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
