---
name: Compact neighbourhoods in Hurewicz collectionwise Hausdorff D-spaces of countable spread under PFA
kind: implication
hypotheses: [countable-spread, collectionwise-hausdorff, hurewicz, second-category, van-douwen-d-space]
conclusion: ~nowhere-locally-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.somewhere_spread_dSpace
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space](../properties/van-douwen-d-space.md) of
[countable spread](../properties/countable-spread.md) has a
[compact neighbourhood](../properties/nowhere-locally-compact.md)
at some point if it is [Hurewicz](../properties/hurewicz.md) and
of the [second category](../properties/second-category.md).

## Proof

Take a [nonempty open Baire subspace](second-category-open-baire.md)
$Y$. Since $Y$ inherits countable spread, PFA supplies a
[countable family refining open set closures](pfa-baire-spread-open-closures.md)
there. The [finite selection theorem](hurewicz-finite-dense-region.md)
gives a nonempty open set $W$ in the whole space whose closure is
contained in the closure of a finite subunion of each open cover.
The [compactness criterion for collectionwise Hausdorff D-spaces](collectionwise-d-compact-finite-closures.md)
makes $\overline W$ compact. $\blacksquare$
