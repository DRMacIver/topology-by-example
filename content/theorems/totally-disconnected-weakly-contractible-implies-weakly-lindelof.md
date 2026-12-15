---
name: A space that is totally disconnected and weakly contractible is weakly Lindelöf
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T380
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T380 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is weakly Lindelöf. $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is totally disconnected and is not weakly Lindelöf.
* [The radial metric space](../spaces/radial-metric/index.md) is weakly contractible and is not weakly Lindelöf.
