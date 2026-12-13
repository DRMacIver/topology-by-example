/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.OpenProblems.Solutions.TbeOp0018
import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Cardinals
import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Cosmic
import TopologyByExample.Theorems.Networks

/-!
# Countable spread of the square does not imply a countable network

The cosmic form of Todorčević's Conjecture (M) asks whether every regular `T₁` space whose
square has no uncountable discrete subspace has a countable network. A space with a countable
network is hereditarily separable and hereditarily Lindelöf, so this form implies the original
Conjecture (M), which asks only for those two properties. The original conjecture fails in ZFC.
Assaf Shani's *On Moore's partition* (2016), Theorems 13–14 and Corollary 15, gives a two-column
coloring of the first uncountable ordinal; Shani records an earlier announcement by Yinhe Peng and
Liuzhen Wu. Marking the diagonal of each color profile of this coloring gives a regular
nonseparable `T₁` space whose square has countable spread. That space is constructed and verified
in `TopologyByExample.OpenProblems.Solutions.TbeOp0018`, and we deduce from it that the cosmic
form fails as well. The same space refutes the version of the question asked by Gruenhage and Moore,
whose hypothesis is stated with discrete subsets instead of the spread.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0179

open Cardinal
open TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
open TopologyByExample.OpenProblems.CompactaAndHomogeneity

/-- A cosmic space is hereditarily separable. -/
theorem hereditarilySeparableSpace_of_isCosmicSpace {X : Type*} [TopologicalSpace X]
    (h : IsCosmicSpace X) : HereditarilySeparableSpace X := by
  obtain ⟨-, -, 𝒩, h𝒩c, h𝒩⟩ := h
  have : CountableNetwork X := ⟨𝒩, h𝒩c, fun x U hU hx ↦ h𝒩 U hU x hx⟩
  exact CountableNetwork.hereditarilySeparable

/-- The cosmic form of Conjecture (M) implies the original form: a cosmic space is hereditarily
separable and hereditarily Lindelöf. -/
theorem squareCountableSpread_of_cosmic (h : TodorcevicConjectureMCosmic) :
    TodorcevicConjectureMSquareCountableSpread := fun X _ hr ht hs ↦
  have hc : IsCosmicSpace X := h X hr ht hs
  ⟨hereditarilySeparableSpace_of_isCosmicSpace hc,
    TbeOp1242.hereditarilyLindelofSpace_of_isCosmicSpace hc⟩

/-- Countable spread of the square of a regular `T₁` space does not imply that the space is
cosmic. -/
theorem disproved : ¬ TodorcevicConjectureMCosmic := fun h ↦
  TbeOp0018.disproved (squareCountableSpread_of_cosmic h)

/-- In a space of countable spread every discrete subset is countable. -/
theorem countable_of_isDiscrete {Y : Type} [TopologicalSpace Y] (hs : topSpread Y ≤ ℵ₀)
    {D : Set Y} (hD : IsDiscrete D) : D.Countable :=
  Set.countable_coe_iff.mp (mk_le_aleph0_iff.mp ((TbeOp0442.le_spread D hD).trans hs))

/-- The question of Gruenhage and Moore, stated with discrete subsets of the square, implies the
cosmic form of Conjecture (M), stated with the spread of the square. -/
theorem cosmic_of_squareNoUncountableDiscrete
    (h : GruenhageMooreSquareNoUncountableDiscreteCosmic) : TodorcevicConjectureMCosmic :=
  fun X _ hr ht hs ↦ h X hr ht fun _ hD ↦ countable_of_isDiscrete hs hD

/-- A regular `T₁` space whose square has no uncountable discrete subspace need not be cosmic. -/
theorem disproved_squareNoUncountableDiscrete :
    ¬ GruenhageMooreSquareNoUncountableDiscreteCosmic := fun h ↦
  disproved (cosmic_of_squareNoUncountableDiscrete h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0179
