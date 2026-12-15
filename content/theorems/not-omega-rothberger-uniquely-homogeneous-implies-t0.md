---
name: A space that is not ω-Rothberger and is uniquely homogeneous is T₀
kind: implication
hypotheses:
- ~omega-rothberger
- uniquely-homogeneous
conclusion: t0
status: lean
lean: TopologyByExample.ForbiddenTriples.T324
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T324 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is not ω-Rothberger](../properties/omega-rothberger.md) and [is uniquely homogeneous](../properties/uniquely-homogeneous.md), then $X$ [is T₀](../properties/t0.md).

## Proof

$X$ [is not countable](countable-implies-omega-rothberger.md), [is not finite](finite-implies-countable.md), and [has at least four points](infinite-implies-at-least-four-points.md). It follows that $X$ [has at least three points](at-least-four-points-implies-at-least-three-points.md).

Thus $X$ [is T₀](uniquely-homogeneous-not-t0-implies-not-at-least-three-points.md). $\blacksquare$

## Examples

* [The double pointed real line](../spaces/double-pointed-reals/index.md) is not ω-Rothberger and is not T₀.
* [Van Mill’s Boolean group](../spaces/van-mill-boolean-group/index.md) is not ω-Rothberger and is uniquely homogeneous.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not T₀ and is uniquely homogeneous.
