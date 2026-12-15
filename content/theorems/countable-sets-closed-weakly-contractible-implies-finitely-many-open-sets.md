---
name: A space that has all countable subsets closed and is weakly contractible has finitely many open sets
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.ForbiddenTriples.T833
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T833 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has finitely many open sets. $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and does not have finitely many open sets.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
* [The real line](../spaces/real-line/index.md) does not have finitely many open sets and is weakly contractible.
