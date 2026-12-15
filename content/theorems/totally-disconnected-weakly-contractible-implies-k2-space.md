---
name: A space that is totally disconnected and weakly contractible is compactly generated
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: k2-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T366
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T366 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is compactly generated](../properties/k2-space.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is compactly generated. $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not compactly generated and is totally disconnected.
* [The weak topology on separable Hilbert space](../spaces/weak-hilbert-space/index.md) is not compactly generated and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
