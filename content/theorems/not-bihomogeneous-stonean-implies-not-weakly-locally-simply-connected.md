---
name: A space that is not bihomogeneous and is Stonean is not weakly locally simply connected
kind: implication
hypotheses:
- ~bihomogeneous
- stonean
conclusion: ~weakly-locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T659
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T659 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is not bihomogeneous](../properties/bihomogeneous.md) and [is Stonean](../properties/stonean.md), then $X$ [is not weakly locally simply connected](../properties/weakly-locally-simply-connected.md).

## Proof

$X$ [is extremally disconnected](stonean-implies-extremally-disconnected.md), [is Hausdorff](stonean-implies-t2.md), and [is sequentially discrete](extremally-disconnected-t2-implies-sequentially-discrete.md). It follows that $X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is not strongly 2-homogeneous](strongly-2-homogeneous-implies-bihomogeneous.md), and [is not discrete](discrete-implies-strongly-2-homogeneous.md).

It follows that $X$ [does not have open path components](totally-path-disconnected-open-path-components-implies-discrete.md). Thus $X$ [is not weakly locally simply connected](weakly-locally-simply-connected-implies-open-path-components.md). $\blacksquare$

## Examples

* [The Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) is not bihomogeneous and is Stonean.
* [The unit interval](../spaces/unit-interval/index.md) is not bihomogeneous and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is Stonean and is weakly locally simply connected.
