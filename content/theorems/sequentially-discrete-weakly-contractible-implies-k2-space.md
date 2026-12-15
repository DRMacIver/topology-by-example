---
name: A space that is sequentially discrete and weakly contractible is compactly generated
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: k2-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T529
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T529 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is compactly generated](../properties/k2-space.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is compactly generated. $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not compactly generated and is sequentially discrete.
* [The weak topology on separable Hilbert space](../spaces/weak-hilbert-space/index.md) is not compactly generated and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
