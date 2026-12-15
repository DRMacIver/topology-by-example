---
name: A space that is a CW-complex and ω-Rothberger is $\alpha_{1.5}$
kind: implication
hypotheses:
- cw-complex
- omega-rothberger
conclusion: alpha-1-5
status: lean
lean: TopologyByExample.ForbiddenTriples.T192
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T192 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is $\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

$X$ [is Hausdorff](cw-complex-implies-t2.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). It follows that $X$ [is locally path connected](cw-complex-implies-locally-path-connected.md), [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), and [is linearly orderable](discrete-implies-linearly-orderable.md).

It follows that $X$ [is sequential](cw-complex-implies-sequential.md), [has countable tightness](sequential-implies-countable-tightness.md), and [is first countable](linearly-orderable-countable-tightness-implies-first-countable.md). It follows that $X$ [is $\alpha_{1}$](first-countable-implies-alpha-1.md).

Thus $X$ [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). $\blacksquare$

## Examples

* [The radial interval topology](../spaces/radial-interval/index.md) is not $\alpha_{1.5}$ and is a CW-complex.
* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) is not $\alpha_{1.5}$ and is ω-Rothberger.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ω-Rothberger.
