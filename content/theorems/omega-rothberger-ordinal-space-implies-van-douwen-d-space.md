---
name: A space that is ω-Rothberger and an ordinal space is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- omega-rothberger
- ordinal-space
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T235
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T235 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is ω-Rothberger](../properties/omega-rothberger.md) and [is an ordinal space](../properties/ordinal-space.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

$X$ [is linearly orderable](ordinal-space-implies-linearly-orderable.md), [is Hausdorff](linearly-orderable-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is Rothberger](omega-rothberger-implies-rothberger.md) and [is Menger](rothberger-implies-menger.md).

Thus $X$ [is a D-space in the sense of van Douwen](t1-menger-implies-van-douwen-d-space.md). $\blacksquare$

## Examples

* [The ordinal space $[0, \omega \cdot 2]$](../spaces/second-limit-ordinal/index.md) is ω-Rothberger and is an ordinal space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ω-Rothberger and is not a D-space in the sense of van Douwen.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is an ordinal space and is not a D-space in the sense of van Douwen.
