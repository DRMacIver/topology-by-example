---
name: A space that has all countable subsets closed and is weakly contractible is $LC^1$
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T058
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T058 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is hereditarily connected. It follows that $X$ [is locally contractible](hereditarily-connected-implies-locally-contractible.md) and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md).

Thus $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
* [The comb space](../spaces/comb-space/index.md) is not $LC^1$ and is weakly contractible.
