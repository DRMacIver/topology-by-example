---
name: A space that is homogeneous and has a closed point is T₁
kind: implication
hypotheses:
- homogeneous
- has-closed-point
conclusion: t1
status: lean
lean: TopologyByExample.ForbiddenTriples.s7_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s7_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is homogeneous](../properties/homogeneous.md) and [has a closed point](../properties/has-closed-point.md), then $X$ [is T₁](../properties/t1.md).

## Proof

Let $\{p\}$ be closed. For each $x\in X$ a homeomorphism of $X$ sends
$p$ to $x$, so $\{x\}$ is the image of a closed set under a
homeomorphism and is closed. $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has a closed point and is homogeneous.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) has a closed point and is not T₁.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is homogeneous and is not T₁.
