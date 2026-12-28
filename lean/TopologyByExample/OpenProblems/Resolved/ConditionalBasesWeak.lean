/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesNorm
public import Mathlib.Analysis.Normed.Operator.Basic

/-!
# Weak nullity and failure of uniform multiplier estimates

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Finset

variable {I : Type} [DecidableEq I] (P : Paint I)

/-- Large values of a functional occur only finitely often. -/
theorem finite_exception (φ : Space P →L[ℝ] ℝ) (ε : ℝ) (hp : 0 < ε) :
    {x | ε ≤ |φ (vector P x)|}.Finite := by
  by_contra inf
  obtain ⟨n, hn⟩ := exists_nat_gt (4 * ‖φ‖ / ε)
  let m := n + 1
  have hr := r_pos m
  have le : 4 * ‖φ‖ < r m * ε :=
    (div_lt_iff₀ hp).mp (hn.trans ((Nat.cast_lt.mpr (Nat.lt_succ_self n)).trans (label_lt m)))
  obtain ⟨F, sub, size⟩ := Set.Infinite.exists_subset_card_eq inf (2 * radius m ^ 2)
  let A : Block I := (m, F)
  let u (x : I) : ℝ := if 0 ≤ φ (vector P x) then 1 else -1
  have bound (x : I) : |u x| ≤ 1 := by unfold u; split <;> norm_num
  have val (x : I) (hx : x ∈ F) :
      ε / r m ≤ φ ((u x / r m) • vector P x) := by
    have hx' : ε ≤ |φ (vector P x)| := sub hx
    rw [map_smul, smul_eq_mul, div_mul_eq_mul_div]
    apply div_le_div_of_nonneg_right _ hr.le
    apply hx'.trans
    unfold u
    split
    · next h => rw [abs_of_nonneg h, one_mul]
    · next h => rw [abs_of_neg (lt_of_not_ge h), neg_one_mul]
  have lower : 2 * r m * ε ≤ φ (test P A u) := by
    rw [test, map_sum]
    apply le_trans _ (sum_le_sum val)
    rw [sum_const, nsmul_eq_mul, size]
    push_cast
    change 2 * r m * ε ≤ 2 * r m ^ 2 * (ε / r m)
    field_simp
    exact le_rfl
  have upper := (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans
    (φ.le_opNorm (test P A u)))
  have small := test_norm P (A := A) bound size (Nat.succ_pos n)
  have big := lower.trans (upper.trans (mul_le_mul_of_nonneg_left small (norm_nonneg _)))
  nlinarith [mul_pos hr hp]

omit [DecidableEq I] in
private theorem signs (A : Block I) (h : A.2.card = 2 * radius A.1 ^ 2) :
    ∃ u : I → ℝ, (∀ x, |u x| = 1) ∧ ∑ x ∈ A.2, u x = 0 := by
  classical
  obtain ⟨F, sub, card⟩ := exists_subset_card_eq
    (show radius A.1 ^ 2 ≤ A.2.card by omega)
  let u (x : I) : ℝ := if x ∈ F then 1 else -1
  refine ⟨u, fun x => by unfold u; split <;> norm_num, ?_⟩
  have split : ∀ x, u x = (if x ∈ F then (2 : ℝ) else 0) - 1 := by
    intro x
    unfold u
    split <;> norm_num
  simp_rw [split]
  rw [sum_sub_distrib, ← sum_filter, filter_mem_eq_inter, inter_eq_right.mpr sub,
    sum_const, sum_const, nsmul_eq_mul, nsmul_eq_mul, h, card]
  push_cast
  ring

/-- The exact uniform finite multiplier inequality. -/
def Multipliers (s : ℕ → I) (C : ℝ) : Prop :=
  ∀ (n : ℕ) (a u : Fin n → ℝ), (∀ i, |u i| ≤ 1) →
    ‖∑ i, (u i * a i) • vector P (s i.val)‖ ≤ C * ‖∑ i, a i • vector P (s i.val)‖

