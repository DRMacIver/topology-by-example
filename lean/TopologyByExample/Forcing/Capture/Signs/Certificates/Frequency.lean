/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Code
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Restrict
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Cylinder
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Frequency of short prescriptions

The finite certificate directly tests a lower bound using its order. Extend
a shorter prescription to that order and sum the probabilities of all the
extensions. This gives a bound depending only on the actual number of
prescribed positions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Walsh

variable {α ι : Type*} [Fintype α] [Fintype ι] {u : Code α ι} {q j k : ℕ}
  {C : Finset α} {D S A : Finset ι} {R : α → Prop}

theorem many_iff (hc : C.Nonempty) (hk : 0 < k) :
    Code.Many C k R ↔ 1 / (k : ℝ) ≤ (Mass.onSet hc).avg (fun i ↦ bit (R i)) := by
  classical
  have hn := Finset.card_pos.mpr hc
  rw [Mass.onSet_filter hc R, div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  constructor
  · rintro ⟨L, hl, hh, ht⟩
    have he : L ⊆ C.filter R := fun i hi ↦ Finset.mem_filter.mpr ⟨hl hi, ht i hi⟩
    exact_mod_cast hh.trans (Nat.mul_le_mul_right _ (Finset.card_le_card he))
  · intro h
    refine ⟨C.filter R, Finset.filter_subset _ _, ?_, fun _ h ↦ (Finset.mem_filter.mp h).2⟩
    exact_mod_cast h

namespace Code

omit [Fintype α] [Fintype ι] in
private theorem partition [DecidableEq ι] {x : ι} (hx : x ∉ S) (ha : A ⊆ S) (i : α) :
    bit (u.Fits S A i) =
      bit (u.Fits (insert x S) A i) + bit (u.Fits (insert x S) (insert x A) i) := by
  have h₀ : u.Fits (insert x S) A i ↔ x ∉ u.row i ∧ u.Fits S A i := by
    simp [Fits, show x ∉ A from fun h ↦ hx (ha h)]
  have h₁ : u.Fits (insert x S) (insert x A) i ↔ x ∈ u.row i ∧ u.Fits S A i := by
    simp only [Fits, Finset.forall_mem_insert, Finset.mem_insert_self, iff_true]
    refine and_congr_right fun _ ↦ forall_congr' fun a ↦ forall_congr' fun h ↦ ?_
    simp [show a ≠ x from fun e ↦ hx (e ▸ h)]
  by_cases h : x ∈ u.row i <;> simp [h₀, h₁, h]

theorem Regular.probability (hr : u.Regular q C D) (hc : C.Nonempty)
    (hd : q + D.card ≤ Fintype.card ι) (hs : S.card ≤ q) (he : Disjoint S D)
    (ha : A ⊆ S) :
    prob (S.card + 1) ≤ (Mass.onSet hc).avg fun i ↦ bit (u.Fits S A i) := by
  classical
  induction h : q - S.card using Nat.strong_induction_on generalizing S A with
  | ind n ih =>
    by_cases hq : S.card = q
    · rw [hq, prob]
      have h' := (many_iff hc (Nat.two_pow_pos (q + 1))).mp (hr S hs he A ha)
      simpa using h'
    have hh : (S ∪ D).card < Fintype.card ι := (Finset.card_union_le _ _).trans_lt (by omega)
    obtain ⟨x, hx⟩ : ∃ x, x ∉ S ∪ D := by
      by_contra! hmem
      have hu : Finset.univ ⊆ S ∪ D := fun x _ ↦ hmem x
      exact hh.not_ge (by simpa using Finset.card_le_card hu)
    obtain ⟨hxS, hxD⟩ := not_or.mp (Finset.mem_union.not.mp hx)
    have hx' := Finset.card_insert_of_notMem hxS
    have hs' : (insert x S).card ≤ q := by omega
    have he' := Finset.disjoint_insert_left.mpr ⟨hxD, he⟩
    have hn : q - (insert x S).card < n := by omega
    have h₀ := ih _ hn hs' he' (ha.trans (Finset.subset_insert _ _)) rfl
    have h₁ := ih _ hn hs' he' (Finset.insert_subset_insert x ha) rfl
    simp_rw [partition (u := u) hxS ha, Mass.avg_add]
    refine le_trans ?_ (add_le_add h₀ h₁)
    rw [hx', prob_add (S.card + 1), show prob 1 = 1 / 2 by simp [prob]]
    linarith

open CreatureQSet

omit [Fintype α] in
theorem spare (hn : Fintype.card ι = Num.P j)
    (hq : q ≤ j) (hj : 4 ≤ j) (hd : D.card ≤ q * w 4 j) :
    q + D.card ≤ Fintype.card ι := by
  rw [hn, ← w_zero, ← w_pow 3 (show 0 + 3 ≤ j by omega)]
  have h₁ : j + 2 ≤ w 3 j := add_two_le_w (by omega)
  have h₂ := hd.trans (exception_bound hq hj)
  exact le_trans (by nlinarith : q + D.card ≤ w 3 j ^ 2)
    (Nat.pow_le_pow_right (w_pos _ _) (by decide))

end Code

end TopologyByExample.Forcing.CaptureSmall
