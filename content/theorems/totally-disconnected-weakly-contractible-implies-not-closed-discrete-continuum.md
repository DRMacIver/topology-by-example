---
name: A space that is totally disconnected and weakly contractible has no closed discrete subset of cardinality $\mathfrak{c}$
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.ForbiddenTriples.T353
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T353 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has no closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has no closed discrete subset of cardinality $\mathfrak{c}$. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and is totally disconnected.
* [The radial metric space](../spaces/radial-metric/index.md) has a closed discrete subset of cardinality $\mathfrak{c}$ and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
