---
name: A space that is a CW-complex and ω-Rothberger is Fréchet–Urysohn
kind: implication
hypotheses:
- cw-complex
- omega-rothberger
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.ForbiddenTriples.T569
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T569 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

$X$ [is Hausdorff](cw-complex-implies-t2.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). It follows that $X$ [is locally path connected](cw-complex-implies-locally-path-connected.md), [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), and [is linearly orderable](discrete-implies-linearly-orderable.md).

It follows that $X$ [is sequential](cw-complex-implies-sequential.md), [has countable tightness](sequential-implies-countable-tightness.md), and [is first countable](linearly-orderable-countable-tightness-implies-first-countable.md). Thus $X$ [is Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md). $\blacksquare$

## Examples

* [The countable direct sum of real lines](../spaces/real-direct-sum/index.md) is a CW-complex and is not Fréchet–Urysohn.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ω-Rothberger.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is not Fréchet–Urysohn and is ω-Rothberger.
