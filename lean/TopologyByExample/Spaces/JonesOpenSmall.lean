/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesOpenOrder

/-!
# Contracting compact subsets toward the graph origin

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.JonesGraph.Example

variable {A : Example}

theorem graph_zero (h : Linear A.graph) : A.point 0 = 0 := by
  have he : A.point 0 = A.point 0 + A.point 0 := by
    simpa using point_affine h 0 0 1
  exact (add_left_cancel (he.symm.trans (add_zero _).symm))

theorem shifted (h : Linear A.graph) (x y : ℝ) (r : ℚ) :
    A.point (-(r * y) + r * x) = (r : ℝ) • (A.point x - A.point y) := by
  have he : A.point (-(r * y)) = -(r • A.point y) := by
    simpa [graph_zero h] using point_affine h 0 y (-r)
  rw [point_affine h, he, smul_sub, sub_eq_neg_add]
  ext <;> simp [Rat.smul_def]

/-- Small positive rational homotheties about a chosen preimage
send prescribed compact sets to a neighbourhood of the origin. -/
theorem small_contraction (h : Linear A.graph) {K : Set A.graph} (hk : IsCompact K)
    {U : Set A.graph} (hu : U ∈ 𝓝 (A.axis.symm 0)) (t : ℝ) :
    ∃ r : ℚ, 0 < r ∧ (r : ℝ) ≤ 1 ∧ ∀ p ∈ K,
      A.lift (fun x ↦ -(r * t) + r * x) p ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  have hz : (0 : Plane) ∈ W := (graph_zero h) ▸ (show A.point 0 ∈ W from hx)
  let F (q : ℝ × A.graph) := q.1 • (q.2.val - A.point t)
  have hc : Continuous F := continuous_fst.smul
    ((continuous_subtypeVal.comp continuous_snd).sub continuous_const)
  have hs : ({0} : Set ℝ) ×ˢ K ⊆ F ⁻¹' W := by
    rintro ⟨_, p⟩ ⟨(rfl : _ = (0 : ℝ)), _⟩
    simpa [F] using hz
  obtain ⟨B, C, hb, -, hb', hc', he⟩ := generalized_tube_lemma isCompact_singleton hk
    (hw.preimage hc) hs
  obtain ⟨a, b, ⟨ha, h₀⟩, hB⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (hb.mem_nhds (singleton_subset_iff.mp hb'))
  obtain ⟨r, hr, hr'⟩ := exists_rat_btwn (lt_min h₀ zero_lt_one)
  refine ⟨r, by exact_mod_cast hr, (lt_min_iff.mp hr').2.le, fun p hp ↦ hv ?_⟩
  change A.point (-(r * t) + r * A.axis p) ∈ W
  rw [shifted h, A.point_axis]
  exact he (show ((r : ℝ), p) ∈ B ×ˢ C from ⟨hB ⟨ha.trans hr, (lt_min_iff.mp hr').1⟩,
    hc' hp⟩)

end TopologyByExample.JonesGraph.Example
