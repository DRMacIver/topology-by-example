---
name: Fixed points in non-$T_0$ spaces with a trivial stabilizer
kind: implication
hypotheses: [~t0, ~nontrivial-point-stabilizers, at-least-three-points]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.PointStabilizers.hfpp_of_not_t0
---
## Statement

If a space with [at least three points](../properties/at-least-three-points.md)
fails [$T_0$](../properties/t0.md) and some point has
[trivial stabilizer](../properties/nontrivial-point-stabilizers.md),
then it has the
[homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The [only nonidentity homeomorphism](trivial-stabilizer-inseparable-pair.md)
is a transposition. Any third point is fixed by both homeomorphisms.
$\blacksquare$
