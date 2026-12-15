---
name: A space that is a CW-complex and ω-Rothberger is countable dense homogeneous
kind: implication
hypotheses:
- cw-complex
- omega-rothberger
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.ForbiddenTriples.T246
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T246 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

$X$ [is Hausdorff](cw-complex-implies-t2.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). It follows that $X$ [is locally path connected](cw-complex-implies-locally-path-connected.md) and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md).

Thus $X$ [is countable dense homogeneous](discrete-implies-countable-dense-homogeneous.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not countable dense homogeneous and is a CW-complex.
* [The space of rational numbers](../spaces/rationals/index.md) is not countable dense homogeneous and is ω-Rothberger.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ω-Rothberger.
