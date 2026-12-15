---
name: A space that has all countable subsets closed and is simply connected admits an H-space structure
kind: implication
hypotheses:
- countable-sets-closed
- simply-connected
conclusion: h-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T549
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T549 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is simply connected](../properties/simply-connected.md), then $X$ [admits an H-space structure](../properties/h-space.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](simply-connected-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is a CW-complex and is compact. It follows that $X$ [is contractible](subsingleton-simply-connected-implies-contractible.md).

Thus $X$ [admits an H-space structure](cw-compact-contractible-implies-h-space.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and does not admit an H-space structure.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is simply connected.
* [The sphere](../spaces/sphere/index.md) does not admit an H-space structure and is simply connected.
