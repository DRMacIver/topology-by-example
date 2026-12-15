---
name: A space that has all countable subsets closed and is locally path connected is $LC^1$
kind: implication
hypotheses:
- countable-sets-closed
- locally-path-connected
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T424
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T424 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is locally path connected](../properties/locally-path-connected.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md), [is locally orderable](linearly-orderable-implies-locally-orderable.md), and [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md).

It follows that $X$ [is $LC$](locally-contractible-implies-lc.md). Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) has all countable subsets closed and is not $LC^1$.
* [The empty space](../spaces/empty-space/index.md) has all countable subsets closed and is locally path connected.
* [The Hawaiian earring](../spaces/hawaiian-earring/index.md) is not $LC^1$ and is locally path connected.
