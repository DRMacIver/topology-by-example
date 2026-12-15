---
name: A space that is strongly 2-homogeneous and not T₁ has no closed point
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~t1
conclusion: ~has-closed-point
status: lean
lean: TopologyByExample.ForbiddenTriples.T719
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T719 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and [is not T₁](../properties/t1.md), then $X$ [has no closed point](../properties/has-closed-point.md).

## Proof

$X$ [is indiscrete](strongly-2-homogeneous-not-t1-implies-indiscrete.md). Every [space with at most one point](subsingleton-characterisation.md) is T₁. Since $X$ is not T₁, it has at least two points.

Thus $X$ [has no closed point](indiscrete-nontrivial-implies-not-has-closed-point.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has a closed point and is strongly 2-homogeneous.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) has a closed point and is not T₁.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not T₁.
