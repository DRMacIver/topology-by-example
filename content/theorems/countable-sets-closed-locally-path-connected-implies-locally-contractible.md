---
name: A space that has all countable subsets closed and is locally path connected is locally contractible
kind: implication
hypotheses:
- countable-sets-closed
- locally-path-connected
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T689
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T689 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is locally path connected](../properties/locally-path-connected.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md) and [is locally orderable](linearly-orderable-implies-locally-orderable.md).

Thus $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not locally contractible.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is locally path connected.
* [The Hawaiian earring](../spaces/hawaiian-earring/index.md) is not locally contractible and is locally path connected.
