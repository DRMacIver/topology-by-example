/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Isometric embeddings of bounded centrally symmetric sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  {K : Set H}

private theorem twice_norm (x : H) : ‖x + x‖ = 2 * ‖x‖ := by
  rw [← two_smul ℝ, norm_smul, Real.norm_of_nonneg (by norm_num)]

/-- An isometric self-embedding of a bounded symmetric subset of a
real inner product space must preserve its centre, provided the centre
belongs to the set. No compactness or surjectivity is needed. -/
theorem isometry_centre (hk : Bornology.IsBounded K) (hn : ∀ z ∈ K, -z ∈ K)
    (hz : 0 ∈ K) {f : K → K} (hf : Isometry f) : f ⟨0, hz⟩ = ⟨0, hz⟩ := by
  let c := (f ⟨0, hz⟩).val
  have hp (x : K) : ‖(f x).val - c‖ = ‖x.val‖ := by
    change ‖(f x).val - (f ⟨0, hz⟩).val‖ = ‖x.val‖
    simpa only [Subtype.dist_eq, dist_eq_norm, sub_zero] using hf.dist_eq x ⟨0, hz⟩
  let S := range (fun x : K ↦ ‖x.val‖ ^ 2)
  have hb : BddAbove S := by
    obtain ⟨M, hM⟩ := isBounded_iff_forall_norm_le.mp hk
    exact ⟨M ^ 2, by
      rintro _ ⟨x, rfl⟩
      exact pow_le_pow_left₀ (norm_nonneg _) (hM _ x.property) _⟩
  have hu (x : K) : ‖x.val‖ ^ 2 ≤ sSup S := le_csSup hb (mem_range_self x)
  have hm : sSup S ≤ sSup S - ‖c‖ ^ 2 := by
    refine csSup_le ⟨_, mem_range_self (⟨0, hz⟩ : K)⟩ ?_
    rintro _ ⟨x, rfl⟩
    let y : K := ⟨-x.val, hn _ x.property⟩
    have hy : ‖y.val‖ = ‖x.val‖ := norm_neg _
    have hd : ‖(f x).val - (f y).val‖ = 2 * ‖x.val‖ := by
      rw [← twice_norm]
      simpa only [Subtype.dist_eq, dist_eq_norm, y, sub_neg_eq_add] using hf.dist_eq x y
    have he : (f x).val + (f y).val = c + c := by
      have h := parallelogram_law_with_norm ℝ ((f x).val - c) ((f y).val - c)
      rw [sub_sub_sub_cancel_right, hd, hp, hp, hy, sub_add_sub_comm] at h
      exact sub_eq_zero.mp (norm_eq_zero.mp (by nlinarith))
    have h := parallelogram_law_with_norm ℝ (f x).val (f y).val
    rw [he, twice_norm, hd] at h
    change ‖x.val‖ ^ 2 ≤ _
    nlinarith [hu (f x), hu (f y)]
  exact Subtype.ext (show c = 0 from norm_eq_zero.mp (by nlinarith))

/-- Reflection in the origin on a centrally symmetric set. -/
def reflect (hn : ∀ z ∈ K, -z ∈ K) : K ≃ₜ K where
  toFun x := ⟨-x.val, hn _ x.property⟩
  invFun x := ⟨-x.val, hn _ x.property⟩
  left_inv x := Subtype.ext (neg_neg x.val)
  right_inv x := Subtype.ext (neg_neg x.val)
  continuous_toFun := continuous_subtypeVal.neg.subtype_mk _
  continuous_invFun := continuous_subtypeVal.neg.subtype_mk _

omit [InnerProductSpace ℝ H] in
/-- The reflection preserves distances. -/
theorem isometry_reflect (hn : ∀ z ∈ K, -z ∈ K) : Isometry (reflect hn) :=
  Isometry.of_dist_eq fun _ _ ↦ dist_neg_neg _ _

private theorem centre_of_reflect_fixed {hn : ∀ z ∈ K, -z ∈ K}
    (h : ∃ x : K, reflect hn x = x) : 0 ∈ K := by
  obtain ⟨x, hx⟩ := h
  have e : -x.val = x.val := congrArg Subtype.val hx
  have h0 : x.val = 0 := norm_eq_zero.mp (by
    have h := twice_norm x.val
    have hs : x.val + x.val = 0 := (congrArg (· + x.val) e.symm).trans (neg_add_cancel _)
    rw [hs] at h
    simp only [norm_zero] at h
    linarith)
  exact h0 ▸ x.property

/-- Every isometric self-embedding has a fixed point exactly when
the centre belongs to the set. -/
theorem isometry_fixed_iff (hk : Bornology.IsBounded K) (hn : ∀ z ∈ K, -z ∈ K) :
    (∀ f : K → K, Isometry f → ∃ x, f x = x) ↔ 0 ∈ K :=
  ⟨fun h ↦ centre_of_reflect_fixed (h _ (isometry_reflect hn)),
    fun hz _ hf ↦ ⟨_, isometry_centre hk hn hz hf⟩⟩

/-- The centre of a symmetric set must belong to the set if every
homeomorphism of the set has a fixed point. -/
theorem centre_of_homeomorphism_fixed (hn : ∀ z ∈ K, -z ∈ K)
    (h : HomeomorphismFixedPointProperty K) : 0 ∈ K :=
  centre_of_reflect_fixed (h.out (reflect hn))

end TopologyByExample.PlanarLipschitz
