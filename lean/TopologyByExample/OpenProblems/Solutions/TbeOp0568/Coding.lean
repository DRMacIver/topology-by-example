/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0568.Finite
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Topology.Instances.ZMod

/-!
# Coding a product of discrete tori by real sequences

Two coordinates per cyclic factor record its position on the unit circle. Binary
translations have summable p-th powers of their errors for p at least three.
Infinitely many half-turns prevent even convergence of the differences to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0568

open Filter Topology Real
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-- Side length at level `i`. -/
def width (i : ℕ) := 2 ^ (i + 1)

instance (i : ℕ) : NeZero (width i) := ⟨by unfold width; positivity⟩

theorem width_even (i : ℕ) : Even (width i) := by
  rw [width, pow_succ, mul_two]
  exact ⟨_, rfl⟩

/-- Product of the discrete tori. -/
abbrev Torus := (i : ℕ) → Block (width i)

/-- Binary translations of all the blocks. -/
abbrev BitSeq := (i : ℕ) → Bits (width i)

/-- Embed binary choices in the product of tori. -/
def steps (b : BitSeq) : Torus := fun i => basic (b i)

private abbrev Index := Σ i : ℕ, Fin (width i ^ 2) × Bool

private def angle {m : ℕ} (x : ZMod m) : ℝ := x.val * (2 * π / m)

private def trig (b : Bool) (t : ℝ) := if b then sin t else cos t

private def code (x : Torus) (i : Index) : ℝ :=
  trig i.2.2 (angle (x i.1 i.2.1))

private theorem cyclic {m k : ℕ} [NeZero m] (x : ZMod m) (b : Bool) (hk : k < m) :
    trig b (angle (x + (k : ZMod m))) = trig b (angle x + k * (2 * π / m)) := by
  have h := x.val_lt
  have hm : (m : ℝ) ≠ 0 := by exact_mod_cast NeZero.ne m
  unfold angle
  rw [ZMod.val_add, ZMod.val_cast_of_lt hk]
  by_cases hlt : x.val + k < m
  · rw [Nat.mod_eq_of_lt hlt, Nat.cast_add, add_mul]
  · rw [Nat.mod_eq_sub_mod (le_of_not_gt hlt), Nat.mod_eq_of_lt (by omega),
      Nat.cast_sub (le_of_not_gt hlt), Nat.cast_add, sub_mul, add_mul]
    rw [show (m : ℝ) * (2 * π / m) = 2 * π by field_simp]
    cases b <;> simp [trig, sin_sub_two_pi, cos_sub_two_pi]

private theorem step_estimate (x : Torus) (b : BitSeq) (i : Index) :
    |code x i - code (x + steps b) i| ≤ 2 * π / width i.1 := by
  let k := (b i.1 i.2.1).val
  have hk : k < 2 := (b i.1 i.2.1).val_lt
  have hwidth : 2 ≤ width i.1 := by unfold width; exact Nat.le_self_pow (by omega) _
  change |trig i.2.2 (angle (x i.1 i.2.1)) -
    trig i.2.2 (angle (x i.1 i.2.1 + (k : ZMod (width i.1))))| ≤ _
  rw [cyclic _ _ (hk.trans_le hwidth)]
  have ht (c : Bool) (s t : ℝ) : |trig c s - trig c t| ≤ |s - t| := by
    cases c
    · exact Real.abs_cos_sub_cos_le _ _
    · exact Real.abs_sin_sub_sin_le _ _
  apply (ht _ _ _).trans
  rw [sub_add_cancel_left, abs_neg, abs_of_nonneg (by positivity)]
  exact mul_le_of_le_one_left (by positivity) (by exact_mod_cast Nat.le_of_lt_succ hk)

