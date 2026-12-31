/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Departures
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Selecting fans by odd letters

One odd letter specifies an index and a fan. The next odd letter delays the increase of
the width until the endpoint of that fan. Both letters can be chosen after extending the
even subsequence to separate the required traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)

variable {H : OmegaOne → ℕ} {P : Prediction} {b : OmegaOne}
  {R : Run} {p q : Path} {r k m n : ℕ}

private theorem codes : Nonempty (OmegaOne ≃ ℕ × Fan) := by
  apply Cardinal.eq.mp
  unfold Fan
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.mk_nat, Cardinal.mk_finset_of_infinite,
    Cardinal.mk_finset_of_infinite, Cardinal.aleph0_mul_mk_eq, Cardinal.aleph0_mul_mk_eq]

/-- One letter encodes an index and a fan. -/
def code : OmegaOne ≃ ℕ × Fan := Classical.choice codes

/-- A proposal is read at each odd position. -/
@[expose] def proposal (p : Path) (r : ℕ) : ℕ × Fan := code (p (2 * r + 1))

/-- The proposal at position `2r+1` is eligible for index `k`. -/
@[expose] def Eligible (H : OmegaOne → ℕ) (p : Path) (k r : ℕ) : Prop :=
  (proposal p r).1 = k ∧ bound (2 * r + 3) ≤ k ∧ k ≤ (proposal p r).2.1 ∧
    (proposal p r).2.1 ≤ H (p (2 * r + 3))

open Classical in
/-- For each index use the first eligible proposal, with zero endpoint if none exists. -/
@[expose] def fans (H : OmegaOne → ℕ) (p : Path) (k : ℕ) : Fan :=
  if h : ∃ r, Eligible H p k r then (proposal p (Nat.find h)).2 else (0, ∅)

theorem fans_eq (h : Eligible H p k r) (hf : ∀ j < r, ¬ Eligible H p k j) :
    fans H p k = (proposal p r).2 := by
  classical
  have he : ∃ r, Eligible H p k r := ⟨r, h⟩
  have ha : Nat.find he = r :=
    le_antisymm (Nat.find_min' he h) (not_lt.mp fun hl ↦ hf _ hl (Nat.find_spec he))
  rw [fans, dite_eq_left he, ha]

theorem Valid.slow (hv : Valid H P b) : Slow P fun k ↦ (fans H P.path k).1 := by
  classical
  filter_upwards [eventually_ge_atTop 1] with k hk hF
  by_cases he : ∃ r, Eligible H P.path k r
  · obtain ⟨-, hb, -, hH⟩ := Nat.find_spec he
    rw [fans, dite_eq_left he]
    exact (bound_mono (hv.delay _ _ hH)).trans hb
  · rw [fans, dite_eq_right he] at hF
    exact absurd hF (not_le.mpr hk)

/-- The first eligible proposal at some large index records all the final traces and has
many departures at every class with two members. -/
@[expose] def test (H : OmegaOne → ℕ) (R : Run) (Y : Set Point) (m : ℕ)
    (p : Path) (n : ℕ) : Prop :=
  ∃ k ≥ m, ∃ r, 2 * r + 3 < n ∧ Eligible H p k r ∧ (∀ i < r, ¬ Eligible H p k i) ∧
    (proposal p r).2 = (n, traces Y (level R p n)) ∧
    ∀ x, Multiple Y (level R p n) x → k ^ k ≤ (departures Y (level R p) k n x).ncard

private theorem test_imp (Y : Set Point) (h : Prefix n p q) (ht : test H R Y m p n) :
    test H R Y m q n := by
  obtain ⟨k, hk, r, hr, ha, hf, he, hm⟩ := ht
  have hp (i) (hi : i ≤ r) : proposal p i = proposal q i := by
    unfold proposal
    rw [h _ (by omega)]
  have hel (i) (hi : i ≤ r) : Eligible H p k i = Eligible H q k i := by
    unfold Eligible
    rw [hp i hi, h _ (by omega)]
  have hl (i) (hi : i ≤ n) : level R p i = level R q i :=
    level_local R _ _ _ fun j hj ↦ h j (hj.trans_le hi)
  refine ⟨k, hk, r, hr, hel _ le_rfl ▸ ha, fun i hi ↦ ?_, ?_, ?_⟩
  · rw [← hel _ hi.le]
    exact hf i hi
  · rw [← hp _ le_rfl, ← hl _ le_rfl]
    exact he
  · intro x
    rw [← hl _ le_rfl, ← departures_eq hl]
    exact hm x

theorem dense_test (h : ∀ a, IsStep R a) (hH : ∀ n, ∃ a, n ≤ H a) (Y : Set Point) (m : ℕ) :
    Dense (test H R Y m) := by
  classical
  refine ⟨fun _ _ _ h ↦ propext ⟨test_imp Y h, test_imp Y fun i hi ↦ (h i hi).symm⟩, ?_⟩
  intro p r
  let l := ∑ i ∈ Finset.range r, ((proposal p i).1 + 1)
  let k := max (max m l) (max (2 * r + 4) (bound (2 * r + 3)))
  have hkm : m ≤ k := le_max_of_le_left (le_max_left _ _)
  have hkl : l ≤ k := le_max_of_le_left (le_max_right _ _)
  have hkr : 2 * r + 4 ≤ k := le_max_of_le_right (le_max_left _ _)
  have hkb : bound (2 * r + 3) ≤ k := le_max_of_le_right (le_max_right _ _)
  obtain ⟨q, n, hn, hq, hdep⟩ := exists_departures h Y p k (k ^ k)
  let F : Fan := (n, traces Y (level R q n))
  obtain ⟨a, ha⟩ := hH n
  let d := code.symm (k, F)
  let w := Function.update (Function.update q (2 * r + 1) d) (2 * r + 3) a
  have hw (i) (h₁ : i ≠ 2 * r + 1) (h₂ : i ≠ 2 * r + 3) : w i = q i := by
    unfold w
    rw [Function.update_of_ne h₂, Function.update_of_ne h₁]
  have hW (i) (hi : i < 2 * r + 1) : p i = w i :=
    (hq i (by omega)).trans (hw _ hi.ne (by omega)).symm
  have hp : proposal w r = (k, F) := by
    unfold proposal w
    rw [Function.update_of_ne (by omega : 2 * r + 1 ≠ 2 * r + 3), Function.update_self]
    exact code.apply_symm_apply _
  have hd : w (2 * r + 3) = a := Function.update_self _ _ _
  have hl : level R w = level R q := funext fun _ ↦ level_eq
    (fun _ _ ↦ hw _ (by omega) (by omega)) (fun _ _ _ _ ↦ rfl)
  refine ⟨w, n, by omega, fun i hi ↦ hW i (by omega), k, hkm, r, by omega, ?_, ?_, ?_, ?_⟩
  · rw [Eligible, hp, hd]
    exact ⟨rfl, hkb, hn, ha⟩
  · intro i hi he
    have hpi : (proposal p i).1 = k := by
      rw [proposal, hW _ (by omega)]
      exact he.1
    have hh : (proposal p i).1 + 1 ≤ l :=
      Finset.single_le_sum (f := fun i ↦ (proposal p i).1 + 1)
        (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.mpr hi)
    rw [hpi] at hh
    exact Nat.not_succ_le_self k (hh.trans hkl)
  · rw [hp, hl]
  · rw [hl]
    exact hdep

end TopologyByExample.Capturing.Guided
