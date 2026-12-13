/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Refinement
public import TopologyByExample.OpenProblems.Solutions.CpOrdinal.NotLindelof
public import TopologyByExample.Theorems.OnePointCompactlyGenerated
public import TopologyByExample.Operators.OnePoint

/-!
# Consequences of metacompactness for the ordinal example

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open TopologyByExample.CpOrdinal TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0223

open CpTheoryAndFunctionSpaces

/-- TBE-OP-0223. -/
theorem proved0223 : CpOmegaOnePlusOneMetacompact := metacompact_cp

/-- TBE-OP-3111. The identity is already the required embedding. -/
theorem proved3111 : OmegaOnePlusOneEmbedsInMetacompactCp :=
  ⟨OnePoint OmegaOne, inferInstance, id, inferInstance, IsEmbedding.id, metacompact_cp⟩

/-- TBE-OP-0111. The initial segment indicators form an uncountable closed discrete set. -/
theorem disproved0111 : ¬ CpMetacompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance metacompact_cp)

/-- TBE-OP-0304. The same domain is compact Hausdorff. -/
theorem disproved0304 : ¬ CpMetacompactCompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance inferInstance inferInstance metacompact_cp)

private theorem not_tight : ¬CountablyTightSpace (OnePoint OmegaOne) :=
  not_countablyTightSpace_onePoint_of_omegaBounded OmegaOne.omegaBounded OmegaOne.not_compactSpace

/-- TBE-OP-0628. No countable set of ordinals accumulates at the extra point. -/
theorem disproved0628 : ¬ CpMetacompactCompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance inferInstance inferInstance metacompact_cp)

/-- TBE-OP-1857. -/
theorem disproved1857 : ¬ CpMetacompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance metacompact_cp)

private def digit (b : Bool) : ℝ := if b then 1 else 0

private theorem digit_closed : IsClosedEmbedding digit :=
  (continuous_of_discreteTopology : Continuous digit).isClosedEmbedding
    (by intro x y; cases x <;> cases y <;> simp [digit])

variable {X : Type} [TopologicalSpace X]

private def includeBool (f : CpSpaceBool X) : CpSpace X :=
  ⟨digit ∘ f.val, digit_closed.continuous.comp f.property⟩

private theorem range_includeBool :
    range (includeBool (X := X)) = {f | ∀ x, f.val x ∈ range digit} := by
  ext f
  constructor
  · rintro ⟨g, rfl⟩ x
    exact mem_range_self _
  · intro hf
    choose g hg using (show ∀ x, ∃ b, digit b = f.val x from hf)
    have he : digit ∘ g = f.val := funext hg
    have hc : Continuous g :=
      digit_closed.isEmbedding.continuous_iff.mpr (he.symm ▸ f.property)
    exact ⟨⟨g, hc⟩, Subtype.ext he⟩

private theorem includeBool_closed : IsClosedEmbedding (includeBool (X := X)) := by
  have hc : Continuous (includeBool (X := X)) := by
    apply Continuous.subtype_mk
    exact continuous_pi fun x =>
      digit_closed.continuous.comp ((continuous_apply x).comp continuous_subtypeVal)
  have he : IsEmbedding (includeBool (X := X)) :=
    IsEmbedding.of_comp (g := (Subtype.val : CpSpace X → X → ℝ)) hc continuous_subtypeVal
      ((IsEmbedding.piMap (fun _ : X => digit_closed.isEmbedding)).comp IsEmbedding.subtypeVal)
  refine ⟨he, ?_⟩
  rw [range_includeBool, ofPred_forall]
  exact isClosed_iInter fun x => digit_closed.isClosed_range.preimage (CpOrdinal.continuous_eval x)

private theorem range_contains : range iicIndicator ⊆
    range (includeBool (X := OnePoint OmegaOne)) := by
  rw [range_includeBool]
  rintro _ ⟨i, rfl⟩ x
  obtain ⟨z, rfl⟩ := OmegaOnePlusOne.homeomorphWithTop.symm.surjective x
  rw [iicIndicator_apply]
  by_cases h : z ∈ Iic (i : WithTop OmegaOne)
  · exact ⟨true, by simp [h, digit]⟩
  · exact ⟨false, by simp [h, digit]⟩

/-- TBE-OP-3196. Restrict to the closed subspace of binary-valued functions.
All the initial segment indicators remain in that subspace. -/
theorem disproved3196 : ¬ CompactZdCpBoolMetacompactImpliesLindelof := by
  intro h
  let := metacompact_cp
  have hl := h (OnePoint OmegaOne) inferInstance inferInstance inferInstance inferInstance
    includeBool_closed.metacompactSpace
  have hi : IsLindelof (range iicIndicator) := by
    have hpre := (isClosed_range_iicIndicator.preimage includeBool_closed.continuous).isLindelof
    have him := hpre.image includeBool_closed.continuous
    rwa [image_preimage_eq_of_subset range_contains] at him
  obtain ⟨s, hs, hcov⟩ := hi.elim_countable_subcover isolating isOpen_isolating
    (by rintro _ ⟨i, rfl⟩; exact mem_iUnion.mpr ⟨i, iicIndicator_mem_isolating i⟩)
  refine not_countable_univ (hs.mono fun i _ => ?_)
  obtain ⟨j, hj, hij⟩ := mem_iUnion₂.mp (hcov (mem_range_self i))
  rwa [eq_of_iicIndicator_mem_isolating hij]

end TopologyByExample.OpenProblems.Solutions.TbeOp0223
