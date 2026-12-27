/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Path
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith

/-!
# Infinite concatenation of shrinking loops

Give each loop half of the remaining time. Every time strictly before
the endpoint eventually lies in a fixed finite prefix. At the endpoint
continuity follows from the neighbourhood condition on the tail.
No separation or metrisability assumptions on the space are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x : X}

namespace ShrinkingLoops

/-- Concatenate the next `k` loops starting at `n`, then wait at the base point. -/
noncomputable def initial (p : ℕ → Path x x) (n k : ℕ) : Path x x :=
  match k with
  | 0 => Path.refl x
  | k + 1 => (p n).trans (initial p (n + 1) k)

variable (p : ℕ → Path x x)

/-- The part of a finite concatenation lying beyond a given initial segment
stays within any set containing the remaining loops. -/
theorem eq_or_mem {U : Set X} {n k m : ℕ} (hm : k ≤ m)
    (hu : ∀ j ≥ n + k, ∀ t, p j t ∈ U) (s : I) :
    initial p n m s = initial p n k s ∨ initial p n m s ∈ U := by
  induction k generalizing n m s with
  | zero =>
    right
    induction m generalizing n s with
    | zero =>
      have h := hu n le_rfl 0
      rwa [Path.source] at h
    | succ m ih =>
      rw [initial, Path.trans_apply]
      split
      · exact hu _ le_rfl _
      · exact ih (Nat.zero_le _) (fun j hj ↦ hu j (by omega)) _
  | succ k ih =>
    cases m with
    | zero => omega
    | succ m =>
      rw [initial, initial, Path.trans_apply, Path.trans_apply]
      split
      · exact Or.inl rfl
      · exact ih (Nat.le_of_succ_le_succ hm) (fun j hj ↦ hu j (by omega)) _

/-- All longer concatenations agree up to the end of a common initial segment. -/
theorem initial_eq {k : ℕ} {s : I} (hs : 1 < 2 ^ k * (1 - (s : ℝ)))
    (n m : ℕ) (hm : k ≤ m) : initial p n m s = initial p n k s := by
  induction k generalizing n m s with
  | zero =>
    rw [pow_zero, one_mul] at hs
    linarith [s.property.1]
  | succ k ih =>
    cases m with
    | zero => omega
    | succ m =>
      rw [initial, initial, Path.trans_apply, Path.trans_apply]
      split
      · rfl
      · apply ih _ _ _ (Nat.le_of_succ_le_succ hm)
        rw [pow_succ] at hs
        change 1 < 2 ^ k * (1 - (2 * (s : ℝ) - 1))
        linarith

/-- Before the last instant, a finite initial segment suffices. -/
theorem exists_cutoff {s : I} (hs : s ≠ 1) : ∃ k : ℕ, 1 < 2 ^ k * (1 - (s : ℝ)) := by
  have hp := sub_pos.mpr (coe_lt_one.mpr (unitInterval.lt_one_iff_ne_one.mpr hs))
  obtain ⟨k, h⟩ := pow_unbounded_of_one_lt (1 / (1 - (s : ℝ))) one_lt_two
  exact ⟨k, (div_lt_iff₀ hp).mp h⟩

/-- Every value eventually stabilises, including the endpoint. -/
theorem exists_value (n : ℕ) (s : I) : ∃ y, ∀ᶠ k in atTop, initial p n k s = y := by
  by_cases hs : s = 1
  · exact ⟨x, Eventually.of_forall fun k ↦ hs ▸ (initial p n k).target⟩
  obtain ⟨k, hk⟩ := exists_cutoff hs
  exact ⟨initial p n k s, eventually_atTop.mpr ⟨k, initial_eq p hk n⟩⟩

