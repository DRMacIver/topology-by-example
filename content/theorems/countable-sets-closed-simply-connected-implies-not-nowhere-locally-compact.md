---
name: A space that has all countable subsets closed and is simply connected is not nowhere locally compact
kind: implication
hypotheses:
- countable-sets-closed
- simply-connected
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T436
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T436 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is simply connected](../properties/simply-connected.md), then $X$ [is not nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is path connected](simply-connected-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is Hausdorff and is a Baire space and is σ-compact. It follows that $X$ [is contractible](subsingleton-simply-connected-implies-contractible.md).

Thus $X$ [is not nowhere locally compact](sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is nowhere locally compact.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is simply connected.
* [The countable power of the real line](../spaces/real-power/index.md) is nowhere locally compact and is simply connected.
