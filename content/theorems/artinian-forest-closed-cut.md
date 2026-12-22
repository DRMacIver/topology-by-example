---
name: Closed points in ultraconnected semiregular Artinian forests
kind: implication
hypotheses: [artinian, semiregular, completely-normal, ultraconnected, has-closed-point, ~r0]
conclusion: has-cut-point
status: lean
lean: TopologyByExample.ArtinianSpace.cut_of_closed_forest
---
## Statement

An [ultraconnected](../properties/ultraconnected.md),
[semiregular](../properties/semiregular.md),
[completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) space with a
[closed point](../properties/has-closed-point.md) and failing
[$R_0$](../properties/r0.md) has a [cut point](../properties/has-cut-point.md).

## Proof

The space has [finitely many open sets](artinian-semiregular-implies-finitely-many-open-sets.md).
Its Kolmogorov quotient is therefore [finite](finitely-many-open-sets-finite-kolmogorov-quotient.md),
and failure of $R_0$ gives at least two quotient points. The quotient
retains ultraconnectedness, complete normality and semiregularity,
so it has a [cut point](finite-completely-normal-semiregular-cut-point.md).

The image of the closed point is closed and has singleton fibre.
Every nonempty closed set in the quotient contains this image by
ultraconnectedness. Deleting any other point leaves a space with
the same property, hence a connected space. So this image is the
cut point. Its [singleton fibre](indiscrete-fibres-cut-point.md)
gives a cut point upstairs. $\blacksquare$
