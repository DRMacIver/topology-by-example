---
name: A space that is sequentially discrete and weakly contractible is well-filtered
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: well-filtered
status: lean
lean: TopologyByExample.ForbiddenTriples.T071
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T071 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is well-filtered](../properties/well-filtered.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is well-filtered. $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
* [The compact-complement space of the weak P-point deletion](../spaces/co-weak-p-point-deletion/index.md) is sequentially discrete and is not well-filtered.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is weakly contractible and is not well-filtered.