private theorem reindex {s : ℕ → I} {C : ℝ} (h : Multipliers P s C)
    {J : Type} [Fintype J] (x : J → I) (inj : Function.Injective x)
    (sub : ∀ i, x i ∈ Set.range s) (a u : J → ℝ) (hu : ∀ i, |u i| ≤ 1) :
    ‖∑ i, (u i * a i) • vector P (x i)‖ ≤ C * ‖∑ i, a i • vector P (x i)‖ := by
  classical
  choose f hf using sub
  let n := univ.sup f + 1
  let g : J → Fin n := fun i => ⟨f i, Nat.lt_succ_of_le (le_sup (f := f) (mem_univ i))⟩
  have gi : Function.Injective g := by
    intro i j eq
    apply inj
    rw [← hf, ← hf]
    exact congrArg s (congrArg Fin.val eq)
  let pad (v : J → ℝ) := Function.extend g v (fun _ => 0)
  have outside (v : J → ℝ) (i : Fin n) (hi : i ∉ univ.image g) : pad v i = 0 :=
    Function.extend_apply' v _ i (by simpa using hi)
  have pad_le (i : Fin n) : |pad u i| ≤ 1 := by
    by_cases hi : i ∈ univ.image g
    · obtain ⟨j, _, rfl⟩ := mem_image.mp hi
      rw [show pad u (g j) = u j from gi.extend_apply u _ j]
      exact hu j
    rw [outside _ i hi, abs_zero]
    norm_num
  have eq (v : J → ℝ) :
      (∑ i, pad v i • vector P (s i.val)) = ∑ j, v j • vector P (x j) := by
    rw [← sum_subset (subset_univ (univ.image g))
      (fun i _ hi => by rw [outside _ i hi, zero_smul]), sum_image gi.injOn]
    refine sum_congr rfl fun j _ => ?_
    rw [show pad v (g j) = v j from gi.extend_apply v _ j]
    change v j • vector P (s (f j)) = _
    rw [hf]
  have prod : ∀ i, pad u i * pad a i = pad (fun j => u j * a j) i := by
    intro i
    by_cases hi : i ∈ univ.image g
    · obtain ⟨j, _, rfl⟩ := mem_image.mp hi
      simp only [pad, gi.extend_apply]
    rw [outside _ _ hi, outside _ _ hi, outside _ _ hi, zero_mul]
  have bound := h n (pad a) (pad u) pad_le
  simp_rw [prod, eq] at bound
  exact bound

private theorem compare {s : ℕ → I} {C : ℝ} (h : Multipliers P s C)
    (S : Coord P) (sub : ∀ A ∈ S.val, ∀ x ∈ A.2, x ∈ Set.range s)
    (u : Block I → I → ℝ) (hu : ∀ A ∈ S.val, ∀ x, |u A x| = 1) :
    ‖∑ A ∈ S.val, test P A (fun _ => 1)‖ ≤ C * ‖∑ A ∈ S.val, test P A (u A)‖ := by
  let F : Finset (Point I) := S.val.sigma Prod.snd
  let x (p : ↥F) := p.val.2
  have inj : Function.Injective x := by
    rintro ⟨⟨A, i⟩, hi⟩ ⟨⟨B, j⟩, hj⟩ eq
    change i = j at eq
    subst j
    obtain ⟨ha, ai⟩ := mem_sigma.mp hi
    obtain ⟨hb, bi⟩ := mem_sigma.mp hj
    by_cases e : A = B
    · subst B
      rfl
    exact (disjoint_left.mp (S.property.apart _ ha _ hb e) ai bi).elim
  have inside (p : ↥F) : x p ∈ Set.range s :=
    sub _ (mem_sigma.mp p.property).1 _ (mem_sigma.mp p.property).2
  let v (p : ↥F) := u p.val.1 (x p)
  have hv (p : ↥F) : |v p| = 1 := hu _ (mem_sigma.mp p.property).1 _
  have flat (w : Block I → I → ℝ) : (∑ A ∈ S.val, test P A (w A)) =
      ∑ p : ↥F, (w p.val.1 (x p) / r p.val.1.1) • vector P (x p) := by
    change _ = ∑ p ∈ F.attach, (w p.val.1 (x p) / r p.val.1.1) • vector P (x p)
    rw [sum_attach F (fun q => (w q.1 q.2 / r q.1.1) • vector P q.2)]
    exact (sum_sigma S.val Prod.snd
      (fun q => (w q.1 q.2 / r q.1.1) • vector P q.2)).symm
  rw [flat (fun _ _ => 1), flat u]
  have mul (p : ↥F) : v p * (u p.val.1 (x p) / r p.val.1.1) = 1 / r p.val.1.1 := by
    change v p * (v p / _) = _
    rw [← mul_div_assoc, ← sq, ← sq_abs (v p), hv, one_pow]
  have bound := reindex P h x inj inside (fun p => u p.val.1 (x p) / r p.val.1.1)
    v (fun p => (hv p).le)
  simp_rw [mul] at bound
  exact bound

/-- The signed tests contradict any proposed unconditionality constant. -/
theorem no_multipliers {s : ℕ → I} {U : Ultrafilter I} (ready : Ready P s U)
    {C : ℝ} (pos : 0 < C) : ¬ Multipliers P s C := by
  intro h
  obtain ⟨k, high⟩ := exists_nat_gt (6 * C)
  obtain ⟨S, card, hs, sub⟩ := families ready k
  have large : 6 * C < (S.card : ℝ) := by rwa [card]
  have kp : 0 < S.card := by exact_mod_cast (mul_pos (by norm_num : (0 : ℝ) < 6) pos).trans large
  let T : Coord P := ⟨S, by rwa [card]⟩
  choose! u unit zero using fun A ha => signs A (hs.size A ha)
  have upper := balanced_norm P T kp u (fun A ha i => (unit A ha i).le) zero
  have lower := (positive_norm P T).trans (compare P h T sub u unit)
  have bad : 2 * (S.card : ℝ) ≤ C * 12 := lower.trans (mul_le_mul_of_nonneg_left upper pos.le)
  linarith

end TopologyByExample.OpenProblems.Resolved.Positional

