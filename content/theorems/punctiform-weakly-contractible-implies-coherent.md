---
name: A space that is punctiform and weakly contractible is coherent
kind: implication
hypotheses:
- punctiform
- weakly-contractible
conclusion: coherent
status: lean
lean: TopologyByExample.ForbiddenTriples.T379
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T379 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is coherent](../properties/coherent.md).

## Proof

$X$ [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is coherent. $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not coherent and is punctiform.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not coherent and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly contractible.
