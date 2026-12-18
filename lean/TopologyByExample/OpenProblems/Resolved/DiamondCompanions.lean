/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import TopologyByExample.Spaces.SuslinLine
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Separation

/-!
# First-countable L- and S-spaces together under diamond

Under one hypothesis we obtain a Souslin line and Ostaszewski's space,
and the continuum hypothesis settles the two cardinal comparisons.
For each implication we verify both its premise and its conclusion.
This leaves open whether each premise alone suffices in ZFC.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiamondCompanions

open Ostaszewski OrdinalCombinatorics

private theorem not_lindelof (h : Diamond) : ¬ LindelofSpace (OstaszewskiSpace h) := by
  intro hl
  have : ParacompactSpace (OstaszewskiSpace h) :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact not_compactSpace_ostaszewskiSpace h
    compactSpace_of_paracompactSpace_of_countablyCompactSpace

private theorem hereditary_density {X : Type} [TopologicalSpace X]
    [HereditarilySeparableSpace X] : topHereditaryDensity X ≤ ℵ₀ := by
  apply ciSup_le
  intro Y
  obtain ⟨d, hc, hd⟩ := HereditarilySeparableSpace.out Y
  exact le_trans (csInf_le' ⟨d, hd, rfl⟩) (Cardinal.le_aleph0_iff_set_countable.mpr hc)

private theorem hereditary_lindelof {X : Type} [TopologicalSpace X]
    [HereditarilyLindelofSpace X] : topHereditaryLindelof X ≤ ℵ₀ := by
  apply ciSup_le
  intro Y
  apply csInf_le'
  intro U ho hu
  have hcov : (univ : Set Y) ⊆ ⋃ V ∈ U, id V := by
    simpa only [id, ← sUnion_eq_biUnion, hu] using (subset_refl (univ : Set Y))
  obtain ⟨W, hs, hc, hw⟩ := isLindelof_univ.elim_countable_subcover_image ho hcov
  refine ⟨W, hs, Cardinal.le_aleph0_iff_set_countable.mpr hc, eq_univ_of_forall ?_⟩
  intro y
  obtain ⟨V, hv, hy⟩ := mem_iUnion₂.mp (hw (mem_univ y))
  exact mem_sUnion.mpr ⟨V, hv, hy⟩

private theorem implication_of_both {P Q : Prop} (h : P ∧ Q) : P → Q := fun _ ↦ h.2

/-- TBE-OP-0357. Both kinds of first-countable space exist under diamond. -/
public theorem op0357 (h : Diamond) :
    EncyclopediaAndHandbook.FirstCountableLSpaceImpliesFirstCountableSSpace := by
  apply implication_of_both
  let ht := SetTheory.existsBinarySouslinTree_of_diamond h
  have : HereditarilyLindelofSpace (SuslinLine.Space ht) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact ⟨⟨SuslinLine.Space ht, inferInstance, inferInstance, inferInstance, inferInstance,
      hereditary_lindelof, SuslinLine.not_separableSpace ht⟩,
    ⟨OstaszewskiSpace h, inferInstance, inferInstance, inferInstance, inferInstance,
      hereditary_density, not_lindelof h⟩⟩

/-- TBE-OP-0726. The strict power inequality coexists with an S-space. -/
public theorem op0726 (h : Diamond) :
    CardinalInvariantsAndPartitions.KunenCardinalInequalityImpliesSSpace := by
  apply implication_of_both
  refine ⟨?_, OstaszewskiSpace h, inferInstance, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_lindelof h inferInstance⟩
  rw [Cardinal.two_power_aleph0, SetTheory.ch_of_diamond h]
  exact Cardinal.cantor _

/-- TBE-OP-2115. The bounding and dominating numbers coincide, and the
countably compact noncompact space admits countable open neighbourhoods. -/
public theorem op2115 (h : Diamond) :
    Opit1SetTheoretic.NyikosBEqDOstaszewskiVanDouwen := by
  apply implication_of_both
  have hc := SetTheory.ch_of_diamond h
  let D := chosenDiamondData h
  refine ⟨(CardinalCharacteristics.boundingNumber_eq_aleph_one_of_ch hc).trans
      (CardinalCharacteristics.dominatingNumber_eq_aleph_one_of_ch hc).symm,
    RawSpace D, inferInstance, inferInstance, inferInstance,
    CompactHausdorff.hereditarilySeparable_separable, inferInstance,
    not_compactSpace_rawSpace D, ?_⟩
  intro x
  obtain ⟨γ, hγ⟩ := Conj3ScatteredNormalZD.exists_bound_below_of_countable
    (Set.countable_singleton x)
  exact ⟨CHScattered.belowOf (unitStageData D) γ,
    CHScattered.isOpen_belowOf (unitStageData D) γ, hγ (mem_singleton x),
    Conj3ScatteredNormalZD.countable_below γ⟩

end TopologyByExample.OpenProblems.Resolved.DiamondCompanions
