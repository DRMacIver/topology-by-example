/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Analysis.Complex.Tietze
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer001
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Theorems.ClopenDispersionTreeDimension
public import TopologyByExample.Theorems.CompactOpenPermutations
public import TopologyByExample.Theorems.Consolidated.CompleteErdos
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
public import TopologyByExample.Theorems.Consolidated.PseudoArcExtension
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.StronglyLocallyHomogeneousCdh

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedABC`

Consolidated from 55 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ClopenDispersionTreeDimension.lean
section _Consolidated_001

/-!
# Resolutions of TBE-OP-5553 and TBE-OP-5554 (dimension of the clopen dispersion tree)

Applies `TopologyByExample.Theorems.ClopenDispersionTreeDimension` to resolve:
* `TBE-OP-5554` (`PartialMatchClopenDispersionTreeHasFiniteDimensional`): **proved**
* `TBE-OP-5553` (`PartialMatchClopenDispersionTreeHasCountableDimensional`): **proved**

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension

/-- The clopen dispersion tree is finite-dimensional (`TBE-OP-5554`). -/
theorem proved_5554 : PartialMatchClopenDispersionTreeHasFiniteDimensional :=
  TopologyByExample.ClopenDispersionTree.instFiniteDimensionalSpace

/-- The clopen dispersion tree is countable-dimensional (`TBE-OP-5553`). -/
theorem proved_5553 : PartialMatchClopenDispersionTreeHasCountableDimensional :=
  TopologyByExample.ClopenDispersionTree.instCountableDimensionalSpace

end TopologyByExample.OpenProblems.Solutions.ClopenDispersionTreeDimension

end
end _Consolidated_001

-- Source: TbeOp5529.lean
section _Consolidated_002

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
            simpa only [one_div, ge_iff_le, sub_add_sub_cancel] using this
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
            simpa only [one_div, ge_iff_le, sub_add_sub_cancel] using this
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

end
end _Consolidated_002

-- Source: TbeOp5530.lean
section _Consolidated_003

/-!
# TBE-OP-5530: Attached dispersion fan does not have the Scott topology

The Knaster–Kuratowski fan with an attached open point specializing to its apex has only one
nontrivial specialization pair, so every directed subset under its specialization preorder has a
greatest element. Hence any singleton `{base x}` with `x ≠ apexPt` is Scott-open in the
specialization preorder, yet `{base (toFan baseParam)}` is not open because `baseParam` is not
isolated in the punctured fan. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5530

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5530: `AttachedDispersionFan` does not carry the Scott topology of its specialization
preorder. -/
theorem disproved : ¬ FrontierMined.PartialMatchAttachedDispersionFanHasScott := by
  intro hscott
  let x₀ : KnasterKuratowskiFan := KnasterKuratowski.toFan KnasterKuratowski.baseParam
  have hx₀_ne : x₀ ≠ KnasterKuratowski.apexPt := by
    have hmem : x₀ ∈ range KnasterKuratowski.toFan := ⟨KnasterKuratowski.baseParam, rfl⟩
    rwa [KnasterKuratowski.range_toFan] at hmem
  let p₀ : AttachedDispersionFan := PointAttachment.base KnasterKuratowski.apexPt x₀
  have hspec_eq : ∀ z : AttachedDispersionFan, SpecLE p₀ z → z = p₀ := by
    intro z hz
    have hret : SpecLE x₀ (PointAttachment.retract KnasterKuratowski.apexPt z) :=
      hz.map (PointAttachment.continuous_retract KnasterKuratowski.apexPt)
    have hxret : PointAttachment.retract KnasterKuratowski.apexPt z = x₀ :=
      (specLE_iff_specializes.1 hret).eq
    rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt z with ⟨y, rfl⟩ | rfl
    · exact congrArg (PointAttachment.base KnasterKuratowski.apexPt) hxret
    · exact (hx₀_ne hxret.symm).elim
  have hspec_max : ∀ D : Set AttachedDispersionFan, D.Nonempty → DirectedOn SpecLE D →
      ∀ s : AttachedDispersionFan, IsSpecLUB D s → s ∈ D := by
    intro D hDne hDdir s hs
    by_contra hsnot
    obtain ⟨d, hdD⟩ := hDne
    have hds : SpecLE d s := hs.1 d hdD
    have hdne : d ≠ s := fun heq ↦ hsnot (heq ▸ hdD)
    have hsp : d = PointAttachment.base KnasterKuratowski.apexPt KnasterKuratowski.apexPt ∧
        s = PointAttachment.point KnasterKuratowski.apexPt := by
      have hret : SpecLE (PointAttachment.retract KnasterKuratowski.apexPt d)
          (PointAttachment.retract KnasterKuratowski.apexPt s) :=
        hds.map (PointAttachment.continuous_retract KnasterKuratowski.apexPt)
      have heqret : PointAttachment.retract KnasterKuratowski.apexPt d =
          PointAttachment.retract KnasterKuratowski.apexPt s :=
        ((specLE_iff_specializes.1 hret).eq).symm
      rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt d with ⟨xd, rfl⟩ | rfl
      · rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt s with ⟨xs, rfl⟩ | rfl
        · exact (hdne (congrArg (PointAttachment.base _) heqret)).elim
        · exact ⟨congrArg (PointAttachment.base _) heqret, rfl⟩
      · rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt s with ⟨xs, rfl⟩ | rfl
        · have hopen := PointAttachment.isOpen_point KnasterKuratowski.apexPt
          have := specLE_iff_forall_isOpen.1 hds _ hopen rfl
          exact (hdne this.symm).elim
        · exact (hdne rfl).elim
    have hDsub : ∀ y ∈ D, SpecLE y d := by
      intro y hyD
      have hys : SpecLE y s := hs.1 y hyD
      by_cases hyne : y = s
      · exact (hsnot (hyne ▸ hyD)).elim
      · have hret := (specLE_iff_specializes.1 (hys.map
          (PointAttachment.continuous_retract KnasterKuratowski.apexPt))).eq
        rcases PointAttachment.eq_base_or_point KnasterKuratowski.apexPt y with ⟨xy, rfl⟩ | rfl
        · rw [hsp.2] at hret
          have : xy = KnasterKuratowski.apexPt := hret.symm
          rw [hsp.1, this]
          exact specLE_refl _
        · exact (hyne hsp.2.symm).elim
    have hsd : SpecLE s d := hs.2 d hDsub
    exact hdne (hds.antisymm hsd)
  have hscott_open : IsScottOpenSpec ({p₀} : Set AttachedDispersionFan) := by
    refine ⟨isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_, fun D hDne hDdir s hs hsU ↦ ?_⟩
    · rw [mem_singleton_iff] at hx
      exact hx ▸ hspec_eq y (hx ▸ hxy)
    · exact ⟨s, hspec_max D hDne hDdir s hs, hsU⟩
  have hopen : IsOpen ({p₀} : Set AttachedDispersionFan) :=
    (hscott.isOpen_iff_isScottOpenSpec {p₀}).2 hscott_open
  have hpre : KnasterKuratowski.toFan ⁻¹'
      (PointAttachment.base KnasterKuratowski.apexPt ⁻¹' {p₀}) = {KnasterKuratowski.baseParam} := by
    ext q
    simp only [mem_preimage, mem_singleton_iff, p₀, x₀]
    constructor
    · intro h
      have h1 : KnasterKuratowski.toFan q = KnasterKuratowski.toFan KnasterKuratowski.baseParam :=
        congrArg (PointAttachment.retract KnasterKuratowski.apexPt) h
      exact KnasterKuratowski.isEmbedding_toFan.injective h1
    · rintro rfl
      rfl
  have hopen_param : IsOpen ({KnasterKuratowski.baseParam} : Set KnasterKuratowski.params) := by
    rw [← hpre]
    exact (hopen.preimage (PointAttachment.continuous_base KnasterKuratowski.apexPt)).preimage
      KnasterKuratowski.continuous_toFan
  exact KnasterKuratowski.not_isOpen_singleton_params KnasterKuratowski.baseParam hopen_param

end TopologyByExample.OpenProblems.Solutions.TbeOp5530

end
end _Consolidated_003

-- Source: TbeOp5533.lean
section _Consolidated_004

/-!
# TBE-OP-5533: the homeomorphism group of the countable power of discrete ℝ is not abelian

The space `ℕ → D`, with `D` the reals carrying the discrete topology, does not have an abelian
homeomorphism group. Let `φ` be the transposition of two points `p ≠ q` of `D`, a homeomorphism
since `D` is discrete. Swapping the coordinates `0` and `1` does not commute with applying `φ`
in coordinate `0` only: applied to the constant sequence `p` in the two orders, they give
sequences differing at coordinate `1`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5533

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5533 fails: the homeomorphism group of `ℕ → WithDiscreteTopology ℝ` is not
abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchBaireMetricCHasAbelianHomeomorphismGroup := by
  classical
  let e := (WithTopology.equiv ℝ ⊥).symm
  let φ : WithDiscreteTopology ℝ ≃ₜ WithDiscreteTopology ℝ :=
    { toEquiv := Equiv.swap (e 0) (e 1)
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  exact not_abelianHomeomorphismGroup_pi (ι := ℕ) (i := 0) (j := 1) (y₀ := e 0) (by decide) φ
    (by simp [φ])

end TopologyByExample.OpenProblems.Solutions.TbeOp5533

end
end _Consolidated_004

-- Source: TbeOp5534.lean
section _Consolidated_005

/-!
# TBE-OP-5534: the countable power of an uncountable discrete space is strongly locally homogeneous

The space `ℕ → D`, with `D` the reals carrying the discrete topology, is strongly locally
homogeneous. It is Hausdorff and zero-dimensional, and its homeomorphism group acts transitively
(coordinatewise transpositions of `D`, which are homeomorphisms since `D` is discrete). In such a
space, for `a ≠ b` in an open set `W` and a homeomorphism `τ` with `τ a = b`, a small clopen set
`A ∋ a` in `W` is disjoint from `τ '' A ⊆ W`, and the map equal to `τ` on `A`, to `τ⁻¹` on
`τ '' A` and to the identity elsewhere is a homeomorphism supported in `W` sending `a` to `b`. A
short standard argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5534

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

/-- TBE-OP-5534 holds: `ℕ → WithDiscreteTopology ℝ` is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchBaireMetricCHasStronglyLocallyHomogeneous := by
  classical
  have : ZeroDimensionalSpace (ℕ → WithDiscreteTopology ℝ) := zeroDimensionalSpace_pi
  refine stronglyLocallyHomogeneousSpace_of_zeroDimensional (pi_transitive fun _ a b ↦ ?_)
  exact ⟨{ toEquiv := Equiv.swap a b
           continuous_toFun := continuous_of_discreteTopology
           continuous_invFun := continuous_of_discreteTopology }, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5534

end
end _Consolidated_005

-- Source: TbeOp5542.lean
section _Consolidated_006

/-!
# TBE-OP-5542: Ultrafilter bridge tree over Bing's Example H is not first countable

`BridgeProfiles.BingH` is `BiconnectedBridgeTree BingExampleH.Space`. Since `BingExampleH.Space`
is nonempty and $T_1$, `BiconnectedBridgeTree.not_firstCountableTopology` directly shows that
`BridgeProfiles.BingH` is not first countable. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5542

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5542: `BridgeProfiles.BingH` is not first countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeBingHHasFirstCountable :=
  BiconnectedBridgeTree.not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.TbeOp5542

end
end _Consolidated_006

-- Source: TbeOp5545.lean
section _Consolidated_007

/-!
# TBE-OP-5545: Ultrafilter bridge tree over the Tychonoff corkscrew is not first countable

`BridgeProfiles.Corkscrew` is `BiconnectedBridgeTree TychonoffCorkscrew.Space`. Since
`TychonoffCorkscrew.Space` is nonempty and $T_1$, `BiconnectedBridgeTree.not_firstCountableTopology`
directly shows that `BridgeProfiles.Corkscrew` is not first countable. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5545

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5545: `BridgeProfiles.Corkscrew` is not first countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeCorkscrewHasFirstCountable :=
  BiconnectedBridgeTree.not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.TbeOp5545

end
end _Consolidated_007

-- Source: TbeOp5551.lean
section _Consolidated_008

/-!
# TBE-OP-5551: `S¹ × ℝP³` is countable dense homogeneous

We prove `FrontierMined.PartialMatchCircleCrossRp3HasCountableDenseHomogeneous`: the product of
the circle and real projective three-space is countable dense homogeneous. The product is a
compact (so completely metrizable) CW-complex, finite-dimensional and homogeneous, so the
library's theorem `CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous` makes
it strongly locally homogeneous; strongly locally homogeneous completely metrizable spaces are
countable dense homogeneous (a classical fact, here
`StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous`). Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5551

open TopologyByExample TopologyByExample.OpenProblems

/-- The circle is homogeneous: left multiplication in the circle group moves any point to any
other. -/
theorem circle_homogeneous : HomogeneousSpace Circle :=
  ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩

/-- TBE-OP-5551 holds: `S¹ × ℝP³` is countable dense homogeneous. -/
theorem proved : FrontierMined.PartialMatchCircleCrossRp3HasCountableDenseHomogeneous := by
  have : CWComplexSpace Circle := CWManifolds.circle_cwComplexSpace
  have : CWComplexSpace RealProjectiveThreeSpace :=
    CWManifolds.realProjectiveThreeSpace_cwComplexSpace
  have : CWComplexSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.cw_compact_finiteDimensional
  have : HomogeneousSpace Circle := circle_homogeneous
  have : HomogeneousSpace RealProjectiveThreeSpace :=
    CWManifolds.realProjectiveThreeSpace_homogeneous
  have : HomogeneousSpace (Circle × RealProjectiveThreeSpace) := PolishSpaces.prod_homogeneous
  have : StronglyLocallyHomogeneousSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  have : TopologicalSpace.MetrizableSpace (Circle × RealProjectiveThreeSpace) :=
    CWComplexes.cw_compact_metrizable
  have : TopologicalSpace.IsCompletelyMetrizableSpace (Circle × RealProjectiveThreeSpace) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact StronglyLocallyHomogeneousCdh.countableDenseHomogeneous_of_stronglyLocallyHomogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5551

end
end _Consolidated_008

-- Source: TbeOp5552.lean
section _Consolidated_009

/-!
# TBE-OP-5552: the circle with a doubled convergent sequence is separable

We prove `FrontierMined.PartialMatchCircleDoubledSequenceHasSeparable`. Take a countable dense set
`D` of the circle and its copy among the points of the circle. A nonempty open set contains a
circle point `z` with all circle points near `z`, or a twin point with all circle points near it
except the point it doubles; since the circle has no isolated points, both kinds of
neighbourhood meet `D`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5552

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems TopologicalSpace
  CircleDoubledSequence

/-- TBE-OP-5552: the circle with a doubled convergent sequence is separable. -/
theorem proved : FrontierMined.PartialMatchCircleDoubledSequenceHasSeparable := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense Circle
  refine ⟨⟨pt '' D, hDc.image _, dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩⟩
  cases x with
  | pt z =>
    obtain ⟨ε, hε, hU'⟩ := (isOpen_iff.1 hU).1 z hx
    obtain ⟨d, hd, hdD⟩ := Metric.dense_iff.1 hD z ε hε
    exact ⟨pt d, hU' (pt d) hd fun _ _ ↦ nofun, d, hdD, rfl⟩
  | twin n =>
    have : Nontrivial Circle := ⟨⟨1, -1, fun h ↦ by
      have := congrArg (fun z : Circle ↦ (z : ℂ)) h
      norm_num at this⟩⟩
    obtain ⟨ε, hε, hU'⟩ := (isOpen_iff.1 hU).2 n hx
    obtain ⟨y, ⟨hy, -⟩, hyn⟩ := accPt_iff_nhds.1 (PerfectSpace.univ_preperfect (seqPt n) trivial)
      _ (Metric.ball_mem_nhds _ hε)
    obtain ⟨d, ⟨hdb, hdn⟩, hdD⟩ := hD.inter_open_nonempty (Metric.ball (seqPt n) ε ∩ {seqPt n}ᶜ)
      (Metric.isOpen_ball.inter isOpen_compl_singleton) ⟨y, hy, hyn⟩
    exact ⟨pt d, hU' (pt d) hdb fun h ↦ hdn (pt.inj h), d, hdD, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5552

end
end _Consolidated_009

-- Source: TbeOp5558.lean
section _Consolidated_010

/-!
# TBE-OP-5558: the closed-ray topology on the first uncountable ordinal is rigid

We prove `FrontierMined.PartialMatchClosedRayOmegaOneHasRigid`: `ω₁` with the upper-set topology
(whose nonempty open sets are the closed rays `[a, ω₁)`) has no homeomorphism other than the
identity. In this topology a point `a` specializes to `b` exactly when `b ≤ a`, and homeomorphisms
preserve specialization, so every homeomorphism is an order automorphism of `ω₁`. A well-order has
no order automorphism other than the identity. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5558

open TopologyByExample TopologyByExample.OpenProblems Topology

/-- TBE-OP-5558 holds: every homeomorphism of `ω₁` with the upper-set topology is the identity,
since it is an order automorphism of the well-order `ω₁`. -/
theorem proved : FrontierMined.PartialMatchClosedRayOmegaOneHasRigid := by
  refine ⟨fun h ↦ ?_⟩
  let e : OmegaOne ≃o OmegaOne :=
    { toFun := fun a ↦ WithUpperSet.ofUpperSet (h (WithUpperSet.toUpperSet a))
      invFun := fun a ↦ WithUpperSet.ofUpperSet (h.symm (WithUpperSet.toUpperSet a))
      left_inv := fun a ↦ by simp only [WithUpperSet.toUpperSet_ofUpperSet,
          Homeomorph.symm_apply_apply, WithUpperSet.ofUpperSet_toUpperSet]
      right_inv := fun a ↦ by simp only [WithUpperSet.toUpperSet_ofUpperSet,
          Homeomorph.apply_symm_apply, WithUpperSet.ofUpperSet_toUpperSet]
      map_rel_iff' := fun {a b} ↦ by
        simp only [Equiv.coe_fn_mk, WithUpperSet.ofUpperSet_le_ofUpperSet,
          h.isInducing.specializes_iff, WithUpperSet.toUpperSet_specializes_toUpperSet] }
  have he : e = OrderIso.refl OmegaOne := Subsingleton.elim _ _
  ext x
  exact congrArg WithUpperSet.toUpperSet (DFunLike.congr_fun he (WithUpperSet.ofUpperSet x))

end TopologyByExample.OpenProblems.Solutions.TbeOp5558

end
end _Consolidated_010

-- Source: TbeOp5559.lean
section _Consolidated_011

/-!
# TBE-OP-5559: Collapsed Bernstein set is separable

`CollapsedBernstein.Space` is the continuous image of `BernsteinPlane.carrier` under the quotient
map `Collapse.mk`. Since `BernsteinPlane.carrier` is a subspace of `ℝ × ℝ`, it is second countable
and hence separable, so its continuous surjective image `CollapsedBernstein.Space` is separable.
This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5559

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5559: `CollapsedBernstein.Space` is separable. -/
theorem proved : FrontierMined.PartialMatchCollapsedBernsteinSetHasSeparable :=
  Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk

end TopologyByExample.OpenProblems.Solutions.TbeOp5559

end
end _Consolidated_011

-- Source: TbeOp5560.lean
section _Consolidated_012

/-!
# TBE-OP-5560: Collapsed Bernstein set is not σ-compact

Following the argument of `Collapse.sigmaCompactSpace_of_compactSpace`, if `Collapse A` is
σ-compact for a closed σ-compact subset `A` of a pseudometric space `X`, then each closed set
`F n = {x | 1 / (n + 1) ≤ infDist x A}` avoids `A`, maps to a closed (hence σ-compact) subset of
`Collapse A`, and is therefore σ-compact via the open embedding on `Aᶜ`. Taking the countable union
with `A` would make `BernsteinPlane.carrier` σ-compact, contradicting
`BernsteinPlane.not_sigmaCompactSpace`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5560

open TopologyByExample TopologyByExample.OpenProblems

/-- If collapsing a nonempty closed σ-compact subset `A` of a pseudometric space gives a σ-compact
space, then the space itself is σ-compact. -/
private theorem sigmaCompactSpace_of_collapse_sigmaCompactSpace {X : Type*} [PseudoMetricSpace X]
    {A : Set X} (hA : IsClosed A) (hne : A.Nonempty) (hσ : IsSigmaCompact A)
    [SigmaCompactSpace (Collapse A)] : SigmaCompactSpace X := by
  let F : ℕ → Set X := fun n ↦ { x | 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A }
  have hFA (n : ℕ) : F n ⊆ Aᶜ := fun x hx hxA ↦ by
    have hx' : 1 / ((n : ℝ) + 1) ≤ Metric.infDist x A := hx
    rw [Metric.infDist_zero_of_mem hxA] at hx'
    exact (not_le.2 (by positivity : (0 : ℝ) < 1 / ((n : ℝ) + 1))) hx'
  have hFσ (n : ℕ) : IsSigmaCompact (F n) := by
    have hFcl : IsClosed (F n) := isClosed_le continuous_const (Metric.continuous_infDist_pt A)
    have hsat : Collapse.mk A ⁻¹' (Collapse.mk A '' F n) = F n := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro y ⟨x, hx, hxy⟩
      exact Collapse.eq_of_mk_eq_mk_of_notMem hxy (hFA n hx) ▸ hx
    have himgcl : IsClosed (Collapse.mk A '' F n) :=
      Collapse.isQuotientMap_mk.isClosed_preimage.mp (hsat.symm ▸ hFcl)
    have himgσ : IsSigmaCompact (Collapse.mk A '' F n) :=
      isSigmaCompact_univ.of_isClosed_subset himgcl (subset_univ _)
    obtain ⟨K, hKcomp, hKeq⟩ := himgσ
    have hsub : Collapse.mk A '' F n ⊆ range fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val := by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨⟨x, hFA n hx⟩, rfl⟩
    let preK (k : ℕ) : Set ↥(Aᶜ) := (fun x : ↥(Aᶜ) ↦ Collapse.mk A x.val) ⁻¹' K k
    have hpreKcomp (k : ℕ) : IsCompact (preK k) :=
      ((Collapse.isOpenEmbedding_compl hA).isInducing.isCompact_preimage_iff
        ((subset_iUnion K k).trans (hKeq ▸ hsub))).mpr (hKcomp k)
    have hFeq : F n = ⋃ k, Subtype.val '' preK k := by
      ext x
      simp only [mem_iUnion, mem_image, preK, mem_preimage]
      constructor
      · intro hx
        have hmem : Collapse.mk A x ∈ ⋃ k, K k := hKeq.symm ▸ ⟨x, hx, rfl⟩
        obtain ⟨k, hk⟩ := mem_iUnion.1 hmem
        exact ⟨k, ⟨x, hFA n hx⟩, hk, rfl⟩
      · rintro ⟨k, ⟨y, hyA⟩, hyK, rfl⟩
        have hmem : Collapse.mk A y ∈ Collapse.mk A '' F n := hKeq ▸ mem_iUnion.2 ⟨k, hyK⟩
        rw [← hsat]
        exact hmem
    rw [hFeq]
    exact isSigmaCompact_iUnion_of_isCompact (fun k ↦ Subtype.val '' preK k)
      fun k ↦ (hpreKcomp k).image continuous_subtypeVal
  have hU : ⋃ o : Option ℕ, o.elim A F = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ A
    · exact mem_iUnion.2 ⟨none, hx⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt ((hA.notMem_iff_infDist_pos hne).1 hx)
      exact mem_iUnion.2 ⟨some n, hn.le⟩
  rw [← isSigmaCompact_univ_iff, ← hU]
  exact isSigmaCompact_iUnion _ fun
    | none => hσ
    | some n => hFσ n

/-- TBE-OP-5560: `CollapsedBernstein.Space` is not σ-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchCollapsedBernsteinSetHasSigmaCompact := by
  intro h
  have : SigmaCompactSpace CollapsedBernstein.Space := h
  have hspec := CollapsedBernstein.exists_set.choose_spec
  have : Countable CollapsedBernstein.collapsedSet :=
    CollapsedBernstein.countable_collapsedSet.to_subtype
  have hσ : IsSigmaCompact CollapsedBernstein.collapsedSet := by
    simpa using isSigmaCompact_iUnion_of_isCompact
      (fun x : CollapsedBernstein.collapsedSet ↦ ({x.val} : Set BernsteinPlane.carrier))
      fun _ ↦ isCompact_singleton
  exact BernsteinPlane.not_sigmaCompactSpace
    (@sigmaCompactSpace_of_collapse_sigmaCompactSpace _ _ CollapsedBernstein.collapsedSet
      hspec.2.1 hspec.1.nonempty hσ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5560

end
end _Consolidated_012

-- Source: TbeOp5562.lean
section _Consolidated_013

/-!
# TBE-OP-5562: the comb space has infinitely many homeomorphism orbits

We disprove `FrontierMined.PartialMatchCombSpaceHasFinitelyManyOrbits`. Define a point `x` of
`CombSpace` to be a *branch point* if its punctured complement `{z : CombSpace // z ≠ x}` admits a
partition into three nonempty pairwise disjoint open sets. Direct inspection shows that the branch
points are precisely the tooth feet `foot n = (1 / (n + 1), 0)` for `n ≥ 1`.

For each `n ≥ 2`, the punctured complement of `foot n` splits into three connected clopen
components: the tooth above `foot n` (containing `0` branch points), the right side
`{z | 1 / (n + 1) < z.1}` (containing exactly `n - 1` branch points `foot 1, …, foot (n - 1)`),
and the left side `{z | z.1 < 1 / (n + 1)}` (containing infinitely many branch points). Since both
the set of branch points and the sizes of finite branch-point intersections with connected clopen
components of the punctured complement are homeomorphism invariants, the points `foot n` (`n ≥ 2`)
lie in pairwise distinct homeomorphism orbits.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5562

open Set Filter Topology TopologicalSpace TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.CombSpace

/-- A point `x` is a branch point if its punctured complement splits into three nonempty pairwise
disjoint open sets. -/
private def isBranchPoint (x : CombSpace) : Prop :=
  ∃ U V W : Set {z : CombSpace // z ≠ x},
    IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
    U.Nonempty ∧ V.Nonempty ∧ W.Nonempty ∧
    Disjoint U V ∧ Disjoint U W ∧ Disjoint V W ∧
    U ∪ V ∪ W = univ

/-- Homeomorphism between punctured complements induced by an autohomeomorphism. -/
private def punctureHomeo (h : CombSpace ≃ₜ CombSpace) (x : CombSpace) :
    {z : CombSpace // z ≠ x} ≃ₜ {z : CombSpace // z ≠ h x} where
  toFun z := ⟨h z.val, fun heq ↦ z.property (h.injective heq)⟩
  invFun z := ⟨h.symm z.val, fun heq ↦ z.property (by simp [← heq])⟩
  left_inv z := Subtype.ext (h.symm_apply_apply z.val)
  right_inv z := Subtype.ext (h.apply_symm_apply z.val)
  continuous_toFun := (h.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (h.symm.continuous.comp continuous_subtypeVal).subtype_mk _

/-- Autohomeomorphisms preserve branch points. -/
private theorem isBranchPoint_map (h : CombSpace ≃ₜ CombSpace) (x : CombSpace) :
    isBranchPoint (h x) ↔ isBranchPoint x := by
  have hfwd : ∀ (k : CombSpace ≃ₜ CombSpace) (a : CombSpace),
      isBranchPoint a → isBranchPoint (k a) := by
    rintro k a ⟨U, V, W, hUo, hVo, hWo, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩
    let e := punctureHomeo k a
    refine ⟨e '' U, e '' V, e '' W,
      e.isOpenMap _ hUo, e.isOpenMap _ hVo, e.isOpenMap _ hWo,
      hUn.image e, hVn.image e, hWn.image e,
      disjoint_image_of_injective e.injective hUV,
      disjoint_image_of_injective e.injective hUW,
      disjoint_image_of_injective e.injective hVW, ?_⟩
    rw [← image_union, ← image_union, hcov, image_univ, e.surjective.range_eq]
  refine ⟨fun hx ↦ ?_, hfwd h x⟩
  have := hfwd h.symm (h x) hx
  simpa only [Homeomorph.symm_apply_apply] using this

/-- The foot `(1 / (n + 1), 0)` of the `n`-th tooth. -/
private noncomputable def foot (n : ℕ) : CombSpace :=
  ⟨(1 / ((n : ℝ) + 1), 0), Or.inl ⟨one_div_succ_mem_Icc n, rfl⟩⟩

private theorem foot_injective : Function.Injective foot := by
  intro m n h
  have h1 : 1 / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) :=
    congrArg (fun p : CombSpace ↦ p.val.1) h
  have h2 : (m : ℝ) + 1 = (n : ℝ) + 1 := inv_injective (by simpa [one_div] using h1)
  exact_mod_cast (by linarith : (m : ℝ) = (n : ℝ))

private theorem one_div_succ_strictAnti : StrictAnti (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) := by
  intro m n hmn
  exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.add_lt_add_right hmn 1)

/-- Any partition of a union of at most two preconnected sets into three pairwise disjoint open sets
is impossible if all three sets are nonempty. -/
private theorem not_isBranchPoint_of_two_preconnected {x : CombSpace}
    {A B : Set (Subtype fun z : CombSpace ↦ z ≠ x)} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAB : A ∪ B = univ) : ¬isBranchPoint x := by
  rintro ⟨U, V, W, hUo, hVo, hWo, ⟨u, hu⟩, ⟨v, hv⟩, ⟨w, hw⟩, hUV, hUW, hVW, hcov⟩
  have hsub : ∀ S : Set {z : CombSpace // z ≠ x}, IsPreconnected S →
      S ⊆ U ∨ S ⊆ V ∨ S ⊆ W := by
    intro S hS
    have h1 : S ⊆ U ∪ (V ∪ W) := by
      intro z _; have hz : z ∈ U ∪ V ∪ W := hcov ▸ mem_univ z; rwa [union_assoc] at hz
    have hdisj1 : S ∩ (U ∩ (V ∪ W)) = ∅ := by
      ext z; simp only [mem_inter_iff, mem_union, mem_empty_iff_false, iff_false, not_and]
      rintro _ hzU (hzV | hzW)
      · exact Set.disjoint_left.1 hUV hzU hzV
      · exact Set.disjoint_left.1 hUW hzU hzW
    rcases isPreconnected_iff_subset_of_disjoint.1 hS U (V ∪ W) hUo (hVo.union hWo) h1 hdisj1
        with hSU | hSVW
    · exact Or.inl hSU
    · right
      have hdisj2 : S ∩ (V ∩ W) = ∅ := by
        ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ hzV hzW; exact Set.disjoint_left.1 hVW hzV hzW
      exact isPreconnected_iff_subset_of_disjoint.1 hS V W hVo hWo hSVW hdisj2
  have hAu := hsub A hA
  have hBu := hsub B hB
  have huAB : u ∈ A ∪ B := hAB ▸ mem_univ u
  have hvAB : v ∈ A ∪ B := hAB ▸ mem_univ v
  have hwAB : w ∈ A ∪ B := hAB ▸ mem_univ w
  rcases hAu with hAU | hAV | hAW <;> rcases hBu with hBU | hBV | hBW
  · rcases hvAB with hvA | hvB
    · exact Set.disjoint_left.1 hUV (hAU hvA) hv
    · exact Set.disjoint_left.1 hUV (hBU hvB) hv
  · rcases hwAB with hwA | hwB
    · exact Set.disjoint_left.1 hUW (hAU hwA) hw
    · exact Set.disjoint_left.1 hVW (hBV hwB) hw
  · rcases hvAB with hvA | hvB
    · exact Set.disjoint_left.1 hUV (hAU hvA) hv
    · exact Set.disjoint_left.1 hVW hv (hBW hvB)
  · rcases hwAB with hwA | hwB
    · exact Set.disjoint_left.1 hVW (hAV hwA) hw
    · exact Set.disjoint_left.1 hUW (hBU hwB) hw
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUV hu (hAV huA)
    · exact Set.disjoint_left.1 hUV hu (hBV huB)
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUV hu (hAV huA)
    · exact Set.disjoint_left.1 hUW hu (hBW huB)
  · rcases hvAB with hvA | hvB
    · exact Set.disjoint_left.1 hVW hv (hAW hvA)
    · exact Set.disjoint_left.1 hUV (hBU hvB) hv
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUW hu (hAW huA)
    · exact Set.disjoint_left.1 hUV hu (hBV huB)
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUW hu (hAW huA)
    · exact Set.disjoint_left.1 hUW hu (hBW huB)

/-- Helper: a subset `S ⊆ comb` is preconnected in `CombSpace` iff it is preconnected in `ℝ × ℝ`. -/
private theorem isPreconnected_preimage_subtypeVal {S : Set (ℝ × ℝ)} (hSc : S ⊆ comb)
    (hS : IsPreconnected S) : IsPreconnected (Subtype.val ⁻¹' S : Set CombSpace) := by
  have heq : (Subtype.val '' (Subtype.val ⁻¹' S : Set CombSpace)) = S := by
    rw [Subtype.image_preimage_coe, inter_eq_right.2 hSc]
  have hind : Topology.IsInducing (Subtype.val : CombSpace → ℝ × ℝ) := ⟨rfl⟩
  exact hind.isPreconnected_image.1 (heq.symm ▸ hS)

/-- Helper: pulling back preconnectedness to `{z : CombSpace // z ≠ x}`. -/
private theorem isPreconnected_puncture {x : CombSpace} {S : Set (ℝ × ℝ)}
    (hSc : S ⊆ comb) (hxS : x.val ∉ S) (hS : IsPreconnected S) :
    IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S} := by
  have h1 : IsPreconnected (Subtype.val ⁻¹' S : Set CombSpace) :=
    isPreconnected_preimage_subtypeVal hSc hS
  have heq : (Subtype.val '' {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S}) =
      (Subtype.val ⁻¹' S : Set CombSpace) := by
    ext w
    simp only [mem_image, mem_ofPred_eq, mem_preimage]
    constructor
    · rintro ⟨z, hz, rfl⟩; exact hz
    · intro hw
      exact ⟨⟨w, fun heq ↦ hxS (heq ▸ hw)⟩, hw, rfl⟩
  have hind : Topology.IsInducing (Subtype.val : {w : CombSpace // w ≠ x} → CombSpace) := ⟨rfl⟩
  exact hind.isPreconnected_image.1 (heq.symm ▸ h1)

/-- Helper: `S = {p ∈ comb | p.1 < a}` is path-connected for `0 < a`. -/
private theorem isPathConnected_comb_lt {a : ℝ} (ha : 0 < a) :
    IsPathConnected {p ∈ comb | p.1 < a} := by
  set S := {p ∈ comb | p.1 < a}
  have h0 : ((0 : ℝ), (0 : ℝ)) ∈ S := ⟨Or.inl ⟨⟨le_rfl, zero_le_one⟩, rfl⟩, ha⟩
  have hbase : Convex ℝ (Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ)) :=
    (convex_Ico 0 (min a 1)).prod (convex_singleton 0)
  have hbase_sub : Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ) ⊆ S := by
    rintro ⟨x, y⟩ ⟨⟨hx0, hxa⟩, rfl⟩
    have hx1 : x ≤ 1 := (hxa.trans_le (min_le_right a 1)).le
    exact ⟨Or.inl ⟨⟨hx0, hx1⟩, rfl⟩, hxa.trans_le (min_le_left a 1)⟩
  have hjoin : ∀ p ∈ S, JoinedIn S p (0, 0) := by
    rintro p ⟨hp, hpa⟩
    have hp1 : p.1 ∈ Icc (0 : ℝ) 1 := by
      rcases hp with ⟨h1, _⟩ | ⟨ht, _⟩
      · exact h1
      · exact teeth_subset_Icc ht
    have h0m : ((0 : ℝ), (0 : ℝ)) ∈ Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ) :=
      ⟨⟨le_rfl, lt_min ha zero_lt_one⟩, rfl⟩
    by_cases hlt1 : p.1 < 1
    · have hfoot : (p.1, (0 : ℝ)) ∈ Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ) :=
        ⟨⟨hp1.1, lt_min hpa hlt1⟩, rfl⟩
      rcases hp with ⟨_, hp2⟩ | ⟨ht, hp2⟩
      · have hp_eq : p = (p.1, 0) := Prod.ext rfl (mem_singleton_iff.1 hp2)
        rw [hp_eq]
        exact joinedIn_of_convex hbase hbase_sub hfoot h0m
      · refine JoinedIn.trans ?_ (joinedIn_of_convex hbase hbase_sub hfoot h0m)
        refine joinedIn_of_convex (E := ℝ × ℝ) ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
          ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
        rintro q ⟨hq1, hq2⟩
        have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
        exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, hq1' ▸ hpa⟩
    · have hp1eq : p.1 = 1 := le_antisymm hp1.2 (not_lt.1 hlt1)
      have h1a : 1 < a := hp1eq ▸ hpa
      have hbase' : Convex ℝ (Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ)) :=
        (convex_Icc 0 1).prod (convex_singleton 0)
      have hbase'_sub : Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) ⊆ S := by
        rintro ⟨x, y⟩ ⟨⟨hx0, hx1⟩, rfl⟩
        exact ⟨Or.inl ⟨⟨hx0, hx1⟩, rfl⟩, hx1.trans_lt h1a⟩
      rcases hp with ⟨h1, hp2⟩ | ⟨ht, hp2⟩
      · exact joinedIn_of_convex hbase' hbase'_sub ⟨h1, hp2⟩ ⟨⟨le_rfl, zero_le_one⟩, rfl⟩
      · have hfoot' : (p.1, (0 : ℝ)) ∈ Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) := ⟨hp1, rfl⟩
        refine JoinedIn.trans ?_
          (joinedIn_of_convex hbase' hbase'_sub hfoot' ⟨⟨le_rfl, zero_le_one⟩, rfl⟩)
        refine joinedIn_of_convex (E := ℝ × ℝ) ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
          (x := p) (y := (p.1, 0)) ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
        rintro q ⟨hq1, hq2⟩
        have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
        exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, hq1' ▸ hpa⟩
  exact isPathConnected_iff.2 ⟨⟨(0, 0), h0⟩, fun x hx y hy ↦ (hjoin x hx).trans (hjoin y hy).symm⟩

/-- Helper: `S = {p ∈ comb | a < p.1}` is path-connected for `a < 1`. -/
private theorem isPathConnected_comb_gt {a : ℝ} (ha : a < 1) :
    IsPathConnected {p ∈ comb | a < p.1} := by
  set S := {p ∈ comb | a < p.1}
  have h1 : ((1 : ℝ), (0 : ℝ)) ∈ S := ⟨Or.inl ⟨⟨zero_le_one, le_rfl⟩, rfl⟩, ha⟩
  have hbase : Convex ℝ (Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ)) :=
    (convex_Ioc (max a 0) 1).prod (convex_singleton 0)
  have hbase_sub : Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ) ⊆ S := by
    rintro ⟨x, y⟩ ⟨⟨hxa, hx1⟩, rfl⟩
    have hx0 : 0 ≤ x := (le_max_right a 0).trans hxa.le
    exact ⟨Or.inl ⟨⟨hx0, hx1⟩, rfl⟩, (le_max_left a 0).trans_lt hxa⟩
  by_cases ha0 : a < 0
  · have hSeq : S = comb := by
      ext p; simp only [S, mem_ofPred_eq, and_iff_left_iff_imp]
      intro hp
      rcases hp with ⟨h1', _⟩ | ⟨ht, _⟩
      · exact ha0.trans_le h1'.1
      · exact ha0.trans_le (teeth_subset_Icc ht).1
    rw [hSeq]
    exact isPathConnected_comb
  · have ha0' : 0 ≤ a := not_lt.1 ha0
    have hjoin' : ∀ p ∈ S, JoinedIn S p (1, 0) := by
      rintro p ⟨hp, hpa⟩
      have hp1 : p.1 ∈ Icc (0 : ℝ) 1 := by
        rcases hp with ⟨h1', _⟩ | ⟨ht, _⟩
        · exact h1'
        · exact teeth_subset_Icc ht
      have h1m : ((1 : ℝ), (0 : ℝ)) ∈ Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ) :=
        ⟨⟨max_lt ha zero_lt_one, le_rfl⟩, rfl⟩
      have hfoot : (p.1, (0 : ℝ)) ∈ Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ) :=
        ⟨⟨max_lt hpa (ha0'.trans_lt hpa), hp1.2⟩, rfl⟩
      rcases hp with ⟨_, hp2⟩ | ⟨ht, hp2⟩
      · have hp_eq : p = (p.1, 0) := Prod.ext rfl (mem_singleton_iff.1 hp2)
        rw [hp_eq]
        exact joinedIn_of_convex hbase hbase_sub hfoot h1m
      · refine JoinedIn.trans ?_ (joinedIn_of_convex hbase hbase_sub hfoot h1m)
        refine joinedIn_of_convex (E := ℝ × ℝ) ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
          ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
        rintro q ⟨hq1, hq2⟩
        have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
        exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, hq1' ▸ hpa⟩
    exact isPathConnected_iff.2
      ⟨⟨(1, 0), h1⟩, fun x hx y hy ↦ (hjoin' x hx).trans (hjoin' y hy).symm⟩

/-- For `n ≥ 1`, `foot n` is a branch point, and its punctured complement splits into three
preconnected clopen components. -/
private theorem foot_split (n : ℕ) (hn : 1 ≤ n) :
    let x := foot n
    let U : Set {z : CombSpace // z ≠ x} := {z | z.val.val.1 < 1 / ((n : ℝ) + 1)}
    let V : Set {z : CombSpace // z ≠ x} := {z | 1 / ((n : ℝ) + 1) < z.val.val.1}
    let W : Set {z : CombSpace // z ≠ x} :=
      {z | z.val.val.1 = 1 / ((n : ℝ) + 1) ∧ 0 < z.val.val.2}
    IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
    IsPreconnected U ∧ IsPreconnected V ∧ IsPreconnected W ∧
    U.Nonempty ∧ V.Nonempty ∧ W.Nonempty ∧
    Disjoint U V ∧ Disjoint U W ∧ Disjoint V W ∧
    U ∪ V ∪ W = univ := by
  intro x U V W
  have hc1 : Continuous (fun z : {w : CombSpace // w ≠ x} ↦ z.val.val.1) :=
    continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hc2 : Continuous (fun z : {w : CombSpace // w ≠ x} ↦ z.val.val.2) :=
    continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hUo : IsOpen U := isOpen_lt hc1 continuous_const
  have hVo : IsOpen V := isOpen_lt continuous_const hc1
  have hWo : IsOpen W := by
    let a : ℝ := 1 / ((n : ℝ) + 2)
    let b : ℝ := 1 / (n : ℝ)
    have hEq : W = {z | a < z.val.val.1 ∧ z.val.val.1 < b ∧ 0 < z.val.val.2} := by
      ext z
      simp only [W, mem_ofPred_eq]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨?_, ?_, h2⟩
        · rw [h1]; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
        · rw [h1]; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      · rintro ⟨ha, hb, h2⟩
        refine ⟨?_, h2⟩
        rcases z.val.property with ⟨_, hy0⟩ | ⟨ht, _⟩
        · exact absurd (mem_singleton_iff.1 hy0) h2.ne'
        · rcases ht with h0 | ⟨k, hk⟩
          · change z.val.val.1 = 0 at h0
            have hapos : 0 < a := by positivity
            linarith
          · change 1 / ((k : ℝ) + 1) = z.val.val.1 at hk
            have hk_le : k ≤ n := by
              by_contra hgt
              have hle : (n : ℝ) + 2 ≤ (k : ℝ) + 1 := by
                exact_mod_cast (show n + 2 ≤ k + 1 by omega)
              have := one_div_le_one_div_of_le (by positivity) hle
              linarith
            have hn_le : n ≤ k := by
              by_contra hlt
              have hle : (k : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast (show k + 1 ≤ n by omega)
              have := one_div_le_one_div_of_le (by positivity) hle
              linarith
            have hkn : k = n := by omega
            rw [← hk, hkn]
    rw [hEq]
    exact (isOpen_lt continuous_const hc1).inter
      ((isOpen_lt hc1 continuous_const).inter (isOpen_lt continuous_const hc2))
  have hUc : IsPreconnected U := by
    have h := (isPathConnected_comb_lt (a := 1 / ((n : ℝ) + 1)) (by positivity)).isConnected.2
    have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | p.1 < 1 / ((n : ℝ) + 1)})
      (fun _ hp ↦ hp.1) (fun hmem ↦ lt_irrefl _ hmem.2) h
    convert h' using 1
    ext z; simp only [ne_eq, one_div, mem_ofPred_eq, Subtype.coe_prop, true_and, U]
  have hVc : IsPreconnected V := by
    have hlt1 : 1 / ((n : ℝ) + 1) < 1 := by
      rw [div_lt_one (by positivity)]
      exact_mod_cast (show 1 < n + 1 by omega)
    have h := (isPathConnected_comb_gt hlt1).isConnected.2
    have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | 1 / ((n : ℝ) + 1) < p.1})
      (fun _ hp ↦ hp.1) (fun hmem ↦ lt_irrefl _ hmem.2) h
    convert h' using 1
    ext z; simp only [ne_eq, one_div, mem_ofPred_eq, Subtype.coe_prop, true_and, V]
  have hWc : IsPreconnected W := by
    let S : Set (ℝ × ℝ) := ({1 / ((n : ℝ) + 1)} : Set ℝ) ×ˢ Ioc (0 : ℝ) 1
    have hSconn : IsPreconnected S :=
      ((convex_singleton _).prod (convex_Ioc 0 1)).isPreconnected
    have hSc : S ⊆ comb := fun p ⟨hp1, hp2⟩ ↦
      Or.inr ⟨(mem_singleton_iff.1 hp1) ▸ one_div_succ_mem_teeth n, ⟨hp2.1.le, hp2.2⟩⟩
    have hxS : x.val ∉ S := fun h ↦ lt_irrefl (0 : ℝ) h.2.1
    have hEq : W = {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S} := by
      ext z
      simp only [W, S, mem_ofPred_eq, mem_prod, mem_singleton_iff, mem_Ioc]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨h1, h2, ?_⟩
        rcases z.val.property with ⟨_, hy0⟩ | ⟨_, hy⟩
        · exact absurd (mem_singleton_iff.1 hy0) h2.ne'
        · exact hy.2
      · rintro ⟨h1, h2, _⟩
        exact ⟨h1, h2⟩
    rw [hEq]
    exact isPreconnected_puncture hSc hxS hSconn
  have hUn : U.Nonempty := by
    refine ⟨⟨origin, fun h ↦
      one_div_succ_ne_zero n (congrArg (fun p : CombSpace ↦ p.val.1) h.symm)⟩, ?_⟩
    change (0 : ℝ) < 1 / ((n : ℝ) + 1)
    positivity
  have hVn : V.Nonempty := by
    have hlt1 : 1 / ((n : ℝ) + 1) < 1 := by
      rw [div_lt_one (by positivity)]
      exact_mod_cast (show 1 < n + 1 by omega)
    refine ⟨⟨foot 0, fun h ↦ hlt1.ne (by
      have := congrArg (fun p : CombSpace ↦ p.val.1) h
      simpa [foot, x] using this.symm)⟩, ?_⟩
    simpa [V, foot] using hlt1
  have hWn : W.Nonempty := by
    refine ⟨⟨tip n, fun h ↦ by
      have := congrArg (fun p : CombSpace ↦ p.val.2) h
      norm_num [tip, x, foot] at this⟩, rfl, by norm_num [tip]⟩
  have hUV : Disjoint U V := Set.disjoint_left.2 fun _ h1 h2 ↦
    lt_asymm (show _ < 1 / ((n : ℝ) + 1) from h1) h2
  have hUW : Disjoint U W := Set.disjoint_left.2 fun _ h1 h2 ↦ h1.ne h2.1
  have hVW : Disjoint V W := Set.disjoint_left.2 fun _ h1 h2 ↦ h1.ne' h2.1
  have hcov : U ∪ V ∪ W = univ := by
    ext z
    simp only [U, V, W, mem_union, mem_ofPred_eq, mem_univ, iff_true]
    rcases lt_trichotomy z.val.val.1 (1 / ((n : ℝ) + 1)) with hlt | heq | hgt
    · exact Or.inl (Or.inl hlt)
    · right
      refine ⟨heq, ?_⟩
      have hge : 0 ≤ z.val.val.2 := by
        rcases z.val.property with ⟨_, hy0⟩ | ⟨_, hy⟩
        · exact (mem_singleton_iff.1 hy0).ge
        · exact hy.1
      rcases hge.eq_or_lt with h0 | hpos
      · exfalso
        exact z.property (Subtype.ext (Prod.ext heq h0.symm))
      · exact hpos
    · exact Or.inl (Or.inr hgt)
  exact ⟨hUo, hVo, hWo, hUc, hVc, hWc, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩

/-- Points strictly above the base on a nonzero tooth are not branch points. -/
private theorem not_isBranchPoint_of_snd_ne_zero {x : CombSpace}
    (hxne0 : x.val.1 ≠ 0) (hyne0 : x.val.2 ≠ 0) : ¬isBranchPoint x := by
  intro hx
  have hy_pos : 0 < x.val.2 := by
    have hge : 0 ≤ x.val.2 := by
      rcases x.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
      · exact (mem_singleton_iff.1 hy').ge
      · exact hy'.1
    exact lt_of_le_of_ne hge (Ne.symm hyne0)
  have hxt : x.val.1 ∈ teeth := by
    rcases x.property with ⟨_, hy'⟩ | ⟨ht, _⟩
    · exact absurd (mem_singleton_iff.1 hy') hyne0
    · exact ht
  let S_hi : Set (ℝ × ℝ) := ({x.val.1} : Set ℝ) ×ˢ Ioc x.val.2 1
  have hA : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S_hi} :=
    isPreconnected_puncture (fun p ⟨hp1, hp2⟩ ↦
      Or.inr ⟨(mem_singleton_iff.1 hp1) ▸ hxt, ⟨hy_pos.le.trans hp2.1.le, hp2.2⟩⟩)
      (fun h ↦ lt_irrefl _ h.2.1)
      (((convex_singleton x.val.1).prod (convex_Ioc x.val.2 1)).isPreconnected)
  let S_lo : Set (ℝ × ℝ) := {p ∈ comb | p.1 ≠ x.val.1 ∨ p.2 < x.val.2}
  have hSlo_pc : IsPathConnected S_lo := by
    have h0 : ((0 : ℝ), (0 : ℝ)) ∈ S_lo :=
      ⟨Or.inl ⟨⟨le_rfl, zero_le_one⟩, rfl⟩, Or.inl (Ne.symm hxne0)⟩
    have hbase : Convex ℝ (Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ)) :=
      (convex_Icc 0 1).prod (convex_singleton 0)
    have hbase_sub : Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) ⊆ S_lo := by
      rintro ⟨u, v⟩ ⟨h1, rfl⟩
      exact ⟨Or.inl ⟨h1, rfl⟩, Or.inr hy_pos⟩
    have hjoin : ∀ p ∈ S_lo, JoinedIn S_lo p (0, 0) := by
      rintro p ⟨hp, hcond⟩
      rcases hp with ⟨h1, hp2⟩ | ⟨ht, hp2⟩
      · exact joinedIn_of_convex hbase hbase_sub ⟨h1, hp2⟩ ⟨⟨le_rfl, zero_le_one⟩, rfl⟩
      · have hfoot : (p.1, (0 : ℝ)) ∈ Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) :=
          ⟨teeth_subset_Icc ht, rfl⟩
        refine JoinedIn.trans ?_
          (joinedIn_of_convex hbase hbase_sub hfoot ⟨⟨le_rfl, zero_le_one⟩, rfl⟩)
        rcases hcond with hne | hlt
        · refine joinedIn_of_convex (E := ℝ × ℝ)
            ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
            ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
          rintro q ⟨hq1, hq2⟩
          have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
          exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, Or.inl (hq1' ▸ hne)⟩
        · refine joinedIn_of_convex (E := ℝ × ℝ)
            ((convex_singleton p.1).prod (convex_Ico 0 x.val.2)) ?_
            ⟨rfl, ⟨hp2.1, hlt⟩⟩ ⟨rfl, ⟨le_rfl, hy_pos⟩⟩
          rintro q ⟨hq1, hq2⟩
          have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
          have hx2le : x.val.2 ≤ 1 := by
            rcases x.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
            · rw [mem_singleton_iff.1 hy']; exact zero_le_one
            · exact hy'.2
          exact ⟨Or.inr ⟨hq1' ▸ ht, ⟨hq2.1, hq2.2.le.trans hx2le⟩⟩, Or.inr hq2.2⟩
    exact isPathConnected_iff.2
      ⟨⟨(0, 0), h0⟩, fun a ha b hb ↦ (hjoin a ha).trans (hjoin b hb).symm⟩
  have hB : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S_lo} :=
    isPreconnected_puncture (fun _ hp ↦ hp.1)
      (fun h ↦ h.2.elim (fun hne ↦ hne rfl) (lt_irrefl _)) hSlo_pc.isConnected.2
  refine not_isBranchPoint_of_two_preconnected hA hB ?_ hx
  ext z
  simp only [mem_union, mem_ofPred_eq, S_hi, S_lo, mem_prod, mem_singleton_iff, mem_Ioc,
    mem_univ, iff_true]
  by_cases h1 : z.val.val.1 = x.val.1
  · rcases lt_trichotomy z.val.val.2 x.val.2 with hlt | heq | hgt
    · exact Or.inr ⟨z.val.property, Or.inr hlt⟩
    · exact (z.property (Subtype.ext (Prod.ext h1 heq))).elim
    · refine Or.inl ⟨h1, hgt, ?_⟩
      rcases z.val.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
      · rw [mem_singleton_iff.1 hy']; exact zero_le_one
      · exact hy'.2
  · exact Or.inr ⟨z.val.property, Or.inl h1⟩

/-- Complete classification of branch points in `CombSpace`: they are precisely `foot n` for
`n ≥ 1`. -/
private theorem isBranchPoint_iff (x : CombSpace) :
    isBranchPoint x ↔ ∃ n : ℕ, 1 ≤ n ∧ x = foot n := by
  constructor
  · intro hx
    by_contra hnot
    push Not at hnot
    rcases eq_or_ne x.val.1 0 with hx0 | hxne0
    · -- `x` lies on the limit tooth `{0} × [0, 1]`: `{z ≠ x}` is preconnected!
      have hS_pc : IsPreconnected {z : {w : CombSpace // w ≠ x} | 0 < z.val.val.1} := by
        have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | 0 < p.1}) (fun _ hp ↦ hp.1)
          (fun h ↦ lt_irrefl (0 : ℝ) (hx0 ▸ h.2))
          (isPathConnected_comb_gt zero_lt_one).isConnected.2
        convert h' using 1
        ext z; simp only [ne_eq, mem_ofPred_eq, Subtype.coe_prop, true_and]
      have hcl : (univ : Set {w : CombSpace // w ≠ x}) ⊆
          closure {z : {w : CombSpace // w ≠ x} | 0 < z.val.val.1} := by
        intro z _
        by_cases hz0 : 0 < z.val.val.1
        · exact subset_closure hz0
        · have hz_eq0 : z.val.val.1 = 0 := by
            have hge : 0 ≤ z.val.val.1 := by
              rcases z.val.property with ⟨h1, _⟩ | ⟨ht, _⟩
              · exact h1.1
              · exact (teeth_subset_Icc ht).1
            exact le_antisymm (not_lt.1 hz0) hge
          have hzy : z.val.val.2 ∈ Icc (0 : ℝ) 1 := by
            rcases z.val.property with ⟨_, hy0⟩ | ⟨_, hy⟩
            · rw [mem_singleton_iff.1 hy0]; exact ⟨le_rfl, zero_le_one⟩
            · exact hy
          let seq : ℕ → {w : CombSpace // w ≠ x} := fun n ↦
            ⟨⟨(1 / ((n : ℝ) + 1), z.val.val.2), Or.inr ⟨one_div_succ_mem_teeth n, hzy⟩⟩,
              fun heq ↦ one_div_succ_ne_zero n
                ((congrArg (fun p : CombSpace ↦ p.val.1) heq).trans hx0)⟩
          have htend : Tendsto seq atTop (𝓝 z) := by
            rw [tendsto_subtype_rng, tendsto_subtype_rng]
            have h1 : Tendsto (fun n : ℕ ↦ ((1 / ((n : ℝ) + 1), z.val.val.2) : ℝ × ℝ))
                atTop (𝓝 (0, z.val.val.2)) :=
              tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds tendsto_const_nhds
            have hzeq : z.val.val = (0, z.val.val.2) := Prod.ext hz_eq0 rfl
            rw [hzeq]
            exact h1
          exact mem_closure_of_tendsto htend (.of_forall fun n ↦ by
            change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity)
      have huniv_pc : IsPreconnected (univ : Set {w : CombSpace // w ≠ x}) :=
        hS_pc.subset_closure (subset_univ _) hcl
      exact not_isBranchPoint_of_two_preconnected huniv_pc isPreconnected_empty (union_empty _) hx
    · have hx1_pos : 0 < x.val.1 := by
        have hge : 0 ≤ x.val.1 := by
          rcases x.property with ⟨h1, _⟩ | ⟨ht, _⟩
          · exact h1.1
          · exact (teeth_subset_Icc ht).1
        exact lt_of_le_of_ne hge (Ne.symm hxne0)
      rcases eq_or_ne x.val.2 0 with hy0 | hyne0
      · -- `x = (a, 0)` with `0 < a ≤ 1`, and `x ≠ foot n` for `n ≥ 1`.
        by_cases hx1 : x.val.1 = 1
        · -- `x = (1, 0) = foot 0`
          have hA : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val.1 < 1} := by
            have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | p.1 < 1})
              (fun _ hp ↦ hp.1) (fun h ↦ lt_irrefl (1 : ℝ) (hx1 ▸ h.2))
              (isPathConnected_comb_lt zero_lt_one).isConnected.2
            convert h' using 1
            ext z; simp only [ne_eq, mem_ofPred_eq, Subtype.coe_prop, true_and]
          let S : Set (ℝ × ℝ) := ({1} : Set ℝ) ×ˢ Ioc (0 : ℝ) 1
          have hB : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S} :=
            isPreconnected_puncture (fun p ⟨hp1, hp2⟩ ↦
              Or.inr ⟨(mem_singleton_iff.1 hp1) ▸ (by simpa using one_div_succ_mem_teeth 0),
                ⟨hp2.1.le, hp2.2⟩⟩)
              (fun h ↦ lt_irrefl (0 : ℝ) (hy0 ▸ h.2.1))
              (((convex_singleton (1 : ℝ)).prod (convex_Ioc 0 1)).isPreconnected)
          refine not_isBranchPoint_of_two_preconnected hA hB ?_ hx
          ext z
          simp only [mem_union, mem_ofPred_eq, S, mem_prod, mem_singleton_iff, mem_Ioc,
            mem_univ, iff_true]
          have hle1 : z.val.val.1 ≤ 1 := by
            rcases z.val.property with ⟨h1, _⟩ | ⟨ht, _⟩
            · exact h1.2
            · exact (teeth_subset_Icc ht).2
          rcases hle1.lt_or_eq with hlt | heq
          · exact Or.inl hlt
          · right
            refine ⟨heq, ?_, ?_⟩
            · have hge : 0 ≤ z.val.val.2 := by
                rcases z.val.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
                · exact (mem_singleton_iff.1 hy').ge
                · exact hy'.1
              rcases hge.eq_or_lt with h0 | hpos
              · exfalso
                exact z.property
                  (Subtype.ext (Prod.ext (heq.trans hx1.symm) (h0.symm.trans hy0.symm)))
              · exact hpos
            · rcases z.val.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
              · rw [mem_singleton_iff.1 hy']; exact zero_le_one
              · exact hy'.2
        · -- `0 < x.1 < 1`, `x.2 = 0`, and `x.1 ∉ teeth`!
          have hxlt1 : x.val.1 < 1 := by
            have hle : x.val.1 ≤ 1 := by
              rcases x.property with ⟨h1, _⟩ | ⟨ht, _⟩
              · exact h1.2
              · exact (teeth_subset_Icc ht).2
            exact lt_of_le_of_ne hle hx1
          have hxnot_teeth : x.val.1 ∉ teeth := by
            rintro (h0 | ⟨n, hn⟩)
            · exact hxne0 h0
            · rcases eq_or_ne n 0 with rfl | hn0
              · exact hx1 (by simpa using hn.symm)
              · exact hnot n (Nat.pos_of_ne_zero hn0)
                  (Subtype.ext (Prod.ext hn.symm hy0))
          have hA : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val.1 < x.val.1} := by
            have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | p.1 < x.val.1})
              (fun _ hp ↦ hp.1) (fun h ↦ lt_irrefl _ h.2)
              (isPathConnected_comb_lt hx1_pos).isConnected.2
            convert h' using 1
            ext z; simp only [ne_eq, mem_ofPred_eq, Subtype.coe_prop, true_and]
          have hB : IsPreconnected {z : {w : CombSpace // w ≠ x} | x.val.1 < z.val.val.1} := by
            have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | x.val.1 < p.1})
              (fun _ hp ↦ hp.1) (fun h ↦ lt_irrefl _ h.2)
              (isPathConnected_comb_gt hxlt1).isConnected.2
            convert h' using 1
            ext z; simp only [ne_eq, mem_ofPred_eq, Subtype.coe_prop, true_and]
          refine not_isBranchPoint_of_two_preconnected hA hB ?_ hx
          ext z
          simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]
          rcases lt_trichotomy z.val.val.1 x.val.1 with hlt | heq | hgt
          · exact Or.inl hlt
          · exfalso
            rcases z.val.property with ⟨_, hy'⟩ | ⟨ht, _⟩
            · exact z.property
                (Subtype.ext (Prod.ext heq ((mem_singleton_iff.1 hy').trans hy0.symm)))
            · exact hxnot_teeth (heq ▸ ht)
          · exact Or.inr hgt
      · exact not_isBranchPoint_of_snd_ne_zero hxne0 hyne0 hx
  · rintro ⟨n, hn, rfl⟩
    obtain ⟨hUo, hVo, hWo, -, -, -, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩ := foot_split n hn
    exact ⟨_, _, _, hUo, hVo, hWo, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩

/-- The topological invariant distinguishing `foot n` for `n ≥ 2`: there exists a nonempty
preconnected clopen subset of the punctured complement of `x` containing finitely many branch
points, with cardinality `k`. -/
private def hasFiniteBranchComp (x : CombSpace) (k : ℕ) : Prop :=
  ∃ C : Set {z : CombSpace // z ≠ x},
    IsClopen C ∧ IsPreconnected C ∧ C.Nonempty ∧
    let S : Set {z : CombSpace // z ≠ x} := {z ∈ C | isBranchPoint z.val}
    S.Finite ∧ S.ncard = k

/-- `hasFiniteBranchComp` is invariant under autohomeomorphisms. -/
private theorem hasFiniteBranchComp_map (h : CombSpace ≃ₜ CombSpace) (x : CombSpace) (k : ℕ) :
    hasFiniteBranchComp (h x) k ↔ hasFiniteBranchComp x k := by
  have hfwd : ∀ (m : CombSpace ≃ₜ CombSpace) (a : CombSpace),
      hasFiniteBranchComp a k → hasFiniteBranchComp (m a) k := by
    rintro m a ⟨C, hCcl, hCpc, hCne, hSfin, hScard⟩
    let e := punctureHomeo m a
    refine ⟨e '' C, ⟨e.isClosedMap _ hCcl.1, e.isOpenMap _ hCcl.2⟩,
      hCpc.image e e.continuous.continuousOn, hCne.image e, ?_, ?_⟩
    · have heq : {z : {w : CombSpace // w ≠ m a} | z ∈ e '' C ∧ isBranchPoint z.val} =
          e '' {z : {w : CombSpace // w ≠ a} | z ∈ C ∧ isBranchPoint z.val} := by
        ext z
        simp only [mem_ofPred_eq, mem_image]
        constructor
        · rintro ⟨⟨w, hwC, rfl⟩, hbp⟩
          exact ⟨w, ⟨hwC, (isBranchPoint_map m w.val).1 hbp⟩, rfl⟩
        · rintro ⟨w, ⟨hwC, hbp⟩, rfl⟩
          exact ⟨⟨w, hwC, rfl⟩, (isBranchPoint_map m w.val).2 hbp⟩
      rw [heq]
      exact hSfin.image e
    · have heq : {z : {w : CombSpace // w ≠ m a} | z ∈ e '' C ∧ isBranchPoint z.val} =
          e '' {z : {w : CombSpace // w ≠ a} | z ∈ C ∧ isBranchPoint z.val} := by
        ext z
        simp only [mem_ofPred_eq, mem_image]
        constructor
        · rintro ⟨⟨w, hwC, rfl⟩, hbp⟩
          exact ⟨w, ⟨hwC, (isBranchPoint_map m w.val).1 hbp⟩, rfl⟩
        · rintro ⟨w, ⟨hwC, hbp⟩, rfl⟩
          exact ⟨⟨w, hwC, rfl⟩, (isBranchPoint_map m w.val).2 hbp⟩
      rw [heq, Set.ncard_image_of_injective _ e.injective, hScard]
  refine ⟨fun hx ↦ ?_, hfwd h x⟩
  have := hfwd h.symm (h x) hx
  simpa only [Homeomorph.symm_apply_apply] using this

/-- For `n ≥ 2` and `k ≥ 1`, `hasFiniteBranchComp (foot n) k` holds iff `k = n - 1`. -/
private theorem hasFiniteBranchComp_foot_iff {n k : ℕ} (hn : 2 ≤ n) (hk : 1 ≤ k) :
    hasFiniteBranchComp (foot n) k ↔ k = n - 1 := by
  obtain ⟨hUo, hVo, hWo, hUc, hVc, hWc, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩ :=
    foot_split n (by omega)
  set x := foot n
  set U : Set {z : CombSpace // z ≠ x} := {z | z.val.val.1 < 1 / ((n : ℝ) + 1)}
  set V : Set {z : CombSpace // z ≠ x} := {z | 1 / ((n : ℝ) + 1) < z.val.val.1}
  set W : Set {z : CombSpace // z ≠ x} :=
    {z | z.val.val.1 = 1 / ((n : ℝ) + 1) ∧ 0 < z.val.val.2}
  have hVcl : IsClopen V := by
    refine ⟨isOpen_compl_iff.1 ?_, hVo⟩
    have hEq : Vᶜ = U ∪ W := by
      ext z
      have hmem : z ∈ U ∪ V ∪ W := hcov ▸ mem_univ z
      simp only [mem_compl_iff, mem_union] at hmem ⊢
      constructor
      · intro hV; rcases hmem with (hU | hV') | hW
        · exact Or.inl hU
        · exact (hV hV').elim
        · exact Or.inr hW
      · rintro (hU | hW) hV
        · exact Set.disjoint_left.1 hUV hU hV
        · exact Set.disjoint_left.1 hVW hV hW
    rw [hEq]
    exact hUo.union hWo
  have hSV : {z ∈ V | isBranchPoint z.val} =
      (fun i : Fin (n - 1) ↦
        (⟨foot (i.val + 1), fun h ↦ by
          have := foot_injective h; omega⟩ : {z : CombSpace // z ≠ x})) '' univ := by
    ext z
    simp only [mem_ofPred_eq, mem_image, mem_univ, true_and]
    constructor
    · rintro ⟨hzV, hbp⟩
      obtain ⟨m, hm1, hm_eq⟩ := (isBranchPoint_iff z.val).1 hbp
      have hm_lt : m < n := by
        by_contra hge
        have hle : 1 / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity)
            (by exact_mod_cast Nat.add_le_add_right (not_lt.1 hge) 1)
        have hval : z.val.val.1 = 1 / ((m : ℝ) + 1) := by rw [hm_eq]; rfl
        linarith [show 1 / ((n : ℝ) + 1) < z.val.val.1 from hzV]
      refine ⟨⟨m - 1, by omega⟩, Subtype.ext ?_⟩
      change foot (m - 1 + 1) = z.val
      rw [Nat.sub_add_cancel hm1, ← hm_eq]
    · rintro ⟨i, rfl⟩
      refine ⟨?_, (isBranchPoint_iff _).2 ⟨i.val + 1, by omega, rfl⟩⟩
      exact one_div_succ_strictAnti (by omega : i.val + 1 < n)
  have hSV_card : ({z ∈ V | isBranchPoint z.val}).ncard = n - 1 := by
    rw [hSV, Set.ncard_image_of_injective _ (fun a b h ↦ by
      have := foot_injective (congrArg Subtype.val h)
      exact Fin.ext (by omega)), Set.ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]
  have hSV_fin : ({z ∈ V | isBranchPoint z.val}).Finite := by
    rw [hSV]; exact finite_univ.image _
  constructor
  · rintro ⟨C, hCcl, hCpc, ⟨c, hcC⟩, hSfin, hScard⟩
    have hC_eq : C = U ∨ C = V ∨ C = W := by
      have h1 : C ⊆ U ∪ (V ∪ W) := fun z _ ↦ by
        have hz : z ∈ U ∪ V ∪ W := hcov ▸ mem_univ z; rwa [union_assoc] at hz
      have hdisj1 : C ∩ (U ∩ (V ∪ W)) = ∅ := by
        ext z; simp only [mem_inter_iff, mem_union, mem_empty_iff_false, iff_false, not_and]
        rintro _ hU (hV | hW)
        · exact Set.disjoint_left.1 hUV hU hV
        · exact Set.disjoint_left.1 hUW hU hW
      have hcl_eq : ∀ {A : Set (Subtype fun z : CombSpace ↦ z ≠ x)},
          IsPreconnected A → C ⊆ A → C = A := by
        intro A hApc hCA
        refine Subset.antisymm hCA fun a haA ↦ ?_
        by_contra haC
        have hcovA : A ⊆ C ∪ Cᶜ := fun z _ ↦ em (z ∈ C)
        obtain ⟨z, _, hz1, hz2⟩ := hApc C Cᶜ hCcl.2 hCcl.1.isOpen_compl hcovA
          ⟨c, hCA hcC, hcC⟩ ⟨a, haA, haC⟩
        exact hz2 hz1
      rcases isPreconnected_iff_subset_of_disjoint.1 hCpc U (V ∪ W) hUo (hVo.union hWo) h1 hdisj1
          with hCU | hCVW
      · exact Or.inl (hcl_eq hUc hCU)
      · have hdisj2 : C ∩ (V ∩ W) = ∅ := by
          ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _ hV hW; exact Set.disjoint_left.1 hVW hV hW
        rcases isPreconnected_iff_subset_of_disjoint.1 hCpc V W hVo hWo hCVW hdisj2
            with hCV | hCW
        · exact Or.inr (Or.inl (hcl_eq hVc hCV))
        · exact Or.inr (Or.inr (hcl_eq hWc hCW))
    rcases hC_eq with rfl | rfl | rfl
    · exfalso
      let f : ℕ → {z : CombSpace // z ≠ x} := fun m ↦
        ⟨foot (n + 1 + m), fun h ↦ by have := foot_injective h; omega⟩
      have hf_inj : Function.Injective f := fun a b h ↦ by
        have := foot_injective (congrArg Subtype.val h); omega
      have hsub : range f ⊆ {z ∈ U | isBranchPoint z.val} := by
        rintro _ ⟨m, rfl⟩
        exact ⟨one_div_succ_strictAnti (by omega : n < n + 1 + m),
          (isBranchPoint_iff _).2 ⟨n + 1 + m, by omega, rfl⟩⟩
      exact Set.infinite_range_of_injective hf_inj (hSfin.subset hsub)
    · exact hScard.symm.trans hSV_card
    · exfalso
      have hemp : {z ∈ W | isBranchPoint z.val} = ∅ := by
        ext z
        simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        intro hzW hbp
        obtain ⟨m, _, hm⟩ := (isBranchPoint_iff z.val).1 hbp
        have h0 : z.val.val.2 = 0 := by rw [hm]; rfl
        exact hzW.2.ne' h0
      rw [hemp, Set.ncard_empty] at hScard
      omega
  · rintro rfl
    exact ⟨V, hVcl, hVc, hVn, hSV_fin, hSV_card⟩

/-- TBE-OP-5562 fails: the comb space has infinitely many homeomorphism orbits, witnessed by the
tooth feet `foot (m + 2)` (`m : ℕ`). -/
theorem disproved : ¬FrontierMined.PartialMatchCombSpaceHasFinitelyManyOrbits := by
  intro hfin
  have _ : Finite (Quotient (homeoOrbitSetoid CombSpace)) := hfin.out
  let g : ℕ → Quotient (homeoOrbitSetoid CombSpace) :=
    fun m ↦ Quotient.mk (homeoOrbitSetoid CombSpace) (foot (m + 2))
  have hg_inj : Function.Injective g := by
    intro a b hab
    obtain ⟨h, hh⟩ := Quotient.exact hab
    have h1 : hasFiniteBranchComp (foot (a + 2)) (a + 1) :=
      (hasFiniteBranchComp_foot_iff (by omega) (by omega)).2 (by omega)
    have h2 : hasFiniteBranchComp (foot (b + 2)) (a + 1) := by
      rw [← hh]
      exact (hasFiniteBranchComp_map h (foot (a + 2)) (a + 1)).2 h1
    have h3 : a + 1 = b + 2 - 1 :=
      (hasFiniteBranchComp_foot_iff (by omega) (by omega)).1 h2
    omega
  exact not_injective_infinite_finite g hg_inj

end TopologyByExample.OpenProblems.Solutions.TbeOp5562

end
end _Consolidated_013

-- Source: TbeOp5566.lean
section _Consolidated_014

/-!
# TBE-OP-5566: the compact complement topology is locally compact

We prove `FrontierMined.PartialMatchCompactComplementHasLocallyCompact`.
The compact complement topology on the reals is coarser than the Euclidean topology, and every
set that is closed in the Euclidean topology is compact in it: the member of a cover containing a
point of the set misses only a Euclidean compact part of the set. Given an open set `U` containing
`x`, its complement `C` is Euclidean compact and misses `x`, so there is a Euclidean open set `O`
containing `C` whose closure is compact and misses `x`. The complement of `O` is then a compact
neighbourhood of `x` inside `U`: it contains the open set complementary to the closure of `O`.
A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5566

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems CompactComplement

/-- A set of the compact complement topology whose underlying set of reals is closed in the
Euclidean topology is compact. -/
theorem isCompact_of_isClosed {K : Set CompactComplement} (hK : IsClosed (ofReal ⁻¹' K)) :
    IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover hx₀)
  have hC : IsCompact (ofReal ⁻¹' (U i)ᶜ) := isCompact_compl_of_isOpen (hU i) ⟨_, hi⟩
  have hK' : IsCompact (K ∩ (U i)ᶜ) := by
    have := (hC.inter_left hK).image continuous_ofReal
    rwa [← preimage_inter, image_preimage_eq _ ofReal_surjective] at this
  obtain ⟨t, ht⟩ := hK'.elim_finite_subcover U hU fun x hx ↦ hcover hx.1
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self i t, hxi⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- The compact complement topology is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace CompactComplement := by
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
  have hC : IsCompact (ofReal ⁻¹' Uᶜ) := isCompact_compl_of_isOpen hU ⟨x, hxU⟩
  have hCx : ofReal ⁻¹' Uᶜ ⊆ {toReal x}ᶜ := by
    rintro r hr rfl
    exact hr hxU
  obtain ⟨O, hO, hCO, hclO, hclOc⟩ :=
    exists_open_between_and_isCompact_closure hC isOpen_compl_singleton hCx
  let s : Set CompactComplement := {y | toReal y ∉ O}
  let t : Set CompactComplement := {y | toReal y ∉ closure O}
  have ht : IsOpen t := by
    refine isOpen_iff.2 (Or.inr ?_)
    convert hclOc using 1
    ext r
    simp only [preimage_compl, preimage_ofPred_eq, toReal_ofReal, mem_compl_iff, mem_ofPred_eq,
        not_not, t]
  have hxt : x ∈ t := fun h ↦ hclO h rfl
  refine ⟨s, mem_of_superset (ht.mem_nhds hxt) fun y hy h ↦ hy (subset_closure h), ?_, ?_⟩
  · intro y hy
    refine hUn ?_
    by_contra hyU
    exact hy (hCO (show ofReal (toReal y) ∈ Uᶜ by simpa using hyU))
  · refine isCompact_of_isClosed ?_
    convert hO.isClosed_compl using 1
    ext r
    simp only [preimage_ofPred_eq, toReal_ofReal, mem_ofPred_eq, mem_compl_iff, s]

/-- TBE-OP-5566: the compact complement topology is locally compact. -/
theorem proved : FrontierMined.PartialMatchCompactComplementHasLocallyCompact :=
  locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5566

end
end _Consolidated_014

-- Source: TbeOp5574.lean
section _Consolidated_015

/-!
# TBE-OP-5574: the connected Eberlein comb is locally path connected

The connected Eberlein comb `ConnectedEberleinComb.Space` carries the topology induced by its
embedding `emb : Space → (Option [0, 1] → ℝ)`. Every basic open product neighbourhood around a
point `x` is path connected: if the coordinate constraint on `some x.base` keeps the height away
from `0`, the entire neighbourhood lies on the single hair over `x.base` and is vertically convex;
otherwise it contains the foot `(x.base, 0)`, and every point in the neighbourhood connects down its
hair to its foot and then along the base to `(x.base, 0)`. A short argument; not claimed as new.

This file was drafted by Claude (Anthropic's AI model) and completed by Gemini (Google DeepMind's
AI model, via Antigravity) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5574

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.ConnectedEberleinComb
  unitInterval Set Filter Topology Metric

private noncomputable def nbhd (x : Space) (J : Set (Option I)) (r : Option I → ℝ) : Set Space :=
  emb ⁻¹' J.pi fun i ↦ ball (emb x i) (r i)

private theorem joinedIn_of_segment {V : Set Space} {φ : ℝ → Space} (hφ : Continuous φ) {a b : ℝ}
    (h : ∀ c ∈ uIcc a b, φ c ∈ V) : JoinedIn V (φ a) (φ b) := by
  have hP : IsPathConnected (φ '' uIcc a b) :=
    ((convex_uIcc a b).isPathConnected nonempty_uIcc).image hφ
  exact (hP.joinedIn _ (mem_image_of_mem φ left_mem_uIcc) _
    (mem_image_of_mem φ right_mem_uIcc)).mono (image_subset_iff.2 h)

private theorem mem_uIcc_unit {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1) {c : ℝ}
    (hc : c ∈ uIcc a b) : c ∈ Icc (0 : ℝ) 1 := by
  simp only [mem_uIcc] at hc
  simp only [mem_Icc] at ha hb ⊢
  rcases hc with h | h <;> constructor <;> linarith [h.1, h.2]

private theorem emb_some_self (y : Space) : emb y (some y.base) = y.height := by simp only [emb,
    ↓reduceIte]

private theorem emb_some_of_ne {y : Space} {u : I} (hu : u ≠ y.base) : emb y (some u) = 0 := by
  simp only [emb, hu, ↓reduceIte]

private theorem emb_some_of_height {y : Space} (u : I) (hy : (y.height : ℝ) = 0) :
    emb y (some u) = 0 := by
  by_cases hu : u = y.base
  · rw [hu, emb_some_self, hy]
  · exact emb_some_of_ne hu

private theorem isPathConnected_nbhd (x : Space) (J : Set (Option I)) (r : Option I → ℝ)
    (hr : ∀ i, 0 < r i) : IsPathConnected (nbhd x J r) := by
  have hc : ∀ i, emb x i ∈ ball (emb x i) (r i) := fun i ↦ mem_ball_self (hr i)
  have hconv : ∀ i, ∀ a b : ℝ, a ∈ ball (emb x i) (r i) → b ∈ ball (emb x i) (r i) →
      ∀ c ∈ uIcc a b, c ∈ ball (emb x i) (r i) := by
    intro i a b ha hb c hcab
    rw [Real.ball_eq_Ioo] at ha hb ⊢
    exact ordConnected_Ioo.uIcc_subset ha hb hcab
  have hhair : ∀ b : I, Continuous fun c : ℝ ↦ hairMap b (projIcc 0 1 zero_le_one c) :=
    fun b ↦ (continuous_hairMap b).comp continuous_projIcc
  have hbase : Continuous fun c : ℝ ↦ baseMap (projIcc 0 1 zero_le_one c) :=
    continuous_baseMap.comp continuous_projIcc
  have hvert : ∀ (b : I) (a a' : I), (∀ u, u ≠ b → some u ∈ J →
      (0 : ℝ) ∈ ball (emb x (some u)) (r (some u))) →
      (none ∈ J → (b : ℝ) ∈ ball (emb x none) (r none)) →
      (some b ∈ J → (a : ℝ) ∈ ball (emb x (some b)) (r (some b))) →
      (some b ∈ J → (a' : ℝ) ∈ ball (emb x (some b)) (r (some b))) →
      JoinedIn (nbhd x J r) (hairMap b a) (hairMap b a') := by
    intro b a a' hoff hnone ha ha'
    have h := joinedIn_of_segment (V := nbhd x J r) (hhair b) (a := a) (b := a')
      fun c hcu i hi ↦ by
        have hc01 := mem_uIcc_unit a.property a'.property hcu
        cases i with
        | none => exact hnone hi
        | some u =>
          by_cases hu : u = b
          · subst hu
            have := emb_some_self (hairMap u (projIcc 0 1 zero_le_one c))
            simp only [hairMap, projIcc_of_mem _ hc01] at this ⊢
            rw [this]
            exact hconv _ _ _ (ha hi) (ha' hi) c hcu
          · have := emb_some_of_ne (y := hairMap b (projIcc 0 1 zero_le_one c)) hu
            simp only [hairMap] at this ⊢
            rw [this]; exact hoff u hu hi
    simpa only [projIcc_val] using h
  by_cases hA : some x.base ∈ J ∧ r (some x.base) ≤ x.height
  · have hbase_eq : ∀ y ∈ nbhd x J r, y.base = x.base := by
      intro y hy
      by_contra hne
      have h := hy _ hA.1
      rw [mem_ball, emb_some_of_ne (Ne.symm hne), emb_some_self, Real.dist_eq,
        zero_sub, abs_neg, abs_of_nonneg x.height.property.1] at h
      exact absurd hA.2 (not_le.2 h)
    have hoff : ∀ u, u ≠ x.base → some u ∈ J → (0 : ℝ) ∈ ball (emb x (some u)) (r (some u)) :=
      fun u hu _ ↦ by rw [emb_some_of_ne hu]; exact mem_ball_self (hr _)
    refine ⟨x, fun i _ ↦ hc i, fun y hy ↦ ?_⟩
    have hb := hbase_eq y hy
    have h := hvert x.base x.height y.height hoff (fun _ ↦ hc none)
      (fun _ ↦ by rw [← emb_some_self x]; exact hc _)
      (fun hi ↦ by
        have h1 : emb y (some x.base) ∈ ball (emb x (some x.base)) (r (some x.base)) := hy _ hi
        rw [← hb] at h1 ⊢
        rwa [emb_some_self] at h1)
    have hx : hairMap x.base x.height = x := rfl
    have hy' : hairMap x.base y.height = y := by cases y; simp only at hb; subst hb; rfl
    rwa [hx, hy'] at h
  · have h0 : ∀ u : I, some u ∈ J → (0 : ℝ) ∈ ball (emb x (some u)) (r (some u)) := by
      intro u hJ
      by_cases hu : u = x.base
      · subst hu
        rw [emb_some_self, mem_ball, Real.dist_eq, zero_sub, abs_neg,
          abs_of_nonneg x.height.property.1]
        exact lt_of_not_ge fun h ↦ hA ⟨hJ, h⟩
      · rw [emb_some_of_ne hu]; exact mem_ball_self (hr _)
    have hb0 : baseMap x.base ∈ nbhd x J r := by
      intro i hi
      cases i with
      | none => exact hc none
      | some u => rw [emb_some_of_height u (by simp only [baseMap, Icc.coe_zero])]; exact h0 u hi
    refine ⟨baseMap x.base, hb0, fun y hy ↦ ?_⟩
    have hseg1 : JoinedIn (nbhd x J r) (baseMap x.base) (baseMap y.base) := by
      have h := joinedIn_of_segment (V := nbhd x J r) hbase (a := x.base) (b := y.base)
        fun c hcu i hi ↦ by
          have hc01 := mem_uIcc_unit x.base.property y.base.property hcu
          cases i with
          | none =>
            change ((projIcc 0 1 zero_le_one c : I) : ℝ) ∈ _
            rw [projIcc_of_mem _ hc01]
            exact hconv none _ _ (hc none) (hy _ hi) c hcu
          | some u =>
            rw [emb_some_of_height u (by simp only [baseMap, Icc.coe_zero])]; exact h0 u hi
      simpa only [projIcc_val] using h
    have hseg2 : JoinedIn (nbhd x J r) (baseMap y.base) y := by
      have h := hvert y.base 0 y.height (fun u _ hi ↦ h0 u hi) (fun hi ↦ hy _ hi)
        (fun hi ↦ by simpa only [Icc.coe_zero, mem_ball, dist_zero, Real.norm_eq_abs] using h0 _ hi)
        (fun hi ↦ by have := hy _ hi; rwa [emb_some_self] at this)
      exact h
    exact hseg1.trans hseg2

/-- TBE-OP-5574: the connected Eberlein comb is locally path connected. -/
theorem proved : FrontierMined.PartialMatchConnectedEberleinCombHasLocallyPathConnected := by
  refine ⟨fun x ↦ ?_⟩
  rw [hasBasis_iff]
  intro U
  constructor
  · intro hU
    rw [isEmbedding_emb.nhds_eq_comap, mem_comap] at hU
    rcases hU with ⟨V, hV, hVU⟩
    rw [nhds_pi, Filter.mem_pi'] at hV
    rcases hV with ⟨J, t, ht, hJt⟩
    have hr : ∀ i, ∃ r : ℝ, 0 < r ∧ ball (emb x i) r ⊆ t i :=
      fun i ↦ Metric.mem_nhds_iff.1 (ht i)
    choose r hrpos hrt using hr
    refine ⟨nbhd x (J : Set (Option I)) r, ⟨?_, isPathConnected_nbhd x J r hrpos⟩, ?_⟩
    · refine ((isOpen_set_pi J.finite_toSet fun i _ ↦ isOpen_ball).preimage continuous_emb).mem_nhds
        fun i _ ↦ mem_ball_self (hrpos i)
    · refine Subset.trans ?_ hVU
      intro y hy
      exact hJt fun i hi ↦ hrt i (hy i hi)
  · rintro ⟨V, ⟨hV, _⟩, hVU⟩
    exact mem_of_superset hV hVU

end TopologyByExample.OpenProblems.Solutions.TbeOp5574

end
end _Consolidated_015

-- Source: TbeOp5575.lean
section _Consolidated_016

/-!
# TBE-OP-5575: the connected Eberlein comb is path connected

The connected Eberlein comb consists of a base `[0, 1] × {0}` with a hair `{t} × [0, 1]` above
each point `t` of the base. The base and each hair are continuous images of `[0, 1]`, so any
point is joined to its foot on the base along its hair, and any two feet are joined along the
base. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5575

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.ConnectedEberleinComb
  unitInterval

/-- Any two values of a continuous map on the unit interval are joined by a path. -/
theorem joined_of_continuous_unitInterval {Y : Type*} [TopologicalSpace Y] {f : I → Y}
    (hf : Continuous f) (a b : I) : Joined (f a) (f b) := by
  have h := (PathConnectedSpace.joined (a : ℝ) (b : ℝ)).map
    (hf.comp (continuous_projIcc (h := zero_le_one)))
  simpa only [Function.comp_apply, Set.projIcc_val] using h

/-- TBE-OP-5575: the connected Eberlein comb is path connected. -/
theorem proved : FrontierMined.PartialMatchConnectedEberleinCombHasPathConnected := by
  refine ⟨fun x y ↦ ?_⟩
  have h1 : ∀ z : Space, Joined z (baseMap z.base) := fun z ↦
    joined_of_continuous_unitInterval (continuous_hairMap z.base) z.height 0
  exact ((h1 x).trans (joined_of_continuous_unitInterval continuous_baseMap x.base y.base)).trans
    (h1 y).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp5575

end
end _Consolidated_016

-- Source: TbeOp5576.lean
section _Consolidated_017

/-!
# TBE-OP-5576: the convergent sequence of non-Hausdorff compact spaces is sober

We prove `FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasSober`. The space is $T_1$
and scattered. In a $T_1$ space an irreducible set with two points is dense in itself (an open set
meeting it at `x` meets the open set `{x}ᶜ` inside it as well), so in a scattered $T_1$ space every
irreducible closed set is a single point, the closure of itself. A short argument; not claimed as
new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5576

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5576: the convergent sequence of non-Hausdorff compact spaces is sober. -/
theorem proved : FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasSober :=
  haveI := ConvergingSequenceNonHausdorff.scatteredSpace
  Sweep29BSober.soberSpace_of_scatteredSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5576

end
end _Consolidated_017

-- Source: TbeOp5577.lean
section _Consolidated_018

/-!
# TBE-OP-5577: the convergent sequence of non-Hausdorff compact spaces is well-filtered

We prove `FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasWellFiltered`. The space is
a scattered $T_1$ space, hence sober (an irreducible set with two points in a $T_1$ space is dense
in itself), and every sober space is well-filtered. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5577

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5577: the convergent sequence of non-Hausdorff compact spaces is well-filtered. -/
theorem proved : FrontierMined.PartialMatchConvergingSequenceNonHausdorffHasWellFiltered :=
  haveI := ConvergingSequenceNonHausdorff.scatteredSpace
  haveI : SoberSpace (OnePoint (OnePoint SequentialFan × ℕ)) :=
    Sweep29BSober.soberSpace_of_scatteredSpace
  wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5577

end
end _Consolidated_018

-- Source: TbeOp5579.lean
section _Consolidated_019

/-!
# TBE-OP-5579: the countable metric hedgehog is contractible

We prove `FrontierMined.PartialMatchCountableMetricHedgehogHasContractible`. The hedgehog is the
set of points of `ℓ¹(ℕ)` with all coordinates in `[0, 1]` and at most one nonzero coordinate. It
is star-shaped about the origin: scaling a point by a factor in `[0, 1]` keeps it in the set. The
straight-line homotopy to the origin therefore contracts it. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5579

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.Spaces.CountableMetricHedgehog

/-- The carrier of the countable metric hedgehog is star-convex about the origin. -/
theorem starConvex_carrier : StarConvex ℝ (0 : E) carrier := by
  intro x hx a b ha hb hab
  simp only [smul_zero, zero_add]
  refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
  · obtain ⟨h0, h1⟩ := hx.1 i
    rw [lp.coeFn_smul, Pi.smul_apply, smul_eq_mul]
    exact ⟨mul_nonneg hb h0, by nlinarith⟩
  · rcases hx.2 i j hij with h | h
    · left; rw [lp.coeFn_smul, Pi.smul_apply, h, smul_zero]
    · right; rw [lp.coeFn_smul, Pi.smul_apply, h, smul_zero]

/-- TBE-OP-5579 holds: the countable metric hedgehog is contractible. -/
theorem proved : FrontierMined.PartialMatchCountableMetricHedgehogHasContractible :=
  starConvex_carrier.contractibleSpace ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5579

end
end _Consolidated_019

-- Source: TbeOp5584.lean
section _Consolidated_020

/-!
# The compact-open homeomorphism group of the countable power of the cofinite naturals

A coordinate hyperplane is the set of functions with a fixed value at a given coordinate.
On a hyperplane, the sequence whose free coordinates all have value `n` tends to every point
of the hyperplane. Its image under a homeomorphism tends to every point of the image. If no
coordinate is fixed on this image, every coordinate of the image sequence eventually avoids
each specified value. The sequence would then converge to every point of the product, which
is impossible since the image is closed and proper. Applying this to the inverse shows that
homeomorphisms permute the coordinate hyperplanes.

The complement of each hyperplane is compact as a product of compact subsets of the cofinite
naturals. A single compact-open test therefore forces agreement on the preimage of a given
hyperplane. Conversely, locally constant preimages of hyperplanes give continuous joint
evaluation, since open sets in the cofinite topology omit only finitely many values. These
criteria give continuity of composition and inversion.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5584

private abbrev A := _root_.CofiniteTopology ℕ
private abbrev P := ℕ → A
private abbrev plane (i : ℕ) (a : A) : Set P := {x | x i = a}
private abbrev IsPlane (s : Set P) := ∃ i a, s = plane i a

private theorem tendsto_of_avoids {I : Type} {l : Filter I} {f : I → A} {a : A}
    (hf : ∀ b ≠ a, ∀ᶠ i in l, f i ≠ b) : Tendsto f l (𝓝 a) := by
  intro U hU
  obtain ⟨ha, hfin⟩ := _root_.CofiniteTopology.mem_nhds_iff.1 hU
  have hev := hfin.eventually_all.2 (fun b hb ↦ hf b (fun e ↦ hb (e ▸ ha)))
  change ∀ᶠ i in l, f i ∈ U
  filter_upwards [hev] with i hi
  by_contra hm
  exact hi _ hm rfl

private theorem closed_plane (i : ℕ) (a : A) : IsClosed (plane i a) :=
  isClosed_singleton.preimage (continuous_apply i)

private theorem compact_off_plane (i : ℕ) (a : A) : IsCompact (plane i a)ᶜ := by
  let s : ℕ → Set A := fun j ↦ if j = i then {a}ᶜ else univ
  have eq : (plane i a)ᶜ = univ.pi s := by
    ext x
    simp only [plane, mem_compl_iff, mem_ofPred_eq, Set.mem_pi, mem_univ, mem_ite_univ_right,
        mem_singleton_iff, forall_const, forall_eq, s]
  exact eq ▸ isCompact_univ_pi fun j ↦ CofiniteTopology.isCompact (s j)

private theorem same_of_le_planes {i j : ℕ} {a b : A} (h : plane i a ⊆ plane j b) :
    plane i a = plane j b := by
  have hab : a = b := h (a := fun _ ↦ a) rfl
  subst b
  have hij : i = j := by
    by_contra! ne
    obtain ⟨a', ha'⟩ := exists_ne a
    let x : P := fun k ↦ if k = j then a' else a
    have hi : x ∈ plane i a := by simp only [plane, mem_ofPred_eq, ne, ↓reduceIte, x]
    have hj := h hi
    exact ha' (by simpa only [plane, mem_ofPred_eq, ↓reduceIte, x] using hj)
  subst j
  rfl

private def diag (i : ℕ) (a : A) (n : ℕ) : P :=
  fun j ↦ if j = i then a else _root_.CofiniteTopology.of n

private theorem tends_diag {x : P} {i : ℕ} {a : A} (hx : x ∈ plane i a) :
    Tendsto (diag i a) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.2
  intro j
  by_cases h : j = i
  · subst j
    simp only [diag, ↓reduceIte, show x i = a from hx, tendsto_const_nhds_iff]
  · apply tendsto_of_avoids
    intro b _
    have hfinite : {n : ℕ | _root_.CofiniteTopology.of n = b}.Finite :=
      (finite_singleton b).preimage _root_.CofiniteTopology.of.injective.injOn
    simpa only [diag, h, ↓reduceIte, ne_eq, ← Nat.cofinite_eq_atTop, eventually_cofinite,
        Decidable.not_not, mem_cofinite, compl_compl] using hfinite.compl_mem_cofinite

private theorem image_within_plane (h : P ≃ₜ P) (i : ℕ) (a : A) :
    ∃ j b, h '' plane i a ⊆ plane j b := by
  by_contra! no
  have ev (j : ℕ) (b : A) : ∀ᶠ n in atTop, h (diag i a n) j ≠ b := by
    obtain ⟨y, ⟨x, hx, rfl⟩, hy⟩ := not_subset.1 (no j b)
    have ht := ((continuous_apply j).comp h.continuous).continuousAt.tendsto.comp (tends_diag hx)
    exact ht (isOpen_compl_singleton.mem_nhds hy)
  obtain ⟨a', hne⟩ := exists_ne a
  let x' : P := fun _ ↦ a'
  have hlim : Tendsto (fun n ↦ h (diag i a n)) atTop (𝓝 (h x')) :=
    tendsto_pi_nhds.2 fun j ↦ tendsto_of_avoids fun b _ ↦ ev j b
  have hc := (h.isClosedMap _ (closed_plane i a)).mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦ mem_image_of_mem _
      (show diag i a n ∈ plane i a by simp only [plane, mem_ofPred_eq, diag, ↓reduceIte]))
  obtain ⟨y, hy, he⟩ := hc
  have e := h.injective he
  subst y
  exact hne hy

private theorem pre_plane (h : P ≃ₜ P) {s : Set P} (hs : IsPlane s) : IsPlane (h ⁻¹' s) := by
  obtain ⟨i, a, rfl⟩ := hs
  obtain ⟨j, b, hb⟩ := image_within_plane h.symm i a
  obtain ⟨k, c, hc⟩ := image_within_plane h j b
  have back : plane i a ⊆ plane k c := fun x hx ↦ by
    have := hc (mem_image_of_mem h (hb (mem_image_of_mem h.symm hx)))
    simpa only [mem_ofPred_eq, Homeomorph.apply_symm_apply] using this
  have eq := same_of_le_planes back
  refine ⟨j, b, Subset.antisymm ?_ ?_⟩
  · intro x hx
    simpa only [mem_ofPred_eq, Homeomorph.symm_apply_apply] using hb (mem_image_of_mem h.symm hx)
  · intro x hx
    exact eq ▸ hc (mem_image_of_mem h hx)

/-- Equip the homeomorphisms of the product with the compact-open topology. -/
local instance compactOpenTopology {Y : Type} [TopologicalSpace Y] : TopologicalSpace (Y ≃ₜ Y) :=
  compactOpenHomeoTopology Y

private theorem eventually_agree (h : P ≃ₜ P) {s : Set P} (hs : IsPlane s) :
    ∀ᶠ (g : P ≃ₜ P) in 𝓝 h, g ⁻¹' s = h ⁻¹' s := by
  obtain ⟨i, a, rfl⟩ := hs
  obtain ⟨j, b,hpre⟩ := pre_plane h ⟨i, a, rfl⟩
  have hind : IsInducing (Homeomorph.toContinuousMap : (P ≃ₜ P) → C(P, P)) := ⟨rfl⟩
  have ht := ContinuousMap.tendsto_nhds_compactOpen.1 (hind.tendsto_nhds_iff.1
    (tendsto_id (x := 𝓝 h))) (plane j b)ᶜ (compact_off_plane j b) (plane i a)ᶜ
    (closed_plane i a).isOpen_compl (by
      intro x hx hbad
      exact hx (hpre ▸ hbad))
  filter_upwards [ht] with g hg
  obtain ⟨k, c, hgpre⟩ := pre_plane g ⟨i, a, rfl⟩
  rw [hgpre, hpre]
  apply same_of_le_planes
  intro x hx
  by_contra hbad
  have hm : x ∈ g ⁻¹' plane i a := hgpre.symm ▸ hx
  exact hg hbad hm

private theorem continuous_of_pre {Y : Type} [TopologicalSpace Y] (f : Y → (P ≃ₜ P))
    (hf : ∀ y s, IsPlane s → ∀ᶠ z in 𝓝 y, f z ⁻¹' s = f y ⁻¹' s) : Continuous f := by
  apply continuous_induced_rng.2
  apply ContinuousMap.continuous_of_continuous_uncurry
  apply continuous_pi
  intro j
  apply continuous_iff_continuousAt.2
  rintro ⟨y, x⟩
  apply tendsto_of_avoids
  intro b hne
  have hp := (continuous_fst.continuousAt (x := (y, x))).tendsto.eventually
    (hf y (plane j b) ⟨j, b, rfl⟩)
  have hx : x ∉ f y ⁻¹' plane j b := fun he ↦ hne he.symm
  have hq := (continuous_snd.continuousAt (x := (y, x))).tendsto.eventually
    (((closed_plane j b).preimage (f y).continuous).isOpen_compl.mem_nhds hx)
  filter_upwards [hp, hq] with p hp hq
  intro he
  apply hq
  rw [← hp]
  exact he

/-- The countable power of the cofinite naturals has a compact-open topological homeomorphism
group. -/
theorem proved :
    FrontierMined.PartialMatchCountablePowerCofiniteNaturalsHasCompactOpenHomeoGroup := by
  constructor
  · apply continuous_of_pre
    rintro ⟨h, g⟩ s hs
    have hg := (continuous_snd.continuousAt (x := (h, g))).tendsto.eventually
      (eventually_agree g hs)
    have hh := (continuous_fst.continuousAt (x := (h, g))).tendsto.eventually
      (eventually_agree h (pre_plane g hs))
    filter_upwards [hh, hg] with p hp hq
    change p.1 ⁻¹' (p.2 ⁻¹' s) = h ⁻¹' (g ⁻¹' s)
    rwa [hq]
  · apply continuous_of_pre
    intro h s hs
    have ht := eventually_agree h (pre_plane h.symm hs)
    filter_upwards [ht] with g hg
    change g.symm ⁻¹' s = h.symm ⁻¹' s
    have hh : h ⁻¹' (h.symm ⁻¹' s) = s := by ext x; simp only [mem_preimage,
        Homeomorph.symm_apply_apply]
    rw [hh] at hg
    calc
      g.symm ⁻¹' s = g.symm ⁻¹' (g ⁻¹' (h.symm ⁻¹' s)) := congrArg (g.symm ⁻¹' ·) hg.symm
      _ = h.symm ⁻¹' s := by ext x; simp only [mem_preimage, Homeomorph.apply_symm_apply]

end TopologyByExample.OpenProblems.Solutions.TbeOp5584

end
end _Consolidated_020

-- Source: TbeOp5585.lean
section _Consolidated_021

/-!
# TBE-OP-5585: the countable power of the cofinite naturals lacks the homeomorphism fixed-point
property

We disprove
`FrontierMined.PartialMatchCountablePowerCofiniteNaturalsHasHomeomorphismFixedPointProperty`.
Every bijection of `ℕ` is a homeomorphism of the cofinite topology on `ℕ`. Take a bijection
without fixed points (exchange `2k` and `2k + 1`, through `Bool × ℕ ≃ ℕ`) and apply it in every
coordinate: the result is a homeomorphism of the countable power with no fixed point. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5585

open TopologyByExample TopologyByExample.OpenProblems

/-- A bijection of `ℕ` without fixed points. -/
private def perm : ℕ ≃ ℕ :=
  Equiv.boolProdNatEquivNat.symm.trans
    ((Equiv.prodCongr (Equiv.swap true false) (Equiv.refl ℕ)).trans Equiv.boolProdNatEquivNat)

private theorem perm_ne (n : ℕ) : perm n ≠ n := by
  intro h
  have h' : (Equiv.prodCongr (Equiv.swap true false) (Equiv.refl ℕ))
      (Equiv.boolProdNatEquivNat.symm n) = Equiv.boolProdNatEquivNat.symm n := by
    apply Equiv.boolProdNatEquivNat.injective
    simpa only [Equiv.boolProdNatEquivNat_symm_apply, Equiv.prodCongr_apply, Equiv.coe_refl,
        Prod.map_apply, id_eq, Equiv.boolProdNatEquivNat_apply, Function.uncurry_apply_pair,
        Nat.bit_bodd_div2, perm, Equiv.trans_apply] using h
  rcases hb : (Equiv.boolProdNatEquivNat.symm n) with ⟨b, m⟩
  rw [hb] at h'
  cases b <;> simp at h'

/-- TBE-OP-5585 fails: applying a fixed-point-free bijection of `ℕ` in every coordinate gives a
homeomorphism of `ℕ → CofiniteTopology ℕ` without fixed points. -/
theorem disproved :
    ¬FrontierMined.PartialMatchCountablePowerCofiniteNaturalsHasHomeomorphismFixedPointProperty :=
    by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.piCongrRight fun _ : ℕ ↦ HomeoGroups.cofiniteHomeo perm)
  have h0 := congrFun hx 0
  simp only [Homeomorph.piCongrRight_apply, HomeoGroups.cofiniteHomeo_apply] at h0
  exact perm_ne _ (CofiniteTopology.of.injective (h0.trans (Equiv.apply_symm_apply _ _).symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp5585

end
end _Consolidated_021

-- Source: TbeOp5589.lean
section _Consolidated_022

/-!
# Homeomorphisms of a discrete sum of Sierpiński spaces

The projection of a compact subset to the discrete index space is finite. A homeomorphism
preserves the Sierpiński coordinate because the true point of each summand is isolated and
the false point is not. The index coordinate is locally constant under evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5589

section
variable {I : Type} [TopologicalSpace I] [DiscreteTopology I]
private theorem finite_compact {K : Set (I × Prop)} (hK : IsCompact K) : K.Finite := by
  have hfin := (hK.image continuous_fst).finite_of_discrete
  exact (hfin.prod (finite_univ (α := Prop))).subset fun z hz ↦ ⟨mem_image_of_mem _ hz, trivial⟩

/-- The compact-open homeomorphism group of a discrete sum of copies of Sierpiński space is
 a topological group. -/
theorem compact_open (I : Type) [TopologicalSpace I] [DiscreteTopology I] :
    CompactOpenHomeoGroup (I × Prop) :=
  CompactOpenPermutations.of_scattered (fun hK _ _ ↦ Or.inl (finite_compact hK))

end

/-- The Hjalmar Ekdal space has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchCountableSumSierpinskiHasCompactOpenHomeoGroup :=
  compact_open ℕ

end TopologyByExample.OpenProblems.Solutions.TbeOp5589

end
end _Consolidated_022

-- Source: TbeOp5590.lean
section _Consolidated_023

/-!
# TBE-OP-5590: the orbits of `ℕ × Prop` under its homeomorphisms are not all open

We prove that `ℕ × Prop` (countably many disjoint copies of the Sierpiński space) does not have
open homeomorphism orbits. Every open set containing `(0, False)` contains `(0, True)`, so if
the orbit of `(0, False)` were open some homeomorphism `g` would send `(0, False)` to
`(0, True)`. The singleton of `(0, True)` is open, so its preimage under `g` is an open set
containing `(0, False)`, hence also `(0, True)`; then `g` takes the same value at these two
distinct points, which is impossible. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5590

open TopologyByExample TopologyByExample.OpenProblems
open Set


/-- TBE-OP-5590 fails: the homeomorphism orbit of `(0, False)` in `ℕ × Prop` is not open. -/
theorem disproved : ¬ FrontierMined.PartialMatchCountableSumSierpinskiHasOpenOrbits := by
  intro h
  have hspec : ((0 : ℕ), True) ⤳ ((0 : ℕ), False) :=
    Specializes.prod specializes_rfl (by rw [specializes_iff_nhds, nhds_false]; exact le_top)
  obtain ⟨g, hg⟩ := hspec.mem_open (h.out (0, False)) ⟨Homeomorph.refl _, rfl⟩
  have hU : IsOpen (g ⁻¹' {((0 : ℕ), True)}) := by
    have : IsOpen (({0} : Set ℕ) ×ˢ ({True} : Set Prop)) :=
      (isOpen_discrete _).prod isOpen_singleton_true
    rw [singleton_prod_singleton] at this
    exact this.preimage g.continuous
  have hmem : g ((0 : ℕ), True) = ((0 : ℕ), True) := hspec.mem_open hU hg
  have := g.injective (hmem.trans hg.symm)
  simp only [Prod.mk.injEq, eq_iff_iff, iff_false, not_true_eq_false, and_false] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5590

end
end _Consolidated_023

-- Source: TbeOp5557.lean
section _Consolidated_024

/-!
# TBE-OP-5557: the closed long ray is not bihomogeneous

We prove `¬ FrontierMined.PartialMatchClosedLongRayHasBihomogeneous`. The closed long ray (the
one-point compactification of the long ray) is homeomorphic to the long ray with a greatest point
added, with its order topology, a densely ordered complete linear order. Removing the least point
`0` leaves a connected space, while removing a point `p` strictly between the least and greatest
points disconnects it. So no autohomeomorphism sends `0` to `p`, and in particular no
autohomeomorphism interchanges `0` and `p`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5557

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- TBE-OP-5557 fails: the closed long ray is not bihomogeneous, since no autohomeomorphism sends
its least point to a point of the long ray other than `0`. -/
theorem disproved : ¬FrontierMined.PartialMatchClosedLongRayHasBihomogeneous := by
  obtain ⟨e, he, -⟩ := ClosedLongRay.exists_homeomorph_withTop
  obtain ⟨p, hp⟩ := exists_gt (⊥ : LongRay)
  refine not_bihomogeneousSpace_of_forall_ne (x := ((⊥ : LongRay) : OnePoint LongRay))
    (y := (p : OnePoint LongRay)) fun h hh ↦ ?_
  have hbot : e.symm ⊥ = ((⊥ : LongRay) : OnePoint LongRay) := by
    rw [Homeomorph.symm_apply_eq, he, WithTop.coe_bot]
  refine forall_ne_of_isBot (a := (⊥ : WithTop LongRay)) (b := (p : WithTop LongRay))
    (c := ⊥) (d := ⊤) isBot_bot (WithTop.coe_lt_coe.2 hp) (WithTop.coe_lt_top p)
    (e.symm.trans (h.trans e)) ?_
  simp only [Homeomorph.trans_apply, hbot, hh, he]

end TopologyByExample.OpenProblems.Solutions.TbeOp5557

end
end _Consolidated_024

-- Source: TbeOp5518.lean
section _Consolidated_025

/-!
# TBE-OP-5518: Appert space has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasAbelianHomeomorphismGroup`. The transpositions
of `1` and `2` and of `2` and `3` fix `0` and move every number by at most one, so they map sets of
density zero to sets of density zero and are homeomorphisms of Appert space. They do not commute.
A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5518

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms.Appert
open TopologyByExample.Appert

private theorem le_swap_succ (a : ℕ) (k : ℕ) : k ≤ Equiv.swap a (a + 1) k + 1 := by
  rw [Equiv.swap_apply_def]
  split_ifs <;> omega

private theorem swap_zero (a : ℕ) (ha : a ≠ 0) : Equiv.swap a (a + 1) 0 = 0 :=
  Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (by omega)

/-- The homeomorphism of Appert space exchanging `a` and `a + 1`, for `a ≠ 0`. -/
private def swapHomeo (a : ℕ) (ha : a ≠ 0) :
    TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  permHomeomorph (Equiv.swap a (a + 1)) 1 (swap_zero a ha) (le_swap_succ a)
    (by simpa only [Equiv.symm_swap] using le_swap_succ a)

/-- TBE-OP-5518 fails: Appert space does not have an abelian homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasAbelianHomeomorphismGroup := by
  rintro ⟨h⟩
  have h1 := DFunLike.congr_fun (h (swapHomeo 1 one_ne_zero) (swapHomeo 2 two_ne_zero)) (ofNat 1)
  simp only [Homeomorph.trans_apply, swapHomeo, permHomeomorph_ofNat] at h1
  have h2 := ofNat_injective h1
  rw [Equiv.swap_apply_def, Equiv.swap_apply_def, Equiv.swap_apply_def,
    Equiv.swap_apply_def] at h2
  simp only [↓reduceIte, Nat.reduceAdd, OfNat.one_ne_ofNat, Nat.succ_ne_self] at h2

end TopologyByExample.OpenProblems.Solutions.TbeOp5518

end
end _Consolidated_025

-- Source: TbeOp5520.lean
section _Consolidated_026

/-!
# TBE-OP-5520: Appert space has uncountably many autohomeomorphisms

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasCountableHomeomorphismGroup`. For a set
`S ⊆ ℕ`, exchange `2k + 1` and `2k + 2` for every `k ∈ S`, fixing all other numbers. This
permutation fixes `0` and moves every number by at most one, so it maps sets of density zero to
sets of density zero and is a homeomorphism of Appert space. Distinct sets `S` give distinct
homeomorphisms, and there are uncountably many sets `S`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5520

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms.Appert
open TopologyByExample.Appert

/-- Exchange `2k + 1` and `2k + 2` for every `k ∈ S`. -/
noncomputable def pairSwap (S : Set ℕ) (n : ℕ) : ℕ :=
  open Classical in
  if n = 0 then 0 else if (n - 1) / 2 ∈ S then (if n % 2 = 1 then n + 1 else n - 1) else n

/-- `pairSwap S` fixes `0`. -/
theorem pairSwap_zero (S : Set ℕ) : pairSwap S 0 = 0 := by
  unfold pairSwap
  simp only [↓reduceIte]

/-- On a pair whose index lies in `S`, `pairSwap S` exchanges the two elements. -/
theorem pairSwap_of_mem (S : Set ℕ) {n : ℕ} (hn : n ≠ 0) (h : (n - 1) / 2 ∈ S) :
    pairSwap S n = if n % 2 = 1 then n + 1 else n - 1 := by
  unfold pairSwap
  simp only [hn, ↓reduceIte, h]

/-- On a pair whose index does not lie in `S`, `pairSwap S` is the identity. -/
theorem pairSwap_of_notMem (S : Set ℕ) {n : ℕ} (h : (n - 1) / 2 ∉ S) : pairSwap S n = n := by
  unfold pairSwap
  split_ifs <;> simp_all

/-- `pairSwap S` preserves the index of the pair of every positive number. -/
theorem pairSwap_idx (S : Set ℕ) (n : ℕ) : (pairSwap S n - 1) / 2 = (n - 1) / 2 := by
  unfold pairSwap
  split_ifs <;> omega

/-- `pairSwap S` sends positive numbers to positive numbers. -/
theorem pairSwap_ne_zero (S : Set ℕ) {n : ℕ} (hn : n ≠ 0) : pairSwap S n ≠ 0 := by
  unfold pairSwap
  split_ifs <;> omega

/-- `pairSwap S` moves no number down by more than one. -/
theorem le_pairSwap (S : Set ℕ) (k : ℕ) : k ≤ pairSwap S k + 1 := by
  unfold pairSwap
  split_ifs <;> omega

/-- The exchange of the pairs `2k + 1`, `2k + 2` for `k ∈ S` is an involution. -/
theorem pairSwap_involutive (S : Set ℕ) : Function.Involutive (pairSwap S) := by
  intro n
  by_cases hn : n = 0
  · rw [hn, pairSwap_zero, pairSwap_zero]
  by_cases hk : (n - 1) / 2 ∈ S
  · have hm := pairSwap_ne_zero S hn
    have hk' : (pairSwap S n - 1) / 2 ∈ S := by rwa [pairSwap_idx]
    rw [pairSwap_of_mem S hm hk', pairSwap_of_mem S hn hk]
    split_ifs <;> omega
  · rw [pairSwap_of_notMem S hk, pairSwap_of_notMem S hk]

/-- The permutation of `ℕ` exchanging `2k + 1` and `2k + 2` for every `k ∈ S`. -/
noncomputable def pairPerm (S : Set ℕ) : Equiv.Perm ℕ := (pairSwap_involutive S).toPerm _

/-- The homeomorphism of Appert space exchanging `2k + 1` and `2k + 2` for every `k ∈ S`. -/
noncomputable def pairHomeo (S : Set ℕ) : TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  permHomeomorph (pairPerm S) 1 (pairSwap_zero S) (le_pairSwap S)
    (by rw [pairPerm, Function.Involutive.toPerm_symm]; exact le_pairSwap S)

/-- Distinct sets give distinct homeomorphisms. -/
theorem pairHomeo_injective : Function.Injective pairHomeo := by
  intro S T hST
  ext k
  have h : pairSwap S (2 * k + 1) = pairSwap T (2 * k + 1) :=
    ofNat_injective (DFunLike.congr_fun hST (ofNat (2 * k + 1)))
  have hk : (2 * k + 1 - 1) / 2 = k := by omega
  have hne : 2 * k + 1 ≠ 0 := by omega
  by_cases hS : k ∈ S <;> by_cases hT : k ∈ T
  · exact iff_of_true hS hT
  · rw [pairSwap_of_mem S hne (by rwa [hk]), pairSwap_of_notMem T (by rwa [hk])] at h
    simp only [Nat.mul_add_mod_self_left, Nat.mod_succ, ↓reduceIte, Nat.add_eq_left,
        one_ne_zero] at h
  · rw [pairSwap_of_notMem S (by rwa [hk]), pairSwap_of_mem T hne (by rwa [hk])] at h
    simp only [Nat.mul_add_mod_self_left, Nat.mod_succ, ↓reduceIte, Nat.left_eq_add,
        one_ne_zero] at h
  · exact iff_of_false hS hT

/-- TBE-OP-5520 fails: Appert space does not have a countable homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasCountableHomeomorphismGroup := by
  rintro ⟨h⟩
  have : Countable (Set ℕ) := pairHomeo_injective.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (Set ℕ)
  exact Function.cantor_surjective f hf

end TopologyByExample.OpenProblems.Solutions.TbeOp5520

end
end _Consolidated_026

-- Source: TbeOp5522.lean
section _Consolidated_027

/-!
# TBE-OP-5522: Appert space has a homeomorphism of infinite order

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasTorsionHomeomorphismGroup`. Consider the
permutation of `ℕ` that fixes `0`, sends each odd number `n` to `n + 2`, sends `2` to `1`, and
sends each even number `n ≥ 4` to `n - 2`: the positive numbers form the single orbit
`… → 6 → 4 → 2 → 1 → 3 → 5 → …`. It and its inverse move every number by at most two, so they map
sets of density zero to sets of density zero, and the permutation is a homeomorphism of Appert
space. Its `m`-th iterate sends `1` to `2m + 1`, so no positive iterate is the identity. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5522

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms.Appert
open TopologyByExample.Appert

/-- Fix `0`, send odd `n` to `n + 2`, `2` to `1`, and even `n ≥ 4` to `n - 2`. -/
def zigzag (n : ℕ) : ℕ :=
  if n = 0 then 0 else if n % 2 = 1 then n + 2 else if n = 2 then 1 else n - 2

/-- The inverse of `zigzag`. -/
def zigzagInv (n : ℕ) : ℕ :=
  if n = 0 then 0 else if n = 1 then 2 else if n % 2 = 1 then n - 2 else n + 2

/-- The permutation `zigzag` of `ℕ`, whose positive numbers form one infinite orbit. -/
def zigzagPerm : Equiv.Perm ℕ where
  toFun := zigzag
  invFun := zigzagInv
  left_inv n := by
    unfold zigzag zigzagInv
    split_ifs <;> first | omega | simp_all
  right_inv n := by
    unfold zigzag zigzagInv
    split_ifs <;> first | omega | simp_all

/-- The permutation `zigzag` fixes `0`. -/
theorem zigzagPerm_zero : zigzagPerm 0 = 0 := by
  change zigzag 0 = 0
  unfold zigzag
  simp only [↓reduceIte]

/-- The homeomorphism of Appert space given by `zigzag`. -/
def zigzagHomeo : TopologyByExample.Appert ≃ₜ TopologyByExample.Appert :=
  permHomeomorph zigzagPerm 2 zigzagPerm_zero (fun k ↦ by
      change k ≤ zigzag k + 2
      unfold zigzag
      split_ifs <;> omega)
    (fun k ↦ by
      change k ≤ zigzagInv k + 2
      unfold zigzagInv
      split_ifs <;> omega)

/-- The `m`-th iterate of `zigzag` sends `1` to `2m + 1`. -/
theorem zigzagHomeo_iterate (m : ℕ) :
    (zigzagHomeo : TopologyByExample.Appert → TopologyByExample.Appert)^[m] (ofNat 1) =
      ofNat (2 * m + 1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih]
    change ofNat (zigzag (2 * m + 1)) = ofNat (2 * (m + 1) + 1)
    congr 1
    unfold zigzag
    split_ifs <;> omega

/-- TBE-OP-5522 fails: Appert space does not have a torsion homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasTorsionHomeomorphismGroup := by
  rintro ⟨h⟩
  obtain ⟨n, hn, hid⟩ := h zigzagHomeo
  have h1 := congrFun hid (ofNat 1)
  rw [zigzagHomeo_iterate, id] at h1
  have := ofNat_injective h1
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5522

end
end _Consolidated_027

-- Source: PseudoArcExtension/Power.lean
section _Consolidated_028

/-!
# Fixed points in countable powers of arc-like continua

Embed the continuum in the Hilbert cube and extend the maps by Tietze. Although there
need be no paths between distinct points in the continuum, every open neighbourhood
of the embedded continuum contains paths joining them. Applying the coincidence
theorem on the cube along these paths gives a coincidence in all coordinates at once.
Compactness brings the coincidence back to the countable power of the continuum.
Interval maps with small fibers then give approximate fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set Topology TopologicalSpace

noncomputable section

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]

private theorem locallyPathConnected_cube : LocallyPathConnectedSpace (ℕ → unitInterval) := by
  have hp : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  exact Pi.locallyPathConnectedSpace_iff.mpr (.inr
    ⟨fun _ ↦ (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace,
      finite_empty.subset fun _ h ↦ h hp⟩)

/-- The countable power of an interval surjection on a metric continuum has a coincidence
point with every continuous map from the same product to the Hilbert cube. -/
theorem power_coincidence (φ : C(X, unitInterval)) (hφ : Function.Surjective φ)
    (v : C(ℕ → X, ℕ → unitInterval)) : ∃ x, (fun i ↦ φ (x i)) = v x := by
  let := locallyPathConnected_cube
  obtain ⟨e, he⟩ := HilbertCube.exists_isEmbedding X
  have hclosed := he.continuous.isClosedEmbedding he.injective
  let E (x : ℕ → X) (i : ℕ) := e (x i)
  have hE : IsClosedEmbedding E :=
    (continuous_pi fun i ↦ he.continuous.comp (continuous_apply i)).isClosedEmbedding
      fun _ _ h ↦ funext fun i ↦ he.injective (congrFun h i)
  obtain ⟨G, hG⟩ := φ.exists_extension' hclosed
  obtain ⟨H, hH⟩ := v.exists_extension' hE
  let U (y : ℕ → ℕ → unitInterval) (i : ℕ) := G (y i)
  have hU : Continuous U := continuous_pi fun i ↦ G.continuous.comp (continuous_apply i)
  suffices ∃ y, U y = H y ∧ ∀ i, y i ∈ range e by
    obtain ⟨y, hy, hyr⟩ := this
    choose x hx using hyr
    have heq : E x = y := funext hx
    subst y
    refine ⟨x, ?_⟩
    rw [← show H (E x) = v x from congrFun hH x, ← hy]
    exact funext fun i ↦ (congrFun hG (x i)).symm
  refine product_adherence hclosed.isClosed_range (isClosed_eq hU H.continuous) ?_
  intro V hV heV
  obtain ⟨a, ha⟩ := hφ 0
  obtain ⟨b, hb⟩ := hφ 1
  obtain ⟨γ, hγa, hγb, hγV⟩ := nearby_path (isPreconnected_range he.continuous)
    hV heV (mem_range_self a) (mem_range_self b)
  let Γ (t : ℕ → unitInterval) (i : ℕ) := γ (t i)
  have hΓ : Continuous Γ := continuous_pi fun i ↦ γ.continuous.comp (continuous_apply i)
  obtain ⟨t, ht⟩ := cube_coincidence (U ∘ Γ) (H ∘ Γ) (hU.comp hΓ) (H.continuous.comp hΓ)
    (fun x i hi ↦ by
      change G (γ (x i)) = 0
      rw [hi, hγa]
      exact (congrFun hG a).trans ha)
    (fun x i hi ↦ by
      change G (γ (x i)) = 1
      rw [hi, hγb]
      exact (congrFun hG b).trans hb)
  exact ⟨Γ t, ht, fun i ↦ hγV (t i)⟩

/-- The countable power of an arc-like metric continuum has the fixed-point property. -/
theorem fixedPointProperty_power
    (harc : ∀ ε : ℝ, 0 < ε → ∃ φ : C(X, unitInterval), Function.Surjective φ ∧
      ∀ x y, φ x = φ y → dist x y < ε) : FixedPointProperty (ℕ → X) := by
  constructor
  intro f hf
  apply fixed_of_approx hf
  intro ε hε
  obtain ⟨φ, hφ, hsmall⟩ := harc ε hε
  let v : C(ℕ → X, ℕ → unitInterval) :=
    ⟨fun x i ↦ φ (f x i), continuous_pi fun i ↦
      φ.continuous.comp ((continuous_apply i).comp hf)⟩
  obtain ⟨x, hx⟩ := power_coincidence φ hφ v
  exact ⟨x, fun i ↦ hsmall _ _ (congrFun hx i)⟩

/-- TBE-OP-5587. Every continuous self-map of the countable power of the pseudo-arc has a
fixed point. -/
theorem countablePower_fixedPointProperty :
    FrontierMined.PartialMatchCountablePowerPseudoArcHasFixedPointProperty :=
  fixedPointProperty_power PseudoArcConstruction.arc_like

end

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

end
end _Consolidated_028

-- Source: TbeOp5567.lean
section _Consolidated_029

/-!
# TBE-OP-5567: the compact T₁ grid space has finitely many homeomorphism orbits

We prove `FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasFinitelyManyOrbits`:
there are exactly the orbits `{apex}`, `{infinity}` and the grid. Exchanging two grid points moves
only finitely many points of the half grid out of it, so it is a homeomorphism, and every grid point
lies in the orbit of `cell 0 0`. Hence every point lies in the orbit of one of the three points
`apex`, `infinity`, `cell 0 0`.

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5567

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5567 holds: every point lies in the homeomorphism orbit of `apex`, `infinity` or
`cell 0 0`. -/
theorem proved :
    FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasFinitelyManyOrbits := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.2
    ⟨{apex, infinity, cell 0 0}, by simp only [finite_insert, finite_singleton], fun y ↦ ?_⟩
  cases y with
  | apex => exact ⟨apex, by simp, Homeomorph.refl _, rfl⟩
  | infinity => exact ⟨infinity, by simp, Homeomorph.refl _, rfl⟩
  | cell i j =>
    exact ⟨cell 0 0, by simp, swapHomeo (cell 0 0) (cell i j) ⟨0, 0, rfl⟩ ⟨i, j, rfl⟩,
      swapHomeo_apply_left _ _ _ _⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5567

end
end _Consolidated_029

-- Source: TbeOp5568.lean
section _Consolidated_030

/-!
# TBE-OP-5568: the compact T₁ grid space has the homeomorphism fixed-point property

We prove
`FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasHomeomorphismFixedPointProperty`:
every homeomorphism fixes `infinity`, the only point all of whose neighbourhoods are cofinite
(`apex` has the open neighbourhood `{apex} ∪ ℕ × ℕ` with infinite complement, and grid points are
isolated).

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5568

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5568 holds: every homeomorphism fixes `infinity`. -/
theorem proved :
    FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasHomeomorphismFixedPointProperty :=
  ⟨fun h ↦ ⟨infinity, homeomorph_infinity h⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5568

end
end _Consolidated_030

-- Source: TbeOp5570.lean
section _Consolidated_031

/-!
# TBE-OP-5570: the compact T₁ grid space has a homeomorphism of infinite order

We disprove
`FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasTorsionHomeomorphismGroup`.
Translating row `0` of the grid by one step changes the half grid by a single point, so it
is a homeomorphism; its `k`-th iterate sends `cell 0 0` to `cell 0 k`, so it has infinite order.

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5570

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5570 fails: translating row `0` by one step is a homeomorphism of infinite order. -/
theorem disproved :
    ¬FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasTorsionHomeomorphismGroup := by
  intro h
  obtain ⟨k, hk, hid⟩ := h.out motion
  have := congrFun hid (cell 0 0)
  rw [iterate_motion] at this
  simp only [id_eq, cell.injEq, Int.natCast_eq_zero, true_and] at this
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp5570

end
end _Consolidated_031

-- Source: TbeOp5527.lean
section _Consolidated_032

/-!
# TBE-OP-5527: Arens space does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchArensSpaceHasOpenOrbits`. In Arens space the point
`lim 0` is not isolated, but each of its neighbourhoods contains isolated points `pt 0 n`. A
homeomorphism maps isolated points to isolated points, so the orbit of `lim 0` contains no isolated
point and therefore is not open. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5527

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5527 fails: Arens space does not have open homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchArensSpaceHasOpenOrbits :=
  Sweep29AOrbits.arensSpace_not_openOrbitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5527

end
end _Consolidated_032

-- Source: TbeOp5528.lean
section _Consolidated_033

/-!
# TBE-OP-5528: Arens space is not strongly locally homogeneous

We disprove `FrontierMined.PartialMatchArensSpaceHasStronglyLocallyHomogeneous`. A strongly
locally homogeneous space has open homeomorphism orbits, and Arens space does not: the point
`lim 0` is not isolated, each of its neighbourhoods contains isolated points, and homeomorphisms
preserve isolated points. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5528

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5528 fails: Arens space is not strongly locally homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchArensSpaceHasStronglyLocallyHomogeneous :=
  fun h ↦ Sweep29AOrbits.arensSpace_not_openOrbitsSpace (@HomeoGroups.slh_openOrbits _ _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5528

end
end _Consolidated_033

-- Source: TbeOp5569.lean
section _Consolidated_034

/-!
# TBE-OP-5569: the compact T₁ grid space does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasOpenOrbits`. The point
`apex` is not isolated, while each of its neighbourhoods contains grid points, which are isolated.
Homeomorphisms preserve isolated points, so the orbit of `apex` is not open.

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5569

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5569 fails: the homeomorphism orbit of `apex` is not open. -/
theorem disproved : ¬FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasOpenOrbits := 
  Sweep29AOrbits.not_openOrbitsSpace_of_isolated_near apex not_isOpen_singleton_apex
    fun _ hU ha ↦ (exists_cell_mem hU ha).elim fun i ⟨j, hj⟩ ↦ ⟨_, hj, isOpen_singleton_cell i j⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5569

end
end _Consolidated_034

-- Source: TbeOp5588.lean
section _Consolidated_035

/-!
# TBE-OP-5588: the countable star is not countably compact

We prove `¬ FrontierMined.PartialMatchCountableStarHasCountablyCompact`. The countable star is the
wedge of countably many unit intervals at `0` with the weak topology, in which a set is closed when
its trace on every spoke is closed. Every set of tips of spokes meets each spoke in at most one
point, so it is closed. The tips thus form an infinite set all of whose subsets are closed, which
cannot exist in a countably compact space: an accumulation point `a` of it would be avoided by the
closed set of the other tips. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5588

open Set Filter Topology
open scoped unitInterval
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions
  CWStar

/-- Every set of tips of the spokes of a CW-star is closed. -/
theorem isClosed_of_subset_range_tip {ι : Type*} {t : Set (CWStar ι)}
    (ht : t ⊆ range tip) : IsClosed t := by
  refine (isClosed_iff t).2 fun i ↦ Set.Subsingleton.isClosed ?_
  have key : ∀ u : I, spoke i u ∈ t → u = 1 := by
    intro u hu
    obtain ⟨j, hj⟩ := ht hu
    by_cases hu0 : u.val = 0
    · rw [show u = 0 from Subtype.ext hu0, spoke_zero, tip_eq] at hj
      exact absurd hj (by simp only [Ioc.mk_one, reduceCtorEq, not_false_eq_true])
    · rw [spoke_of_pos i (lt_of_le_of_ne u.property.1 (Ne.symm hu0)), tip_eq] at hj
      simp only [pt.injEq, Subtype.mk.injEq] at hj
      exact Subtype.ext hj.2.symm
  intro a ha b hb
  rw [key a ha, key b hb]

/-- Distinct spokes have distinct tips. -/
theorem tip_injective {ι : Type*} : Function.Injective (tip : ι → CWStar ι) := by
  intro a b h
  simp only [tip_eq, pt.injEq] at h
  exact h.1

/-- TBE-OP-5588: the countable star is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchCountableStarHasCountablyCompact :=
  fun h ↦ Set.infinite_range_of_injective (tip_injective (ι := ℕ))
    (@Sweep29BDiscrete.finite_of_forall_isClosed _ _ h _ fun _ ht ↦
      isClosed_of_subset_range_tip ht)

end TopologyByExample.OpenProblems.Solutions.TbeOp5588

end
end _Consolidated_035

-- Source: TbeOp5581.lean
section _Consolidated_036

/-!
# TBE-OP-5581: the countable metric hedgehog has a countable dispersion set

We prove `FrontierMined.PartialMatchCountableMetricHedgehogHasHasCountableDispersionSet`.
The norm of `ℓ¹` restricted to the hedgehog is continuous and takes each value at most once on
each of the countably many spines.
A continuous real function with countable fibres on a completely regular Hausdorff space makes
the preimage of the rationals a countable dispersion set: a connected set avoiding it is mapped
onto a connected set of irrationals, a single point, so it lies in one countable fibre and is a
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5581

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5581 holds: the countable metric hedgehog has a countable dispersion set. -/
theorem proved : FrontierMined.PartialMatchCountableMetricHedgehogHasHasCountableDispersionSet :=
  Sweep29CDispersion.hasCountableDispersionSet_of_countable_fibers (by fun_prop)
    Sweep29CDispersion.hedgehog_fiber

end TopologyByExample.OpenProblems.Solutions.TbeOp5581

end
end _Consolidated_036

-- Source: TbeOp5580.lean
section _Consolidated_037

/-!
# TBE-OP-5580: the countable metric hedgehog has covering dimension at most one

We prove `FrontierMined.PartialMatchCountableMetricHedgehogHasDimAtMostOne`.
The hedgehog is the union of two zero-dimensional subspaces: the countable set of points all of
whose coordinates are rational, and the set of points with an irrational (necessarily the unique
nonzero) coordinate. In the second set, a slab where that coordinate lies between two nearby
positive rationals is a small clopen neighbourhood. A separable metric space that is the union of
two zero-dimensional subspaces has covering dimension at most `1`. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5580

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5580 holds: the countable metric hedgehog has covering dimension at most `1`. -/
theorem proved : FrontierMined.PartialMatchCountableMetricHedgehogHasDimAtMostOne :=
  Sweep29CZeroDim.hedgehog_dimAtMostOne

end TopologyByExample.OpenProblems.Solutions.TbeOp5580

end
end _Consolidated_037

-- Source: TbeOp5519.lean
section _Consolidated_038

/-!
# TBE-OP-5519: Appert space has a compact-open topological homeomorphism group

Every compact subset of Appert space is finite (`Appert.anticompactSpace`). Its special point `0`
is the unique non-isolated point, so every autohomeomorphism fixes `0`, while every other point is
isolated. Hence every point-evaluation fibre `{h | h x = h₀ x}` is open in the compact-open
topology (being `univ` for `x = 0` and `[{x}, {h₀ x}]` otherwise), so the pointwise criterion
applies. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5519

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.OpenProblems.Solutions.Sweep30APointwise

private theorem fixes_point (h : Appert ≃ₜ Appert) : h Appert.point = Appert.point := by
  by_contra hne
  apply Appert.not_isOpen_singleton_point
  have heq : ({Appert.point} : Set Appert) = h ⁻¹' {h Appert.point} := by
    ext z
    simp only [mem_singleton_iff, mem_preimage, h.injective.eq_iff]
  rw [heq]
  exact (Appert.isOpen_singleton_of_ne hne).preimage h.continuous

/-- TBE-OP-5519: Appert space has a compact-open topological homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchAppertSpaceHasCompactOpenHomeoGroup := by
  refine compactOpenHomeoGroup_of_anticompact_pointwise
    (fun K hK ↦ Appert.anticompactSpace.finite_of_isCompact K hK) fun h₀ x ↦ ?_
  let _ : TopologicalSpace (Appert ≃ₜ Appert) := compactOpenHomeoTopology Appert
  by_cases hx : x = Appert.point
  · subst hx
    have heq : {h : Appert ≃ₜ Appert | h Appert.point = h₀ Appert.point} = univ := by
      ext h
      simp only [fixes_point, ofPred_true, mem_univ]
    rw [heq]
    exact isOpen_univ
  · have hne : h₀ x ≠ Appert.point := fun h ↦ hx (h₀.injective (h.trans (fixes_point h₀).symm))
    have heq : {h : Appert ≃ₜ Appert | h x = h₀ x} =
        Homeomorph.toContinuousMap ⁻¹'
          {f : C(Appert, Appert) | MapsTo f {x} {h₀ x}} := by
      ext h
      simp only [mem_ofPred_eq, MapsTo, mem_singleton_iff, forall_eq, preimage_ofPred_eq,
          Homeomorph.coe_toContinuousMap]
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      (Appert.isOpen_singleton_of_ne hne)).preimage continuous_induced_dom

end TopologyByExample.OpenProblems.Solutions.TbeOp5519

end
end _Consolidated_038

-- Source: TbeOp5531.lean
section _Consolidated_039

/-!
# TBE-OP-5531: Attached Knaster–Kuratowski bouquet over `ω₁` is not countably compact

`AttachedKnasterOmegaOneBouquet` contains `KnasterOmegaOneBouquet` as a closed subspace via
`PointAttachment.isClosedEmbedding_base`, which in turn is not countably compact because it
contains a closed copy of `KnasterKuratowskiFan`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5531

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5531: `AttachedKnasterOmegaOneBouquet` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchAttachedKnasterOmegaOneBouquetHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace AttachedKnasterOmegaOneBouquet := h
  have : CountablyCompactSpace KnasterOmegaOneBouquet :=
    countablyCompactSpace_of_isClosedEmbedding
      (PointAttachment.isClosedEmbedding_base (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet))
  exact knasterDowkerBouquet_not_countablyCompactSpace this

end TopologyByExample.OpenProblems.Solutions.TbeOp5531

end
end _Consolidated_039

-- Source: TbeOp5532.lean
section _Consolidated_040

/-!
# TBE-OP-5532: Attached Knaster–Kuratowski bouquet over `ω₁` is not weakly locally compact

`AttachedKnasterOmegaOneBouquet` contains `KnasterOmegaOneBouquet` as a closed subspace via
`PointAttachment.isClosedEmbedding_base`, which in turn is not weakly locally compact because it
contains a closed copy of `KnasterKuratowskiFan`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5532

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5532: `AttachedKnasterOmegaOneBouquet` is not weakly locally compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchAttachedKnasterOmegaOneBouquetHasWeaklyLocallyCompact := by
  intro h
  have : WeaklyLocallyCompactSpace AttachedKnasterOmegaOneBouquet := h
  have : WeaklyLocallyCompactSpace KnasterOmegaOneBouquet :=
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).weaklyLocallyCompactSpace
  exact knasterDowkerBouquet_not_weaklyLocallyCompactSpace this

end TopologyByExample.OpenProblems.Solutions.TbeOp5532

end
end _Consolidated_040

-- Source: TbeOp5535.lean
section _Consolidated_041

/-!
# TBE-OP-5535: Complete arc space over Balogh's Dowker space is not separable

`Balogh.Arcs` is `CompleteArcSpace Balogh.Space`. Since `Balogh.Space` is uncountable (embedding
`Balogh.Index = Set ℕ` at height `0`), `Balogh.Arcs` has uncountably many pairwise disjoint open
arcs and is therefore not separable. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5535

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5535: `Balogh.Arcs` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBaloghArcSpaceHasSeparable := by
  have hunc : ¬Countable Balogh.Space := fun _ ↦ by
    have hI : Countable Balogh.Index :=
      Function.Injective.countable (f := fun a : Balogh.Index ↦ (⟨a, 0⟩ : Balogh.Space))
        fun _ _ h ↦ congrArg Balogh.Layers.index h
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (Cardinal.mk_set_nat ▸ Cardinal.mk_le_aleph0 (α := Balogh.Index))
  exact completeArcSpace_not_separableSpace_of_uncountable hunc

end TopologyByExample.OpenProblems.Solutions.TbeOp5535

end
end _Consolidated_041

-- Source: TbeOp5536.lean
section _Consolidated_042

/-!
# TBE-OP-5536: Balogh's Dowker space is not separable

In `Balogh.Space = Balogh.Layers d`, every bottom-layer singleton `{⟨a, 0⟩}` is open because the
openness condition only constrains points of positive height. Since `Balogh.Index = Set ℕ` is
uncountable, these singletons form an uncountable family of pairwise disjoint nonempty open sets,
so `Balogh.Space` is not separable. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5536

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5536: `Balogh.Space` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBaloghDowkerHasSeparable := by
  have hunc : ¬Countable Balogh.Index := fun _ ↦
    (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (Cardinal.mk_set_nat ▸ Cardinal.mk_le_aleph0 (α := Balogh.Index))
  refine not_separableSpace_of_pairwiseDisjoint_open hunc
    (fun a : Balogh.Index ↦ ({⟨a, 0⟩} : Set Balogh.Space))
    (fun a ↦ (Balogh.isOpen_iff _ _).2 fun b n hb ↦ by cases hb)
    (fun a ↦ singleton_nonempty _)
    fun a b hab ↦ disjoint_singleton.2 fun h ↦ hab (congrArg Balogh.Layers.index h)

end TopologyByExample.OpenProblems.Solutions.TbeOp5536

end
end _Consolidated_042

-- Source: TbeOp5537.lean
section _Consolidated_043

/-!
# TBE-OP-5537: Complete arc space over Bing's Example H is not countably compact

`BingHArcSpace` is `CompleteArcSpace BingExampleH.Space`. Because `BingExampleH.Space` is an
infinite Hausdorff space, `CompleteArcSpace BingExampleH.Space` contains an infinite closed
discrete selection of points on edges incident to a vertex outside an infinite closed set, so it
is not countably compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5537

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5537: `BingHArcSpace` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBingHArcSpaceHasCountablyCompact :=
  completeArcSpace_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5537

end
end _Consolidated_043

-- Source: TbeOp5538.lean
section _Consolidated_044

/-!
# TBE-OP-5538: Complete arc space over Bing's Example H is not weakly locally compact

`BingHArcSpace` is `CompleteArcSpace BingExampleH.Space`. Because `BingExampleH.Space` is an
infinite Hausdorff space, any neighbourhood of a vertex outside an infinite closed subset contains
an infinite closed discrete selection of edge points, so it cannot be compact. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5538

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5538: `BingHArcSpace` is not weakly locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBingHArcSpaceHasWeaklyLocallyCompact :=
  completeArcSpace_not_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5538

end
end _Consolidated_044

-- Source: TbeOp5539.lean
section _Consolidated_045

/-!
# TBE-OP-5539: Complete Bernstein space over Bing's Example H is not first countable

`BingHBernsteinSpace` is `CompleteBernsteinSpace BingExampleH.Space`. Because `BingExampleH.Space`
is an infinite Hausdorff space, diagonalizing collar radii across edges from a vertex to an
infinite closed subset shows that vertex has no countable neighbourhood base. This is a short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5539

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5539: `BingHBernsteinSpace` is not first countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBingHBernsteinSpaceHasFirstCountable :=
  completeBernsteinSpace_not_firstCountableTopology

end TopologyByExample.OpenProblems.Solutions.TbeOp5539

end
end _Consolidated_045

-- Source: TbeOp5540.lean
section _Consolidated_046

/-!
# TBE-OP-5540: Complete Bernstein space over Bing's Example H is not weakly locally compact

`BingHBernsteinSpace` is `CompleteBernsteinSpace BingExampleH.Space`. Because `BingExampleH.Space`
is an infinite Hausdorff space, any neighbourhood of a vertex outside an infinite closed subset
contains an infinite closed discrete selection of edge points, so it cannot be compact. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5540

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5540: `BingHBernsteinSpace` is not weakly locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBingHBernsteinSpaceHasWeaklyLocallyCompact :=
  completeBernsteinSpace_not_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5540

end
end _Consolidated_046

-- Source: TbeOp5561.lean
section _Consolidated_047

/-!
# TBE-OP-5561: Collapsed Bernstein set is not weakly locally compact

`CollapsedBernstein.Space` is Lindelöf (`CollapsedBernstein.lindelofSpace`). If it were weakly
locally compact, then it would be σ-compact, contradicting TBE-OP-5560. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5561

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5561: `CollapsedBernstein.Space` is not weakly locally compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchCollapsedBernsteinSetHasWeaklyLocallyCompact := by
  intro h
  have : WeaklyLocallyCompactSpace CollapsedBernstein.Space := h
  have : LindelofSpace CollapsedBernstein.Space := CollapsedBernstein.lindelofSpace
  exact TbeOp5560.disproved sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5561

end
end _Consolidated_047

-- Source: TbeOp5565.lean
section _Consolidated_048

/-!
# TBE-OP-5565: the compact complement topology is core-compact

We prove `FrontierMined.PartialMatchCompactComplementHasCoreCompact`. The compact complement
topology is locally compact (TBE-OP-5566: the complement of a Euclidean open set `O` with compact
closure missing `x` is a compact neighbourhood of `x`), and every locally compact space is
core-compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5565

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5565: the compact complement topology is core-compact. -/
theorem proved : FrontierMined.PartialMatchCompactComplementHasCoreCompact :=
  haveI := TbeOp5566.locallyCompactSpace
  coreCompactSpace_of_locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5565

end
end _Consolidated_048

-- Source: TbeOp5521.lean
section _Consolidated_049

/-!
# TBE-OP-5521: Appert space does not have a finite homeomorphism group

We prove `¬ FrontierMined.PartialMatchAppertSpaceHasFiniteHomeomorphismGroup`. The homeomorphism
group of Appert space is uncountable (TBE-OP-5520): exchanging `2k + 1` and `2k + 2` for all `k` in
a set `S ⊆ ℕ` is a homeomorphism, and distinct sets give distinct homeomorphisms. In particular it
is infinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5521

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

/-- TBE-OP-5521 fails: Appert space does not have a finite homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchAppertSpaceHasFiniteHomeomorphismGroup :=
  not_finite_of_not_countable TbeOp5520.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp5521

end
end _Consolidated_049

-- Source: TbeOp5541.lean
section _Consolidated_050

/-!
# TBE-OP-5541: Ultrafilter bridge tree over Balogh's Dowker space is not separable

`BridgeProfiles.BaloghOnly` is `BiconnectedBridgeTree Balogh.Space`. Since `Balogh.Space` is
uncountable, the strict descendant subtrees of distinct base points form uncountably many
pairwise disjoint nonempty open sets, so `BridgeProfiles.BaloghOnly` is not separable. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5541

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5541: `BridgeProfiles.BaloghOnly` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeBaloghHasSeparable := by
  have hunc : ¬Countable Balogh.Space := fun _ ↦ by
    have hI : Countable Balogh.Index :=
      Function.Injective.countable (f := fun a : Balogh.Index ↦ (⟨a, 0⟩ : Balogh.Space))
        fun _ _ h ↦ congrArg Balogh.Layers.index h
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (Cardinal.mk_set_nat ▸ Cardinal.mk_le_aleph0 (α := Balogh.Index))
  exact biconnectedBridgeTree_not_separableSpace_of_uncountable hunc

end TopologyByExample.OpenProblems.Solutions.TbeOp5541

end
end _Consolidated_050

-- Source: TbeOp5543.lean
section _Consolidated_051

/-!
# TBE-OP-5543: Ultrafilter bridge tree over Bing's Example H is not separable

`BridgeProfiles.BingH` is `BiconnectedBridgeTree BingExampleH.Space`. Since `BingExampleH.point`
injects `ℝ` into `BingExampleH.Space`, the seed is uncountable, so the strict descendant subtrees
of distinct base points form uncountably many pairwise disjoint nonempty open sets. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5543

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5543: `BridgeProfiles.BingH` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeBingHHasSeparable := by
  have hunc : ¬Countable BingExampleH.Space := fun _ ↦ by
    have hR : Countable ℝ := Function.Injective.countable BingExampleH.point_injective
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
      (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0 (α := ℝ))
  exact biconnectedBridgeTree_not_separableSpace_of_uncountable hunc

end TopologyByExample.OpenProblems.Solutions.TbeOp5543

end
end _Consolidated_051

-- Source: TbeOp5544.lean
section _Consolidated_052

/-!
# TBE-OP-5544: Ultrafilter bridge tree over the Tychonoff corkscrew is not countably compact

`BridgeProfiles.Corkscrew` is `BiconnectedBridgeTree TychonoffCorkscrew.Space`. In every
`BiconnectedBridgeTree B`, every subset of the global apexes is closed, so the infinite set of
apexes obstructs countable compactness. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5544

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5544: `BridgeProfiles.Corkscrew` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeCorkscrewHasCountablyCompact :=
  biconnectedBridgeTree_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5544

end
end _Consolidated_052

-- Source: TbeOp5546.lean
section _Consolidated_053

/-!
# TBE-OP-5546: Ultrafilter bridge tree over the countable ordinals is not countably compact

`BridgeProfiles.OrdinalSeed` is `BiconnectedBridgeTree OmegaOne`. Every subset of the infinite
set of global apexes is closed, so the space is not countably compact. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5546

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5546: `BridgeProfiles.OrdinalSeed` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeOrdinalHasCountablyCompact :=
  biconnectedBridgeTree_not_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5546

end
end _Consolidated_053

-- Source: TbeOp5547.lean
section _Consolidated_054

/-!
# TBE-OP-5547: Ultrafilter bridge tree over the countable ordinals is not sequentially compact

`BridgeProfiles.OrdinalSeed` is `BiconnectedBridgeTree OmegaOne`, which is not countably compact
(TBE-OP-5546) and therefore not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5547

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5547: `BridgeProfiles.OrdinalSeed` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchBridgeTreeOrdinalHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace BridgeProfiles.OrdinalSeed := h
  exact biconnectedBridgeTree_not_countablyCompactSpace (B := OmegaOne) inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5547

end
end _Consolidated_054

-- Source: CompleteErdos/Homogeneity.lean
section _Consolidated_055

/-!
# Homogeneity properties of complete Erdős space

The finite-level homeomorphism transports the coordinate flips and the
back-and-forth construction for countable dense sets to the reciprocal-coordinate
model of complete Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity

open FrontierMined

/-- Any two points of complete Erdős space can be interchanged by a homeomorphism. -/
theorem op5571 : PartialMatchCompleteErdosSpaceHasBihomogeneous :=
  (Homeomorph.bihomogeneousSpace_iff ErdosCoding.homeomorph).2 BooleanErdosModel.bihomogeneousSpace

/-- Any two countable dense subsets of complete Erdős space are related by a homeomorphism. -/
theorem op5572 : PartialMatchCompleteErdosSpaceHasCountableDenseHomogeneous :=
  (Homeomorph.countableDenseHomogeneousSpace_iff ErdosCoding.homeomorph).2
    BooleanErdosModel.countableDenseHomogeneousSpace

/-- The homeomorphism group of complete Erdős space acts transitively. -/
theorem op5573 : PartialMatchCompleteErdosSpaceHasHomogeneous := by
  have h : BihomogeneousSpace CompleteErdos := op5571
  exact ⟨fun x y ↦ (h.out x y).imp fun _ he ↦ he.1⟩

end TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity

end
end _Consolidated_055
