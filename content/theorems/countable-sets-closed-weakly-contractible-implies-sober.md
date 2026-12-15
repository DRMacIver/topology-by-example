---
name: A space that has all countable subsets closed and is weakly contractible is sober
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: sober
status: lean
lean: TopologyByExample.ForbiddenTriples.T553
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T553 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is sober](../properties/sober.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is sober. $\blacksquare$

## Examples

* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has all countable subsets closed and is not sober.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not sober and is weakly contractible.