private theorem large_half (x z : Torus) (i : ℕ) (j : Fin (width i ^ 2))
    (h : z i = half j) :
    ∃ b, 1 ≤ |code x ⟨i, j, b⟩ - code (x + z) ⟨i, j, b⟩| := by
  have hm := NeZero.pos (width i)
  have he : 2 * (((width i / 2 : ℕ) : ℝ)) = width i := by
    exact_mod_cast Nat.mul_div_cancel' (width_even i).two_dvd
  have hd : ((width i / 2 : ℕ) : ℝ) * (2 * π / width i) = π := by
    rw [← mul_div_assoc, ← mul_assoc, mul_comm _ 2, he]
    field_simp
  have ht (b : Bool) : code (x + z) ⟨i, j, b⟩ = -code x ⟨i, j, b⟩ := by
    change trig b (angle (x i j + z i j)) = -trig b (angle (x i j))
    rw [h, half, Pi.single_eq_same, cyclic _ _ (by omega), hd]
    cases b <;> simp [trig, sin_add_pi, cos_add_pi]
  by_contra! hsmall
  have hs := hsmall true
  have hc := hsmall false
  rw [ht] at hs hc
  simp only [code, trig, ite_true, Bool.false_eq_true, ite_false, abs_lt] at hs hc
  nlinarith [sin_sq_add_cos_sq (angle (x i j)),
    mul_pos (sub_pos.mpr hs.2) (sub_pos.mpr hs.1),
    mul_pos (sub_pos.mpr hc.2) (sub_pos.mpr hc.1)]

