---
name: A space that is uniquely homogeneous and not T₀ has fewer than three points
kind: implication
hypotheses:
- uniquely-homogeneous
- ~t0
conclusion: ~at-least-three-points
status: lean
lean: TopologyByExample.ForbiddenTriples.s2_2
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.s2_2 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is uniquely homogeneous](../properties/uniquely-homogeneous.md) and [is not T₀](../properties/t0.md), then $X$ [has fewer than three points](../properties/at-least-three-points.md).

## Proof

Choose distinct points $p,q$ belonging to exactly the same open sets,
using the failure of the T₀ property. The permutation interchanging
$p$ and $q$ and fixing all other points preserves every open set and
is its own inverse, so it is a homeomorphism. If there were a third
point, both this permutation and the identity would fix it, contrary
to unique homogeneity. $\blacksquare$

## Examples

* [The odd–even topology](../spaces/odd-even/index.md) has at least three points and is not T₀.
* [The gap grid](../spaces/gap-grid/index.md) has at least three points and is uniquely homogeneous.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not T₀ and is uniquely homogeneous.
