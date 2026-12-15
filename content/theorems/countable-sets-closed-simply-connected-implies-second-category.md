---
name: A space that has all countable subsets closed and is simply connected is of second category
kind: implication
hypotheses:
- countable-sets-closed
- simply-connected
conclusion: second-category
status: lean
lean: TopologyByExample.ForbiddenTriples.T568
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T568 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is simply connected](../properties/simply-connected.md), then $X$ [is of second category](../properties/second-category.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](simply-connected-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is scattered. It follows that $X$ [is contractible](subsingleton-simply-connected-implies-contractible.md) and [has an isolated point](scattered-no-isolated-implies-not-contractible.md).

Thus $X$ [is of second category](isolated-point-implies-second-category.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is not of second category.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is simply connected.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not of second category and is simply connected.
