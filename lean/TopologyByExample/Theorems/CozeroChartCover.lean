/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroCoordinates

/-!
# Gluing local cozero bases along an open shrinking

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EmbedsInWGroup

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- Extend the cozero coordinates of each open piece by zero after
restricting their supports to an open shrinking. -/
theorem of_chart_cover [T0Space X] {ι : Type*} (U W : ι → Set X)
    (hU : ∀ i, IsOpen (U i)) (hpnt : ∀ x, {i | x ∈ U i}.Countable)
    (hn : ∀ i, PerfectlyNormalSpace (U i)) (bases : ∀ i, HasPointCountableBase (U i))
    (hw : ∀ i, IsOpen (W i)) (hs : ∀ i, closure (W i) ⊆ U i) (hwc : ⋃ i, W i = univ) :
    EmbedsInWGroup X := by
  classical
  choose B hb hp using bases
  let I := Σ i : ι, B i
  have choice (i : ι) (j : B i) :
      ∃ f : C(X, ℝ), ∀ x, f x ≠ 0 ↔ ∃ hx : x ∈ U i, (⟨x, hx⟩ : U i) ∈ j.val ∧ x ∈ W i := by
    have := hn i
    let P := j.val ∩ ((↑) : U i → X) ⁻¹' W i
    have hP : IsOpen P := ((hb i).isOpen j.property).inter ((hw i).preimage continuous_subtypeVal)
    obtain ⟨g, hcg, he⟩ := isZeroSet_of_closed_perfectlyNormal hP.isClosed_compl
    let f (x : X) := if hx : x ∈ U i then g ⟨x, hx⟩ else 0
    have hfg (z : U i) : f z.val = g z := dite_eq_left z.property
    have hz (x : X) : f x ≠ 0 ↔ ∃ hx : x ∈ U i, (⟨x, hx⟩ : U i) ∈ j.val ∧ x ∈ W i := by
      by_cases hx : x ∈ U i
      · rw [hfg ⟨x, hx⟩]
        have h0 : g ⟨x, hx⟩ = 0 ↔ (⟨x, hx⟩ : U i) ∉ P := Set.ext_iff.mp he _
        simp only [ne_eq, h0, not_not]
        exact ⟨fun h ↦ ⟨hx, h⟩, fun ⟨_, h⟩ ↦ h⟩
      · simp [f, hx]
    refine ⟨⟨f, continuous_iff_continuousAt.mpr ?_⟩, hz⟩
    intro x
    by_cases hx : x ∈ U i
    · change ContinuousAt f (Subtype.val (⟨x, hx⟩ : U i))
      apply (hU i).isOpenEmbedding_subtypeVal.continuousAt_iff.mp
      rw [show f ∘ Subtype.val = g from funext hfg]
      exact hcg.continuousAt
    · apply (continuousAt_const (y := (0 : ℝ))).congr
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds (mt (@hs i x) hx)] with z hz'
      exact Eq.symm (by_contra fun h ↦ hz' (subset_closure ((hz z).mp h).choose_spec.2))
  choose f hff using choice
  refine of_coordinates (ι := I) (fun k ↦ f k.1 k.2) ?_ ?_
  · intro x s hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, W i from hwc.symm ▸ mem_univ x)
    let y : U i := ⟨x, hs i (subset_closure hi)⟩
    obtain ⟨b, hb', hy, hs'⟩ := (hb i).mem_nhds_iff.mp
      ((continuous_subtypeVal.tendsto y) hx)
    let j : B i := ⟨b, hb'⟩
    let k : I := ⟨i, j⟩
    refine ⟨k, (hff i j x).mpr ⟨y.property, hy, hi⟩, ?_⟩
    intro z hz
    obtain ⟨hz', hzb, _⟩ := (hff i j z).mp hz
    exact hs' (show (⟨z, hz'⟩ : U i) ∈ b from hzb)
  · intro x
    let R (i : ι) := {j : B i | f i j x ≠ 0}
    have cnt (i : ι) (hi : x ∈ U i) : (R i).Countable := by
      apply ((hp i ⟨x, hi⟩).preimage (show Function.Injective (Subtype.val : B i → Set (U i))
        from Subtype.val_injective)).mono
      intro j hj
      obtain ⟨_, hxj, _⟩ := (hff i j x).mp hj
      exact ⟨j.property, hxj⟩
    have hct : (⋃ i ∈ {i : ι | x ∈ U i}, (Sigma.mk i '' R i : Set I)).Countable :=
      (hpnt x).biUnion fun i hi ↦ (cnt i hi).image _
    apply hct.mono
    rintro ⟨i, j⟩ hj
    obtain ⟨hi, _⟩ := (hff i j x).mp hj
    exact mem_biUnion hi (mem_image_of_mem _ hj)

end

end TopologyByExample.EmbedsInWGroup
