---
name: A space that is anticompact and sequentially discrete is $k_1$-Hausdorff
kind: implication
hypotheses:
- anticompact
- sequentially-discrete
conclusion: k1-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T838
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T838 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is T₁](totally-path-disconnected-implies-t1.md), and [has a KC square](anticompact-t1-implies-kc-square.md). Thus $X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is anticompact and is not $k_1$-Hausdorff.
* [The empty space](../spaces/empty-space/index.md) is anticompact and is sequentially discrete.
* [The space $\beta\mathbb{N}$ with a free ultrafilter doubled](../spaces/double-ultrafilter/index.md) is not $k_1$-Hausdorff and is sequentially discrete.
