---
name: A space that is totally disconnected and weakly contractible is meta-Lindelöf
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T209
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T209 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is meta-Lindelöf. $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not meta-Lindelöf and is totally disconnected.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is not meta-Lindelöf and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