private theorem summable_steps (x : Torus) (b : BitSeq) (p : ℕ) (hp : 3 ≤ p) :
    Summable (fun i : Index => |code x i - code (x + steps b) i| ^ p) := by
  apply (summable_sigma_of_nonneg (fun _ => by positivity)).mpr
  refine ⟨fun i => (hasSum_fintype _).summable, ?_⟩
  let M := (2 * π) ^ p
  apply Summable.of_nonneg_of_le (fun i => by positivity) _ (summable_geometric_two' (2 * M))
  intro i
  let m := width i
  have hm : 0 < (m : ℝ) := Nat.cast_pos.mpr (NeZero.pos m)
  have hm' : 1 ≤ (m : ℝ) := by exact_mod_cast NeZero.one_le
  rw [tsum_fintype]
  calc
    _ ≤ ∑ _ : Fin (m ^ 2) × Bool, (2 * π / m) ^ p :=
      Finset.sum_le_sum fun j _ => pow_le_pow_left₀ (abs_nonneg _) (step_estimate x b ⟨i, j⟩) p
    _ = (m : ℝ) ^ 2 * 2 * M / (m : ℝ) ^ p := by
      simp [M, div_pow, ← mul_div_assoc]
    _ ≤ (m : ℝ) ^ 2 * 2 * M / (m : ℝ) ^ 3 :=
      div_le_div_of_nonneg_left (by unfold M; positivity) (by positivity)
        (pow_le_pow_right₀ hm' hp)
    _ = 2 * M / 2 / 2 ^ i := by
      have he : (m : ℝ) = 2 ^ i * 2 := by simp [m, width, pow_succ]
      rw [he]
      field_simp

private theorem rel_of_summable (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) (x y : ℕ → ℝ)
    (h : ∀ p : ℕ, 3 ≤ p → Summable (fun n => |x n - y n| ^ p)) : R x y := by
  rcases hR with rfl | ⟨p, hp, rfl⟩
  · have ht := (h 3 le_rfl).tendsto_atTop_zero
    apply Metric.tendsto_nhds.mpr
    intro δ hδ
    filter_upwards [ht.eventually (gt_mem_nhds (show 0 < δ ^ 3 by positivity))] with n hn
    rw [Real.dist_eq, sub_zero]
    exact lt_of_not_ge fun he => not_lt_of_ge (pow_le_pow_left₀ hδ.le he 3) hn
  · exact ⟨_, fun N => (h p hp).sum_le_tsum _ fun _ _ => by positivity⟩

private theorem small_tail (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) {x y : ℕ → ℝ} (h : R x y) :
    ∀ᶠ n in atTop, |x n - y n| < 1 := by
  rcases hR with rfl | ⟨p, _, rfl⟩
  · simpa only [Real.dist_eq, sub_zero] using Metric.tendsto_nhds.mp h 1 zero_lt_one
  · obtain ⟨M, hm⟩ := h
    have ht := (summable_of_sum_range_le (fun n => by positivity) hm).tendsto_atTop_zero
    filter_upwards [ht.eventually (gt_mem_nhds zero_lt_one)] with n hn
    exact lt_of_not_ge fun h' => not_lt_of_ge (one_le_pow₀ h') hn

private theorem finite_fibers {s : Set ℕ} (hs : s.Finite) :
    {z : Index | z.1 ∈ s}.Finite := by
  apply (hs.biUnion fun i _ =>
    finite_range (fun j : Fin (width i ^ 2) × Bool => (⟨i, j⟩ : Index))).subset
  rintro ⟨i, j⟩ hi
  exact mem_iUnion₂.mpr ⟨i, hi, j, rfl⟩

/-- A single real sequence records the circular coordinates of the block product.
A finite perturbation or simultaneous binary step preserves the source relation,
whereas half-turns on infinitely many blocks violate it. -/
theorem coding (R : (ℕ → ℝ) → (ℕ → ℝ) → Prop)
    (hR : R = EquivC0 ∨ ∃ p : ℕ, 3 ≤ p ∧ R = EquivEllP p) :
    ∃ a : Torus → ℕ → ℝ, Continuous a ∧ (∀ x b, R (a x) (a (x + steps b))) ∧
      (∀ x z : Torus, {i | z i ≠ 0}.Finite → R (a x) (a (x + z))) ∧
      (∀ x z : Torus, {i | ∃ j : Fin (width i ^ 2), z i = half j}.Infinite →
        ¬ R (a x) (a (x + z))) := by
  have hex (i : ℕ) : Nonempty (Fin (width i ^ 2)) :=
    ⟨⟨0, pow_pos (NeZero.pos _) _⟩⟩
  have hi : Infinite Index := Infinite.of_injective (fun i =>
    (⟨i, Classical.choice (hex i), true⟩ : Index)) (fun _ _ h => congrArg Sigma.fst h)
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := Index)
  let a := fun x n => code x (e n)
  refine ⟨a, continuous_pi fun n => ?_, fun x b => ?_, fun x z hz => ?_, fun x z hz h => ?_⟩
  · let i := e n
    have hc : Continuous (fun x : Torus => x i.1 i.2.1) :=
      (continuous_apply i.2.1).comp (continuous_apply i.1)
    exact (continuous_of_discreteTopology (f := fun r : ZMod (width i.1) =>
      trig i.2.2 (angle r))).comp hc
  · exact rel_of_summable R hR _ _ fun p hp =>
      e.summable_iff.mpr (summable_steps x b p hp)
  · apply rel_of_summable R hR
    intro p hp
    apply summable_of_hasFiniteSupport
    apply ((finite_fibers hz).preimage e.injective.injOn).subset
    intro n hn
    by_contra hm
    have he : z (e n).1 = 0 := not_not.mp hm
    exact hn (by simp [a, code, he, show p ≠ 0 by omega])
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (small_tail R hR h)
    apply hz
    apply ((finite_Iic N).image (fun n => (e n).1)).subset
    rintro i ⟨j, hj⟩
    obtain ⟨b, hb⟩ := large_half x z i j hj
    obtain ⟨n, hn⟩ := e.surjective ⟨i, j, b⟩
    refine ⟨n, mem_Iic.mpr (le_of_not_gt ?_), congrArg Sigma.fst hn⟩
    intro hlt
    have ht := hN n hlt.le
    unfold a at ht
    rw [hn] at ht
    exact hb.not_gt ht

end TopologyByExample.OpenProblems.Solutions.TbeOp0568
