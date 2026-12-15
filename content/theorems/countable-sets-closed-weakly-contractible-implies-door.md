---
name: A space that has all countable subsets closed and is weakly contractible is a door space
kind: implication
hypotheses:
- countable-sets-closed
- weakly-contractible
conclusion: door
status: lean
lean: TopologyByExample.ForbiddenTriples.T609
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T609 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is a door space](../properties/door.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is a door space. $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) has all countable subsets closed and is not a door space.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is not a door space and is weakly contractible.
