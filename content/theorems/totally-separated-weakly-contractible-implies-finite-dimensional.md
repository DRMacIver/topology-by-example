---
name: A space that is totally separated and weakly contractible is finite-dimensional
kind: implication
hypotheses:
- totally-separated
- weakly-contractible
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T799
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T799 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally separated](../properties/totally-separated.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is finite-dimensional](../properties/finite-dimensional.md).

## Proof

$X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md), [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is finite-dimensional. $\blacksquare$

## Examples

* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is not finite-dimensional and is totally separated.
* [The countable power of the real line](../spaces/real-power/index.md) is not finite-dimensional and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally separated and is weakly contractible.
