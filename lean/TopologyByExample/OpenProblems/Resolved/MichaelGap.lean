/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Theorems.Banach.Selection.Gap
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.TietzeExtension

/-!
# An ANR-valued neighborhood extension obstruction

On the square the allowed real values at height t have absolute
value at least t. The family above the bottom edge satisfies the
local connectivity condition at each point of its union. Zero is
outside that union and the sign-changing selection on the edge
has no extension to a neighborhood. This gives a negative answer
to TBE-OP-4242.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.Banach TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.MichaelGap

theorem isAnrMetric_real : IsAnrMetric ℝ := by
  refine ⟨inferInstance, ?_⟩
  intro M _ e he
  obtain ⟨r, hr⟩ := ContinuousMap.exists_extension' he (ContinuousMap.id ℝ)
  exact ⟨univ, r, isOpen_univ, subset_univ _, r.continuous.comp continuous_subtypeVal,
    fun y ↦ congrFun hr y⟩

theorem nonempty_sphere (k : ℕ) : (EuclideanSphere k).Nonempty := by
  let x (i : Fin (k + 1)) : ℝ := if i = 0 then 1 else 0
  have he : ∑ i, (x i) ^ 2 = 1 := by simp [x]
  exact ⟨⟨x, he.le⟩, he⟩

theorem equi_on_union (n : ℕ) :
    IsEquiLCnOn n (Gap.field '' Gap.edgeᶜ) (⋃₀ (Gap.field '' Gap.edgeᶜ)) := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact Gap.nonempty x
  intro y hy U ho hu
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := mem_sUnion.mp hy
  have hne : y ≠ 0 := by
    rintro rfl
    change (x.2 : ℝ) ≤ |(0 : ℝ)| at hm
    rw [abs_zero] at hm
    exact hx (show x.2 = 0 from Subtype.ext (le_antisymm hm x.2.property.1))
  obtain ⟨V, hv, hy, hs, he⟩ := Gap.exists_interval_extension hne ho hu
  refine ⟨V, hv, hy, hs, ?_⟩
  rintro _ ⟨z, _, rfl⟩ k _ g hg hmem
  refine he z _ _ (nonempty_sphere k) ?_ g hg hmem
  exact isClosed_eq (continuous_finsetSum _ fun i _ ↦
    ((continuous_apply i).comp continuous_subtypeVal).pow 2) continuous_const

/-- A coarse finite bound for the relative dimension is sufficient. -/
theorem relative_dimension : RelDimLe (3 + 1) Gap.edgeᶜ := by
  intro S hs _
  have hd := CWComplexes.coveringDimLe_prod_compact PolishSpaces.unitInterval_dimAtMostOne.out
    PolishSpaces.unitInterval_dimAtMostOne.out
  have h := PolishSpaces.coveringDimLe_of_isClosedEmbedding hs.isClosedEmbedding_subtypeVal hd
  intro m U ho hc
  obtain ⟨V, hv, hsub, hcov, horder⟩ := h m U ho hc
  exact ⟨m, V, fun i ↦ ⟨hv i, i, hsub i⟩, hcov, horder⟩

/-- Equi-local connectivity on the union of the relevant values
does not suffice in TBE-OP-4242. -/
theorem not_op4242 : ¬ GutevMichaelEquiLCnAnrSelectionNeighborhoodExtension := by
  intro h
  have hs := h (I × I) ℝ 3 inferInstance inferInstance inferInstance isAnrMetric_real
    Gap.edgeᶜ Gap.field relative_dimension
    (lowerHemicontinuous_iff_isOpen_inter_nonempty.mp Gap.lowerHemicontinuous_field)
    (fun x ↦ ⟨Gap.nonempty x, Gap.isClosed_field x⟩)
    (fun _ hx ↦ Gap.eq_univ (notMem_compl_iff.mp hx)) (equi_on_union _)
  exact Gap.no_extension (hs Gap.edge Gap.partialValue Gap.isClosed_edge
    Gap.continuous_partialValue (fun x ↦ (Gap.eq_univ x.property).ge (mem_univ _)))

end TopologyByExample.OpenProblems.Solutions.MichaelGap
