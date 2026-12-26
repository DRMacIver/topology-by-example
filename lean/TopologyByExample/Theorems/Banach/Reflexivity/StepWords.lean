/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.BarrierBlock
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability

/-!
# Word estimates for initial-segment vectors

The alternating product at increasing indices consists of disjoint
increments and has norm at most the common height. In the block product,
the first index in the second half detects the sum of all negative
contributions and none of the positive ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Multiplicative
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.SequenceTest

variable {c : ℝ} {k n : ℕ} {ns : List ℕ}

/-- Initial-segment vectors as letters in multiplicative notation. -/
noncomputable def steps (c : ℝ) (n i : ℕ) : Multiplicative (Block n) :=
  ofAdd (stepVector c n i)

private theorem step_mono (hc : 0 ≤ c) (j : Fin n) :
    Monotone fun i ↦ stepVector c n i j := by
  intro i l hil
  simp only [stepVector]
  split_ifs <;> first | exact hc | exact le_rfl | omega

private theorem alternating_range (hc : 0 ≤ c) (j : Fin n)
    (hl : ns.length = 2 * k) (hp : ns.Pairwise (· < ·))
    (m : ℕ) (hm : ∀ i ∈ ns, m ≤ i) :
    let x := (wordProd (altWord (steps c n) (steps c n)⁻¹ k) ns).toAdd j
    stepVector c n m j - c ≤ x ∧ x ≤ 0 := by
  induction k generalizing ns m with
  | zero =>
    have h : stepVector c n m j ≤ c := by unfold stepVector; split <;> first | exact hc | rfl
    simpa only [altWord, wordProd_nil, toAdd_one, Pi.zero_apply, le_refl, and_true,
      sub_nonpos] using h
  | succ k ih =>
    match ns with
    | [] => simp at hl
    | [_] => simp at hl; omega
    | i :: l :: ns =>
      simp only [List.length_cons] at hl
      rw [List.pairwise_cons] at hp
      have hi := hp.1 l List.mem_cons_self
      have hh := List.pairwise_cons.mp hp.2
      obtain ⟨h₁, h₂⟩ := ih (by omega) hh.2 l (fun t ht ↦ (hh.1 t ht).le)
      have hu : stepVector c n m j ≤ stepVector c n i j :=
        step_mono hc j (hm i List.mem_cons_self)
      have hv : stepVector c n i j ≤ stepVector c n l j := step_mono hc j hi.le
      simp only [altWord, wordProd_cons_cons, toAdd_mul, Pi.inv_apply, toAdd_inv, Pi.add_apply,
        Pi.neg_apply, steps, toAdd_ofAdd] at *
      constructor <;> linarith

/-- Increasing evaluations of alternating words stay small. -/
theorem norm_alternating_le (hc : 0 ≤ c) (hl : ns.length = 2 * k)
    (hp : ns.Pairwise (· < ·)) :
    ‖(wordProd (altWord (steps c n) (steps c n)⁻¹ k) ns).toAdd‖ ≤ c := by
  refine (pi_norm_le_iff_of_nonneg hc).mpr fun j ↦ ?_
  rw [Real.norm_eq_abs]
  obtain ⟨h₁, h₂⟩ := alternating_range hc j hl hp 0 (fun _ _ ↦ Nat.zero_le _)
  have hv : 0 ≤ stepVector c n 0 j := by unfold stepVector; split <;> first | exact hc | rfl
  exact abs_le.mpr ⟨by linarith, h₂.trans hc⟩

private theorem eval_replicate (s : ℕ → Multiplicative (Block n))
    (w : List (ℕ → Multiplicative (Block n))) (j : Fin n) (d : ℝ)
    (l r : List ℕ) (hl : l.length = k) (hv : ∀ i ∈ l, (s i).toAdd j = d) :
    (wordProd (List.replicate k s ++ w) (l ++ r)).toAdd j =
      k * d + (wordProd w r).toAdd j := by
  subst k
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.length_cons, List.replicate_succ, List.cons_append, wordProd_cons_cons,
      toAdd_mul, Pi.add_apply, hv i List.mem_cons_self,
      ih (fun t ht ↦ hv t (List.mem_cons_of_mem _ ht)), Nat.cast_succ]
    ring

private theorem eval_prefix (l r : List ℕ) (hl : l.length = k) (hr : r.length = k)
    (j : Fin n) (ha : ∀ i ∈ l, i < j.val) (hb : ∀ i ∈ r, j.val ≤ i) :
    (wordProd (blockWord (steps c n) (steps c n)⁻¹ k) (l ++ r)).toAdd j = -(k * c) := by
  have h₁ (i : ℕ) (hi : i ∈ l) : (steps c n i).toAdd j = 0 := ite_eq_right (ha i hi).not_ge
  have h₂ (i : ℕ) (hi : i ∈ r) : ((steps c n)⁻¹ i).toAdd j = -c :=
    congrArg Neg.neg (ite_eq_left (hb i hi))
  have h := eval_replicate _ [] j (-c) r [] hr h₂
  simp only [List.append_nil, wordProd_nil, toAdd_one, Pi.zero_apply, add_zero] at h
  rw [blockWord, eval_replicate _ _ j 0 l r hl h₁, h, mul_zero, zero_add, mul_neg]

/-- Increasing evaluations of the grouped word have a coordinate of size kc. -/
theorem grouped_le_norm (c : ℝ) (hk : 0 < k) (hl : ns.length = 2 * k)
    (hp : ns.Pairwise (· < ·)) (hn : ∀ i ∈ ns, i < n) :
    k * c ≤ ‖(wordProd (blockWord (steps c n) (steps c n)⁻¹ k) ns).toAdd‖ := by
  let l := ns.take k
  let r := ns.drop k
  have hl' : l.length = k := by rw [List.length_take, hl]; omega
  have hr : r.length = k := by rw [List.length_drop, hl]; omega
  have he : ns = l ++ r := (List.take_append_drop _ _).symm
  rw [he] at hp hn ⊢
  clear he
  obtain ⟨-, hp', hcross⟩ := List.pairwise_append.mp hp
  generalize r = t at hr hp' hcross hn ⊢
  cases t with
  | nil => simp at hr; omega
  | cons j t =>
    let i : Fin n := ⟨j, hn j (List.mem_append_right _ List.mem_cons_self)⟩
    refine le_trans ?_ (norm_le_pi_norm _ i)
    rw [Real.norm_eq_abs, eval_prefix _ _ hl' hr i
      (fun u hu ↦ hcross u hu j List.mem_cons_self) ?_, abs_neg]
    · exact le_abs_self _
    · intro u hu
      rcases List.mem_cons.mp hu with rfl | hu
      · exact le_rfl
      · exact ((List.pairwise_cons.mp hp').1 u hu).le

end TopologyByExample.Banach.SequenceTest
