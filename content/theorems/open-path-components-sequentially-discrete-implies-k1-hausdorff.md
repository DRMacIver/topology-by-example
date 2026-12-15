---
name: A space that has open path components and is sequentially discrete is $k_1$-Hausdorff
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: k1-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T839
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T839 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is $k_1$-Hausdorff](../properties/k1-hausdorff.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is Hausdorff](cw-complex-implies-t2.md).

Thus $X$ [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not $k_1$-Hausdorff and has open path components.
* [The space $\beta\mathbb{N}$ with a free ultrafilter doubled](../spaces/double-ultrafilter/index.md) is not $k_1$-Hausdorff and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
