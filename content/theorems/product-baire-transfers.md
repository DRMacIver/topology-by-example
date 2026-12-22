---
name: Baireness of products and reflection onto factors
kind: transfer
operator: product
clauses:
  - [~result.baire, arg1.baire]
  - [~result.baire, arg2.baire]
  - [~arg1.baire, ~arg2.finite, result.baire]
  - [~arg1.finite, ~arg2.baire, result.baire]
  - [~arg1.baire, ~arg2.locally-compact, ~arg2.well-filtered, result.baire]
conditions: [arg1.nonempty, arg2.nonempty]
exchange: true
status: lean
lean: TopologyByExample.baireSpace_prod_of_locallyCompact_wellFiltered
lean_proof: "⟨fun h ↦ @TopologyByExample.baireSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.baireSpace_of_prod_right X Y _ _ _ h, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_right X Y _ _ h₁ h₂, fun h₁ h₂ ↦ @TopologyByExample.baireSpace_prod_of_finite_left X Y _ _ h₁ h₂, fun h₁ h₂ h₃ ↦ @TopologyByExample.baireSpace_prod_of_locallyCompact_wellFiltered X Y _ _ h₁ h₂ h₃⟩"
---
## Statement

For nonempty spaces $X$ and $Y$, if $X \times Y$ is [Baire](../properties/baire.md), then both $X$ and $Y$ are Baire. Conversely, $X \times Y$ is Baire whenever one factor is Baire and the other is [finite](../properties/finite.md), or whenever $X$ is Baire and $Y$ is [locally compact](../properties/locally-compact.md) and [well-filtered](../properties/well-filtered.md).

The same holds with the two factors exchanged.

## Proof

*Reflection.* Coordinate projections are open continuous surjections, so preimages of dense open subsets remain dense open.

*Finite factor and locally compact well-filtered factor.* For a sequence of dense open subsets of $X \times Y$ and a nonempty open rectangle $U_0 \times V_0$, Zorn's lemma supplies maximal pairwise-disjoint open rectangles refining the dense open sets at each stage; the Baire property of $X$ produces a point $x \in X$ belonging to the resulting dense open sets at every stage, and well-filteredness on the nested compact saturated neighbourhoods in $Y$ yields a point $y \in Y$ with $(x, y)$ in the intersection.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
