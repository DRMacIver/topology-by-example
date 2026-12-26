/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip

/-!
# Endpoint graphs in the Cantor suspension

Lipham removes shifted graphs with dense jumps in the bucket-handle continuum. Here we
work in the suspension of the adding machine. We use the jump functions already available
in this model, with a separate graph inside every rational interval of heights. Only
the two endpoint values of each jump are deleted. No additional axioms are needed.

## References

* D. Lipham, *Widely-connected sets in the bucket-handle continuum*, §6, arXiv:1608.00292.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.PolishBiconnectedVL

namespace TopologyByExample.LiphamSuspension

/-- The indices of jump graphs lying strictly between the two ends of the suspension. -/
abbrev Level := {j : ℕ // ∀ x : Cantor, 0 < jumpL j x ∧ jumpU j x < 1}

theorem level_between {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b) :
    ∃ j : Level, ∀ x, a < jumpL j.val x ∧ jumpU j.val x < b := by
  obtain ⟨p, hp, hp'⟩ := exists_rat_btwn hab
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hp'
  obtain ⟨k, hk⟩ := enumRatIoo_surjective ⟨(p, q), by exact_mod_cast hq⟩
  have h (x : Cantor) : a < jumpL (k + 1) x ∧ jumpU (k + 1) x < b := by
    have hl := (HSet_subset_Ioo k
      (show (x, jumpL (k + 1) x) ∈ HSet (k + 1) from ⟨le_rfl, jumpL_le_jumpU _ _⟩)).2.1
    have hu := (HSet_subset_Ioo k
      (show (x, jumpU (k + 1) x) ∈ HSet (k + 1) from ⟨jumpL_le_jumpU _ _, le_rfl⟩)).2.2
    rw [hk] at hl hu
    exact ⟨hp.trans hl, hu.trans hq'⟩
  exact ⟨⟨k + 1, fun x ↦ ⟨ha.trans_lt (h x).1, (h x).2.trans_le hb⟩⟩, h⟩

/-- The two endpoint graphs of the completed jump strip. -/
def ends (j : ℕ) : Set (Cantor × ℝ) :=
  {p | p.2 = jumpL j p.1 ∨ p.2 = jumpU j p.1}

theorem ends_subset (j : ℕ) : ends j ⊆ HSet j := by
  rintro ⟨x, t⟩ h
  change t = jumpL j x ∨ t = jumpU j x at h
  rcases h with rfl | rfl
  · exact ⟨le_rfl, jumpL_le_jumpU j x⟩
  · exact ⟨jumpL_le_jumpU j x, le_rfl⟩

/-- A height strictly inside a jump has a horizontal neighbourhood missing both
endpoint graphs. -/
theorem isClosed_ends (j : ℕ) : IsClosed (ends j) := by
  rw [← closure_subset_iff_isClosed]
  rintro ⟨x, t⟩ hp
  have hh : jumpL j x ≤ t ∧ t ≤ jumpU j x :=
    closure_minimal (ends_subset j) (isClosed_HSet j) hp
  by_contra hne
  have hl : jumpL j x < t := lt_of_le_of_ne hh.1 fun he ↦ hne (.inl he.symm)
  have hu : t < jumpU j x := lt_of_le_of_ne hh.2 fun he ↦ hne (.inr he)
  have hx : x ∈ BSet j := by
    by_contra hx
    exact (hl.trans hu).ne (jumpL_eq_jumpU_of_not_mem j hx)
  obtain ⟨k, rfl⟩ := hx
  obtain ⟨⟨y, r⟩, ⟨hy, hr⟩, he⟩ := mem_closure_iff.mp hp
    (univ ×ˢ Ioo (jumpL j (bPt j k)) (jumpU j (bPt j k)))
    (isOpen_univ.prod isOpen_Ioo) ⟨mem_univ _, hl, hu⟩
  have heq := fst_eq_of_mem_HSet_Ioo (ends_subset j he) hr.1 hr.2
  subst y
  exact he.elim hr.1.ne' hr.2.ne

/-- The corresponding closed subset of the suspension. -/
def deleted (j : Level) : Set K :=
  (fun p : PreK ↦ mkK p.1 p.2) '' ((fun p : PreK ↦ (p.1, p.2.val)) ⁻¹' ends j.val)

theorem isClosed_deleted (j : Level) : IsClosed (deleted j) :=
  IsCompact.isClosed (IsCompact.image (IsClosed.isCompact
    ((isClosed_ends j.val).preimage
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)))) continuous_mkK)

