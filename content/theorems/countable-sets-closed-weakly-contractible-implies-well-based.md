---
name: A space that has all countable subsets closed and is weakly contractible is well-based
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: well-based
status: lean
lean: TopologyByExample.ForbiddenTriples.T832
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T832 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is well-based](../properties/well-based.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is well-based. $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not well-based.
* [The uncountable cofinite-plus-generic spectrum](../spaces/spec-reals/index.md) is weakly contractible and is not well-based.
