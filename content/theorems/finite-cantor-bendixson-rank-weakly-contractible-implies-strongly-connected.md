---
name: A space that has finite Cantor-Bendixson rank and is weakly contractible is strongly connected
kind: implication
hypotheses:
- finite-cantor-bendixson-rank
- weakly-contractible
conclusion: strongly-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T341
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T341 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is strongly connected](../properties/strongly-connected.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md) and [is scattered](finite-cantor-bendixson-rank-implies-scattered.md). Thus $X$ [is strongly connected](path-connected-scattered-implies-strongly-connected.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has finite Cantor-Bendixson rank and is not strongly connected.
* [The one-point space](../spaces/one-point-space/index.md) has finite Cantor-Bendixson rank and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is not strongly connected and is weakly contractible.
