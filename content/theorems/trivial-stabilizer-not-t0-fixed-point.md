---
name: Fixed points of homeomorphisms in a non-T₀ space with a trivial point stabilizer
kind: implication
hypotheses: [~nontrivial-point-stabilizers, ~t0, at-least-three-points]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.PointStabilizers.fixedPoint_of_not_t0
---
## Statement

If $X$ has [at least three points](../properties/at-least-three-points.md),
fails to be [T₀](../properties/t0.md) and has a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md),
then $X$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

By the [proof of finiteness](trivial-stabilizer-not-t0-finite.md), the only
homeomorphism besides the identity interchanges two points and fixes all
others. A third point exists by hypothesis and is fixed by both maps.
$\blacksquare$
