/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Spaces.ArensSquare

/-!
# TBE-OP-5529: the Arens square is not bihomogeneous

By `ArensSquare.eq_of_continuous`, every continuous real-valued function on `ArensSquare` takes the
same value at the two corners `(0, 0)` and `(1, 0)`. By contrast, the ordinary rational point
`q₀ = (1/8, 1/2)` can be separated from any other point `z ≠ q₀` by a clopen neighbourhood
`{w | |w.x - 1/8| < δ ∧ |w.y - 1/2| < δ}` with irrational `δ ∈ (0, 1/16)` (since every point of the
Arens square in that box is rational, its coordinates never lie on the boundary). Thus no
autohomeomorphism maps `(0, 0)` to `q₀`, so `ArensSquare` is not homogeneous and in particular not
bihomogeneous. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5529

open TopologyByExample TopologyByExample.OpenProblems Set Filter Topology
open ArensPlane ArensSquare

private noncomputable def leftCorner : ArensSquare :=
  ⟨ArensPlane.mk 0 0, isArensSet.left_mem⟩

private noncomputable def rightCorner : ArensSquare :=
  ⟨ArensPlane.mk 1 0, isArensSet.right_mem⟩

private noncomputable def q0 : ArensSquare :=
  ⟨ArensPlane.mk (1 / 8) (1 / 2), .inr (.inr (.inl ⟨1 / 8, 1 / 2, by push_cast; rfl,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩))⟩

private theorem rat_coords_of_mem_box {w : ArensSquare} {δ : ℝ} (hδ : δ ≤ 1 / 16)
    (hx : |w.val.x - 1 / 8| ≤ δ) (hy : |w.val.y - 1 / 2| ≤ δ) :
    ∃ a b : ℚ, w.val.x = a ∧ w.val.y = b := by
  have hxlt : w.val.x < 1 / 4 := by
    have := (abs_le.1 hx).2
    linarith
  have hypos : 0 < w.val.y := by
    have := (abs_le.1 hy).1
    linarith
  rcases w.property with h | h | ⟨a, b, h, -⟩ | ⟨r, h, -⟩
  · exfalso; rw [h, y_mk] at hypos; linarith
  · exfalso; rw [h, y_mk] at hypos; linarith
  · exact ⟨a, b, by rw [h, x_mk], by rw [h, y_mk]⟩
  · exfalso; rw [h, x_mk] at hxlt; linarith

