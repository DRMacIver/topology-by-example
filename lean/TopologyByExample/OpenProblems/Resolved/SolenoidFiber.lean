/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Tactic.NormNum

/-!
# A kernel in the universal solenoid

Evaluation at one on Hom(ℚ, ℝ/ℤ) has an essential kernel. Indeed the
solenoid is torsion free, and every nontrivial closed subgroup of the
circle has torsion. A one-parameter subgroup returns to this kernel at
a nonzero point.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

/-- The unit circle, written additively. -/
abbrev T := UnitAddCircle

/-- The subgroup of additive maps from the rationals into the circle. -/
def sol : AddSubgroup (ℚ → T) where
  carrier := {a | ∀ q r, a (q + r) = a q + a r}
  zero_mem' _ _ := (zero_add _).symm
  add_mem' {a b} ha hb q r := by
    simp only [Pi.add_apply, ha q r, hb q r, add_add_add_comm (a q) (a r)]
  neg_mem' {a} ha q r := by simp only [Pi.neg_apply, ha q r, neg_add]

/-- The solenoid with its pointwise topology. -/
abbrev A := ↥sol

instance : CompactSpace A := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  change IsClosed {a : ℚ → T | ∀ q r, a (q + r) = a q + a r}
  simp only [ofPred_forall]
  exact isClosed_iInter fun q ↦ isClosed_iInter fun r ↦
    isClosed_eq (continuous_apply _) ((continuous_apply q).add (continuous_apply r))

/-- Each element of the solenoid as an additive character. -/
def charQ (a : A) : ℚ →+ T := AddMonoidHom.mk' a.val a.property

/-- Evaluation of a character. -/
def ev (q : ℚ) : A →+ T := (Pi.evalAddMonoidHom _ q).comp sol.subtype

theorem ev_cont (q : ℚ) : Continuous (ev q) :=
  (continuous_apply q).comp continuous_subtypeVal

theorem ev_den (q : ℚ) (a : A) : q.den • ev q a = q.num • ev 1 a := by
  change q.den • charQ a q = q.num • charQ a 1
  rw [← map_nsmul, ← map_zsmul, nsmul_eq_mul, zsmul_eq_mul, mul_one, mul_comm]
  exact congrArg (charQ a) (Rat.mul_den_eq_num q)

theorem nsmul_ne {n : ℕ} (hn : 0 < n) {a : A} (ha : a ≠ 0) : n • a ≠ 0 := by
  intro he
  apply ha
  apply Subtype.ext
  funext q
  have h : n • (q / (n : ℚ)) = q := by
    have hn' : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
    rw [nsmul_eq_mul, mul_div_cancel₀ _ hn']
  have h' := congrArg (ev (q / n)) he
  rw [map_nsmul, map_zero] at h'
  change n • charQ a (q / n) = 0 at h'
  rw [← map_nsmul, h] at h'
  exact h'

/-- The one-parameter subgroup defined by multiplication in the reals. -/
def path (t : ℝ) : A :=
  ⟨fun q ↦ ((q : ℝ) * t : ℝ), by
    intro q r
    simp only [Rat.cast_add, add_mul, AddCircle.coe_add]⟩

theorem path_cont : Continuous path := by
  apply Continuous.subtype_mk
  exact continuous_pi fun q ↦ (AddCircle.continuous_mk' 1).comp
    (continuous_const.mul continuous_id)

theorem path_zero : path 0 = 0 := by
  apply Subtype.ext
  funext q
  change (↑((q : ℝ) * 0) : T) = 0
  simp

theorem ev_path (t : ℝ) : ev 1 (path t) = (t : T) := by
  change (↑(((1 : ℚ) : ℝ) * t) : T) = _
  simp

theorem ev_surjective : Surjective (ev 1) := by
  intro z
  obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective z
  exact ⟨path t, (ev_path t).trans ht⟩

theorem ev_path_one : ev 1 (path 1) = 0 := by
  rw [ev_path]
  exact (AddCircle.coe_eq_zero_iff _).mpr ⟨1, one_zsmul _⟩

theorem half_ne : (↑((1 : ℝ) / 2) : T) ≠ 0 := by
  rw [Ne, AddCircle.coe_eq_zero_iff_of_mem_Ico (by constructor <;> norm_num)]
  norm_num

theorem path_one_ne : path 1 ≠ 0 := by
  intro h
  have e := congrArg (ev (1 / 2)) h
  rw [map_zero] at e
  change (↑((((1 / 2 : ℚ) : ℝ) * 1) : ℝ) : T) = 0 at e
  exact half_ne (by simpa using e)

/-- Every nontrivial closed subgroup of the solenoid meets the kernel
of evaluation at one nontrivially. -/
theorem kernel_essential (N : AddSubgroup A) (hc : IsClosed (N : Set A)) {a : A}
    (ha : a ∈ N) (hne : a ≠ 0) : ∃ b ∈ N, b ≠ 0 ∧ ev 1 b = 0 := by
  by_cases ht : addOrderOf (ev 1 a) = 0
  · have hd := AddCircle.denseRange_zsmul_iff.mpr ht
    have hs : range (fun i : ℤ ↦ i • ev 1 a) ⊆ ev 1 '' (N : Set A) := by
      rintro _ ⟨i, rfl⟩
      exact ⟨i • a, N.zsmul_mem ha i, map_zsmul ..⟩
    obtain ⟨b, hb, he⟩ :=
      closure_minimal hs (hc.isCompact.image (ev_cont 1)).isClosed
        (hd (↑((1 : ℝ) / 2) : T))
    have hb' : b ≠ 0 := fun h ↦ half_ne (he.symm.trans (by rw [h, map_zero]))
    refine ⟨2 • b, N.nsmul_mem hb _, nsmul_ne (by decide) hb', ?_⟩
    rw [map_nsmul, he, ← AddCircle.coe_nsmul, nsmul_eq_mul]
    norm_num
  · refine ⟨addOrderOf (ev 1 a) • a, N.nsmul_mem ha _,
      nsmul_ne (Nat.pos_of_ne_zero ht) hne, ?_⟩
    rw [map_nsmul, addOrderOf_nsmul_eq_zero]

end TopologyByExample.OpenProblems.Resolved.Solenoid
