---
name: A space that is punctiform and weakly contractible is $\alpha_{3}$
kind: implication
hypotheses:
- punctiform
- weakly-contractible
conclusion: alpha-3
status: lean
lean: TopologyByExample.ForbiddenTriples.T356
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T356 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is punctiform](../properties/punctiform.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is $\alpha_{3}$](../properties/alpha-3.md).

## Proof

$X$ [is totally path disconnected](punctiform-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is $\alpha_{3}$. $\blacksquare$

## Examples

* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{3}$ and is punctiform.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{3}$ and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is punctiform and is weakly contractible.