private theorem isClopen_irrat_box {r : ℚ} (hr : 0 < r) (hδ : (r : ℝ) * √2 < 1 / 16) :
    IsClopen {w : ArensSquare | |w.val.x - 1 / 8| < (r : ℝ) * √2 ∧
      |w.val.y - 1 / 2| < (r : ℝ) * √2} := by
  set δ : ℝ := (r : ℝ) * √2
  let U : Set ArensSquare := {w | |w.val.x - 1 / 8| < δ ∧ |w.val.y - 1 / 2| < δ}
  have hδpos : 0 < δ := mul_pos (Rat.cast_pos.2 hr) (by positivity)
  have hδirr : Irrational δ := irrational_sqrt_two.ratCast_mul hr.ne'
  have hopen : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    intro w ⟨hwx, hwy⟩
    have hy0 : w.val.y ≠ 0 := by
      have := (abs_lt.1 hwy).1; linarith
    have hx5 : w.val.x ≠ 1 / 2 := by
      have := (abs_lt.1 hwx).2; linarith
    set η : ℝ := min (δ - |w.val.x - 1 / 8|) (δ - |w.val.y - 1 / 2|)
    have hη : 0 < η := lt_min (sub_pos.2 hwx) (sub_pos.2 hwy)
    refine Filter.mem_of_superset
      ((IsArensSet.hasBasis_nhds_sub (A := arensSet) w).mem_of_mem hη) fun v hv ↦ ?_
    change v.val ∈ basic w.val η at hv
    rw [basic_ord hy0 hx5] at hv
    have hx' : |v.val.x - 1 / 8| < δ := by
      have hηx : η ≤ δ - |w.val.x - 1 / 8| := min_le_left _ _
      calc |v.val.x - 1 / 8| = |(v.val.x - w.val.x) + (w.val.x - 1 / 8)| := by ring_nf
        _ ≤ |v.val.x - w.val.x| + |w.val.x - 1 / 8| := abs_add_le _ _
        _ < η + |w.val.x - 1 / 8| := by linarith [hv.1]
        _ ≤ (δ - |w.val.x - 1 / 8|) + |w.val.x - 1 / 8| := by linarith
        _ = δ := by ring
    have hy' : |v.val.y - 1 / 2| < δ := by
      have hηy : η ≤ δ - |w.val.y - 1 / 2| := min_le_right _ _
      calc |v.val.y - 1 / 2| = |(v.val.y - w.val.y) + (w.val.y - 1 / 2)| := by ring_nf
        _ ≤ |v.val.y - w.val.y| + |w.val.y - 1 / 2| := abs_add_le _ _
        _ < η + |w.val.y - 1 / 2| := by linarith [hv.2.1]
        _ ≤ (δ - |w.val.y - 1 / 2|) + |w.val.y - 1 / 2| := by linarith
        _ = δ := by ring
    exact ⟨hx', hy'⟩
  have hclosed : IsClosed U := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro w hwU
    -- Show `|w.val.x - 1/8| > δ ∨ |w.val.y - 1/2| > δ`
    have hstrict : δ < |w.val.x - 1 / 8| ∨ δ < |w.val.y - 1 / 2| := by
      by_contra hle
      push Not at hle
      obtain ⟨a, b, ha, hb⟩ := rat_coords_of_mem_box hδ.le hle.1 hle.2
      have hne_x : |w.val.x - 1 / 8| ≠ δ := by
        rw [ha]
        have heq : |(a : ℝ) - 1 / 8| = ((|a - 1 / 8| : ℚ) : ℝ) := by push_cast; rfl
        rw [heq]
        exact (hδirr.ne_rat |a - 1 / 8|).symm
      have hne_y : |w.val.y - 1 / 2| ≠ δ := by
        rw [hb]
        have heq : |(b : ℝ) - 1 / 2| = ((|b - 1 / 2| : ℚ) : ℝ) := by push_cast; rfl
        rw [heq]
        exact (hδirr.ne_rat |b - 1 / 2|).symm
      exact hwU ⟨lt_of_le_of_ne hle.1 hne_x, lt_of_le_of_ne hle.2 hne_y⟩
    by_cases hy0 : w.val.y = 0
    · refine Filter.mem_of_superset
        ((IsArensSet.hasBasis_nhds_sub (A := arensSet) w).mem_of_mem
          (show (0 : ℝ) < 1 / 4 by norm_num)) fun v hv hvU ↦ ?_
      change v.val ∈ basic w.val (1 / 4) at hv
      have hvy : |v.val.y| < 1 / 4 := by
        by_cases hwx : w.val.x < 1 / 2
        · rw [basic_left hy0 hwx] at hv
          rcases hv with heq | ⟨_, h2⟩
          · rw [heq, hy0, abs_zero]; norm_num
          · exact h2
        · rw [basic_right hy0 hwx] at hv
          rcases hv with heq | ⟨_, h2⟩
          · rw [heq, hy0, abs_zero]; norm_num
          · exact h2
      have := (abs_lt.1 hvy).2
      have := (abs_lt.1 hvU.2).1
      linarith
    · by_cases hx5 : w.val.x = 1 / 2
      · refine Filter.mem_of_superset
          ((IsArensSet.hasBasis_nhds_sub (A := arensSet) w).mem_of_mem
            (show (0 : ℝ) < 1 / 4 by norm_num)) fun v hv hvU ↦ ?_
        change v.val ∈ basic w.val (1 / 4) at hv
        rw [basic_mid hy0 hx5] at hv
        have := (abs_lt.1 hvU.1).2
        linarith [hv.1]
      · rcases hstrict with hgt | hgt
        · set η : ℝ := |w.val.x - 1 / 8| - δ
          have hη : 0 < η := sub_pos.2 hgt
          refine Filter.mem_of_superset
            ((IsArensSet.hasBasis_nhds_sub (A := arensSet) w).mem_of_mem hη) fun v hv hvU ↦ ?_
          change v.val ∈ basic w.val η at hv
          rw [basic_ord hy0 hx5] at hv
          have htri : |w.val.x - 1 / 8| ≤ |v.val.x - w.val.x| + |v.val.x - 1 / 8| := by
            have := abs_add_le (w.val.x - v.val.x) (v.val.x - 1 / 8)
            rw [abs_sub_comm w.val.x v.val.x] at this
            simpa [sub_add_sub_cancel] using this
          linarith [hv.1, hvU.1]
        · set η : ℝ := |w.val.y - 1 / 2| - δ
          have hη : 0 < η := sub_pos.2 hgt
          refine Filter.mem_of_superset
            ((IsArensSet.hasBasis_nhds_sub (A := arensSet) w).mem_of_mem hη) fun v hv hvU ↦ ?_
          change v.val ∈ basic w.val η at hv
          rw [basic_ord hy0 hx5] at hv
          have htri : |w.val.y - 1 / 2| ≤ |v.val.y - w.val.y| + |v.val.y - 1 / 2| := by
            have := abs_add_le (w.val.y - v.val.y) (v.val.y - 1 / 2)
            rw [abs_sub_comm w.val.y v.val.y] at this
            simpa [sub_add_sub_cancel] using this
          linarith [hv.2.1, hvU.2]
  exact ⟨hclosed, hopen⟩