/-- The pointwise eventual values give a continuous map. -/
theorem continuous_of_eventually_eq
    (hp : ∀ U ∈ 𝓝 x, ∀ᶠ k in atTop, ∀ t, p k t ∈ U)
    {n : ℕ} {q : I → X} (hq : ∀ s, ∀ᶠ k in atTop, initial p n k s = q s) :
    Continuous q := by
  refine continuous_iff_continuousAt.mpr fun s ↦ ?_
  by_cases hs : s = 1
  · subst s
    have he : q 1 = x := by
      obtain ⟨k, hk⟩ := (hq 1).exists
      exact hk.symm.trans (initial p n k).target
    rw [ContinuousAt, he]
    intro U hu
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hp U hu)
    have h := (initial p n k).continuous.continuousAt (x := 1)
    rw [ContinuousAt, Path.target] at h
    have hU : initial p n k ⁻¹' U ∈ 𝓝 (1 : I) := h hu
    change q ⁻¹' U ∈ 𝓝 (1 : I)
    filter_upwards [hU] with t ht
    obtain ⟨m, hm, hem⟩ := ((eventually_ge_atTop k).and (hq t)).exists
    change q t ∈ U
    rw [← hem]
    exact (eq_or_mem p (n := n) hm (fun j hj ↦ hk j (by omega)) t).elim
      (fun e ↦ e.symm ▸ (show initial p n k t ∈ U from ht)) id
  · obtain ⟨k, hk⟩ := exists_cutoff hs
    apply (initial p n k).continuous.continuousAt.congr
    have hc : Continuous fun t : I ↦ (2 : ℝ) ^ k * (1 - (t : ℝ)) :=
      continuous_const.mul (continuous_const.sub continuous_subtypeVal)
    filter_upwards [hc.continuousAt.eventually (lt_mem_nhds hk)] with t ht
    obtain ⟨m, hm, hem⟩ := ((eventually_ge_atTop k).and (hq t)).exists
    exact (initial_eq p ht n m hm).symm.trans hem

end ShrinkingLoops

open ShrinkingLoops in
/-- A sequence of based loops shrinking to the base point can be concatenated
infinitely, with each tail contained in the union of its constituent loops. -/
theorem exists_infinite_concatenation (p : ℕ → Path x x)
    (hp : ∀ U ∈ 𝓝 x, ∀ᶠ k in atTop, ∀ t, p k t ∈ U) :
    ∃ q : ℕ → Path x x, (∀ n, q n = (p n).trans (q (n + 1))) ∧
      ∀ n (U : Set X), (∀ j ≥ n, ∀ t, p j t ∈ U) → ∀ t, q n t ∈ U := by
  choose q hq using exists_value p
  have h0 (n : ℕ) : q n 0 = x := by
    obtain ⟨k, hk⟩ := (hq n 0).exists
    exact hk.symm.trans (initial p n k).source
  have h1 (n : ℕ) : q n 1 = x := by
    obtain ⟨k, hk⟩ := (hq n 1).exists
    exact hk.symm.trans (initial p n k).target
  let Q (n : ℕ) : Path x x :=
    ⟨⟨q n, continuous_of_eventually_eq p hp (hq n)⟩, h0 n, h1 n⟩
  refine ⟨Q, fun n ↦ ?_, fun n U hu t ↦ ?_⟩
  · ext s
    have h := tendsto_add_atTop_nat 1 |>.eventually (hq n s)
    rw [Path.trans_apply]
    split
    · obtain ⟨k, hk⟩ := h.exists
      rw [initial, Path.trans_apply, dite_eq_left ‹_›] at hk
      exact hk.symm
    · rename_i ht
      let t : I := ⟨2 * s - 1, two_mul_sub_one_mem_iff.mpr ⟨(not_le.mp ht).le, s.property.2⟩⟩
      obtain ⟨k, hk, hk'⟩ := (h.and (hq (n + 1) t)).exists
      rw [initial, Path.trans_apply, dite_eq_right ht] at hk
      exact hk.symm.trans hk'
  · obtain ⟨m, hm⟩ := (hq n t).exists
    change q n t ∈ U
    rw [← hm]
    exact (eq_or_mem p (n := n) (Nat.zero_le m) hu t).elim
      (fun e ↦ e.symm ▸ (show initial p n 0 t ∈ U by
        have h := hu n le_rfl 0
        rwa [Path.source] at h)) id

end TopologyByExample
