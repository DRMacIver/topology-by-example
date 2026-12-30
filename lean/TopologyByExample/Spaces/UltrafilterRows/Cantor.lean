/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Selection
public import TopologyByExample.Theorems.UltrafilterRows.Separation

/-!
# A separable locally countable refinement of the whole Cantor space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

/-- Cantor space with a topology defined by the designated rows. -/
abbrev Refinement := Space rows

/-- The continuous bijection onto the original Cantor space. -/
def projection : Refinement ≃ Points := coord rows

theorem projection_continuous : Continuous projection :=
  continuous rows id approaches

theorem size : #Refinement = 𝔠 := (mk_congr projection).trans mk_points

theorem uncountable : Uncountable Refinement :=
  Cardinal.aleph0_lt_mk_iff.mp (size.symm ▸ aleph0_lt_continuum)

theorem hausdorff_space : T2Space Refinement :=
  hausdorff rows id Function.injective_id approaches

theorem discrete_sequences : SequentiallyDiscreteSpace Refinement :=
  no_sequences rows id Function.injective_id approaches

theorem zero_dimensional : ZeroDimensionalSpace Refinement := by
  let := TopologicalSpace.metrizableSpaceMetric Points
  exact zero rows id earlier Function.injective_id approaches

theorem small_neighbourhoods : LocallyCountableSpace Refinement := by
  let := TopologicalSpace.metrizableSpaceMetric Points
  exact locally_countable rows id earlier Function.injective_id approaches

theorem separable : SeparableSpace Refinement := by
  refine ⟨⟨projection ⁻¹' seed, seed_countable.preimage projection.injective, fun x ↦ ?_⟩⟩
  by_cases hx : projection x ∈ seed
  · exact subset_closure hx
  have h := meets (seed_mem hx)
  exact projection.symm_apply_apply x ▸
    (show projection.symm (projection x) ∈ closure (projection ⁻¹' seed) from h)

theorem common : CommonClosure projection := by
  intro A ha h
  have hn (n : ℕ) : (projection '' A n).Nonempty := by
    by_contra he
    apply h
    apply countable_empty.mono
    have hs := iInter_subset (fun n ↦ closure (projection '' A n)) n
    rwa [not_nonempty_iff_eq_empty.mp he, closure_empty] at hs
  choose q hq using fun n ↦ ((ha n).image projection).exists_eq_range (hn n)
  have ht : targets q = ⋂ n, closure (projection '' A n) :=
    iInter_congr fun n ↦ congrArg closure (hq n).symm
  let r : Request := ⟨q, ht.symm ▸ h⟩
  refine ⟨projection.symm (witness r), fun n ↦ ?_⟩
  have hr : projection.symm (witness r) ∈ closure (projection ⁻¹' range (q n)) :=
    meets (witness_mem r n)
  rwa [← hq n, preimage_image_eq _ projection.injective] at hr

theorem countable_extent : ∀ D : Set Refinement, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) :=
  common.extent projection.injective

theorem ultranormal_space : UltranormalSpace Refinement := by
  have := zero_dimensional
  exact common.ultranormal projection.injective projection_continuous

theorem cp : CountablyParacompactSpace Refinement := by
  have := zero_dimensional
  exact common.countably_paracompact projection.injective projection_continuous

end

end TopologyByExample.UltrafilterRows
