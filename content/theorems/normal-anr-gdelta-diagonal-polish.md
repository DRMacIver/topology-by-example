---
name: A Gδ diagonal makes an absolute neighbourhood retract for normal spaces Polish
kind: general
concerns: {properties: [normal, t1, gdelta-diagonal, submetrizable, polish]}
status: lean
lean: TopologyByExample.IsNormalANR.polish_of_gdeltaDiagonal
---
## Statement

An [absolute neighbourhood retract for normal spaces](normal-anr-extensor.md)
with a [Gδ diagonal](../properties/gdelta-diagonal.md) is
[Polish](../properties/polish.md). This applies in particular to
every [submetrizable](../properties/submetrizable.md) absolute
neighbourhood retract for normal spaces.

## Proof

Such a space $Y$ is [normal](../properties/normal.md) and
[T₁](../properties/t1.md), hence Hausdorff. Factor its identity map
through an [open Polish quotient](normal-anr-open-polish-factor.md).
The quotient map is injective since it has a left inverse, and is
therefore a homeomorphism. The last assertion follows because
[submetrizable spaces have a Gδ diagonal](submetrizable-implies-gdelta-diagonal.md).
$\blacksquare$
