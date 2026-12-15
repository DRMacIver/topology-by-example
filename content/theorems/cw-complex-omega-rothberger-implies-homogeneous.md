---
name: A space that is a CW-complex and ω-Rothberger is homogeneous
kind: implication
hypotheses:
- cw-complex
- omega-rothberger
conclusion: homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T441
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T441 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is homogeneous](../properties/homogeneous.md).

## Proof

$X$ [is Hausdorff](cw-complex-implies-t2.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). It follows that $X$ [is locally path connected](cw-complex-implies-locally-path-connected.md), [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), and [is strongly 2-homogeneous](discrete-implies-strongly-2-homogeneous.md).

It follows that $X$ [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md). Thus $X$ [is homogeneous](bihomogeneous-implies-homogeneous.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is a CW-complex and is not homogeneous.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ω-Rothberger.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not homogeneous and is ω-Rothberger.