/-- TBE-OP-5529: the Arens square is not bihomogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchArensSquareHasBihomogeneous := by
  intro hbi
  obtain ⟨h, hleft, _⟩ := hbi.out leftCorner q0
  have hne : h rightCorner ≠ q0 := fun heq ↦ by
    have hlr : leftCorner = rightCorner := h.injective (hleft.trans heq.symm)
    have := congrArg (fun p : ArensSquare ↦ p.val.x) hlr
    norm_num [leftCorner, rightCorner] at this
  have hdpos : 0 < max |(h rightCorner).val.x - 1 / 8| |(h rightCorner).val.y - 1 / 2| := by
    by_contra hle
    push Not at hle
    have hx : (h rightCorner).val.x = 1 / 8 :=
      sub_eq_zero.1 (abs_nonpos_iff.1 ((le_max_left _ _).trans hle))
    have hy : (h rightCorner).val.y = 1 / 2 :=
      sub_eq_zero.1 (abs_nonpos_iff.1 ((le_max_right _ _).trans hle))
    exact hne (Subtype.ext (ArensPlane.ext hx hy))
  set m : ℝ := min (1 / 16) (max |(h rightCorner).val.x - 1 / 8| |(h rightCorner).val.y - 1 / 2|)
  have hm : 0 < m := lt_min (by norm_num) hdpos
  have hs2 : (0 : ℝ) < √2 := by positivity
  obtain ⟨r, hr0, hrm⟩ := exists_rat_btwn (div_pos hm hs2)
  rw [lt_div_iff₀ hs2] at hrm
  have hδ16 : (r : ℝ) * √2 < 1 / 16 := hrm.trans_le (min_le_left _ _)
  have hδd : (r : ℝ) * √2 <
      max |(h rightCorner).val.x - 1 / 8| |(h rightCorner).val.y - 1 / 2| :=
    hrm.trans_le (min_le_right _ _)
  let U : Set ArensSquare :=
    {w | |w.val.x - 1 / 8| < (r : ℝ) * √2 ∧ |w.val.y - 1 / 2| < (r : ℝ) * √2}
  have hUcl : IsClopen U := isClopen_irrat_box (Rat.cast_pos.1 hr0) hδ16
  let V : Set ArensSquare := h ⁻¹' U
  have hVcl : IsClopen V := hUcl.preimage h.continuous
  classical
  let f : ArensSquare → ℝ := fun w ↦ if w ∈ V then 1 else 0
  have hf : Continuous f := by
    rw [continuous_def]
    intro s _
    by_cases h1 : (1 : ℝ) ∈ s <;> by_cases h0 : (0 : ℝ) ∈ s
    · have : f ⁻¹' s = univ := by ext w; by_cases hw : w ∈ V <;> simp [f, hw, h1, h0]
      rw [this]; exact isOpen_univ
    · have : f ⁻¹' s = V := by ext w; by_cases hw : w ∈ V <;> simp [f, hw, h1, h0]
      rw [this]; exact hVcl.isOpen
    · have : f ⁻¹' s = Vᶜ := by ext w; by_cases hw : w ∈ V <;> simp [f, hw, h1, h0]
      rw [this]; exact hVcl.isClosed.isOpen_compl
    · have : f ⁻¹' s = ∅ := by ext w; by_cases hw : w ∈ V <;> simp [f, hw, h1, h0]
      rw [this]; exact isOpen_empty
  have hfl : leftCorner ∈ V := by
    change h leftCorner ∈ U
    rw [hleft]
    have hδpos : 0 < (r : ℝ) * √2 := mul_pos hr0 hs2
    exact ⟨by simp [q0, hδpos], by simp [q0, hδpos]⟩
  have hfr : rightCorner ∉ V := by
    intro hmem
    change |(h rightCorner).val.x - 1 / 8| < (r : ℝ) * √2 ∧
      |(h rightCorner).val.y - 1 / 2| < (r : ℝ) * √2 at hmem
    exact hδd.not_ge (max_le hmem.1.le hmem.2.le)
  have heq := ArensSquare.eq_of_continuous hf
  change f leftCorner = f rightCorner at heq
  simp only [f, hfl, hfr, ↓reduceIte] at heq
  norm_num at heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5529
