---
name: A space that is totally disconnected and weakly contractible has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T577
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T577 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has cardinality at most $\mathfrak{c}$. $\blacksquare$

## Examples

* [Novak's space](../spaces/novak-space/index.md) does not have cardinality at most $\mathfrak{c}$ and is totally disconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) does not have cardinality at most $\mathfrak{c}$ and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