theorem mkK_mem_deleted (j : Level) (x : Cantor) (t : unitInterval) :
    mkK x t ∈ deleted j ↔ t.val = jumpL j.val x ∨ t.val = jumpU j.val x := by
  refine ⟨?_, fun h ↦ ⟨(x, t), h, rfl⟩⟩
  rintro ⟨⟨y, s⟩, hs, he⟩
  change s.val = jumpL j.val y ∨ s.val = jumpU j.val y at hs
  have hh : 0 < s.val ∧ s.val < 1 := by
    rcases hs with h | h <;> constructor <;>
      linarith [(j.property y).1, (j.property y).2, jumpL_le_jumpU j.val y]
  rcases Quotient.exact he with h | ⟨h, _, _⟩ | ⟨h, _, _⟩
  · cases h
    exact hs
  · exact (hh.2.ne h).elim
  · exact (hh.1.ne' h).elim

/-- The quotient chart with heights outside the unit interval clamped to the seam. -/
def atHeight (x : Cantor) (r : ℝ) : K := mkK x (projIcc 0 1 zero_le_one r)

@[fun_prop] theorem continuous_atHeight : Continuous (fun p : Cantor × ℝ ↦ atHeight p.1 p.2) :=
  continuous_mkK.comp (continuous_fst.prodMk
    ((continuous_projIcc (h := zero_le_one)).comp continuous_snd))

@[fun_prop] theorem continuous_atHeight_right (x : Cantor) : Continuous (atHeight x) :=
  continuous_atHeight.comp (continuous_const.prodMk continuous_id)

@[fun_prop] theorem continuous_atHeight_left (r : ℝ) : Continuous (fun x ↦ atHeight x r) :=
  continuous_atHeight.comp (continuous_id.prodMk continuous_const)

@[simp] theorem atHeight_mkK (x : Cantor) (t : unitInterval) : atHeight x t.val = mkK x t := by
  simp [atHeight]

private theorem clamp_eq {r a : ℝ} (ha : 0 < a) (ha' : a < 1) :
    (projIcc 0 1 zero_le_one r).val = a ↔ r = a := by
  rw [coe_projIcc, max_def, min_def]
  split_ifs <;> constructor <;> intro <;> linarith

theorem atHeight_mem_deleted (j : Level) (x : Cantor) (r : ℝ) :
    atHeight x r ∈ deleted j ↔ r = jumpL j.val x ∨ r = jumpU j.val x := by
  obtain ⟨hl, hu⟩ := j.property x
  have h := jumpL_le_jumpU j.val x
  rw [atHeight, mkK_mem_deleted, clamp_eq hl (h.trans_lt hu), clamp_eq (hl.trans_le h) hu]

/-- The residual set after deleting all endpoint graphs. -/
def carrier : Set K := ⋂ j : Level, (deleted j)ᶜ

theorem isGδ_carrier : IsGδ carrier :=
  IsGδ.iInter_of_isOpen fun j ↦ (isClosed_deleted j).isOpen_compl

/-- Each vertical interval loses at most countably many heights. -/
theorem dense_heights (x : Cantor) : Dense (atHeight x ⁻¹' carrier) := by
  rw [dense_iff_exists_between]
  intro a b hab
  let S := range (fun j : Level ↦ jumpL j.val x) ∪ range (fun j : Level ↦ jumpU j.val x)
  have hs : S.Countable := (countable_range _).union (countable_range _)
  have hnot : ¬ Ioo a b ⊆ S := fun h ↦ not_countable_Ioo hab (hs.mono h)
  obtain ⟨t, ht, ht'⟩ := not_subset.mp hnot
  refine ⟨t, mem_iInter.mpr fun j he ↦ ht' ?_, ht⟩
  rcases (atHeight_mem_deleted j x t).mp he with hl | hu
  · exact .inl ⟨j, hl.symm⟩
  · exact .inr ⟨j, hu.symm⟩

theorem dense_carrier : Dense carrier := by
  intro u
  obtain ⟨x, t, _, rfl⟩ := exists_rep_Ico u
  rw [← atHeight_mkK]
  exact (continuous_atHeight_right x).closure_preimage_subset carrier (dense_heights x t.val)

end TopologyByExample.LiphamSuspension
