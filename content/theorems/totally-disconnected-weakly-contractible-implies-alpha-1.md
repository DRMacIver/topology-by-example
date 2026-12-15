---
name: A space that is totally disconnected and weakly contractible is $\alpha_{1}$
kind: implication
hypotheses:
- totally-disconnected
- weakly-contractible
conclusion: alpha-1
status: lean
lean: TopologyByExample.ForbiddenTriples.T191
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T191 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is $\alpha_{1}$](../properties/alpha-1.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is $\alpha_{1}$. $\blacksquare$

## Examples

* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{1}$ and is totally disconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{1}$ and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly contractible.
