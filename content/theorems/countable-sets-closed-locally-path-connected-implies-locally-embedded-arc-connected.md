---
name: A space that has all countable subsets closed and is locally path connected is locally connected by embedded arcs
kind: implication
hypotheses:
- countable-sets-closed
- locally-path-connected
conclusion: locally-embedded-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T583
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T583 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is locally path connected](../properties/locally-path-connected.md), then $X$ [is locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is locally arc connected](discrete-implies-locally-arc-connected.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is Hausdorff](cw-complex-implies-t2.md).

Thus $X$ [is locally connected by embedded arcs](locally-arc-connected-t2-implies-locally-embedded-arc-connected.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not locally connected by embedded arcs.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is locally path connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not locally connected by embedded arcs and is locally path connected.
