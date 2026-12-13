/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Ordinals

/-!
# Counting countable sequences and subsets

A countable sequence in a successor of an infinite cardinal is bounded.
Coding its values below this bound shows that each successor above the
continuum used here is equal to its own countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private theorem successor_power {κ : Cardinal.{0}} (hl : ℵ₀ ≤ κ) (hp : κ ^ ℵ₀ = κ) :
    (succ κ) ^ ℵ₀ = succ κ := by
  have : Large (succ κ) := ⟨isRegular_succ hl, hl.trans_lt (lt_succ _)⟩
  let D := Σ x : Ix (succ κ), ℕ → Iio x
  let f (q : D) (n : ℕ) := (q.2 n).val
  have hsur : Function.Surjective f := by
    intro a
    obtain ⟨x, hx⟩ := gt_countable (countable_range a)
    exact ⟨⟨x, fun n ↦ ⟨a n, hx _ (mem_range_self _)⟩⟩, rfl⟩
  have h := Cardinal.mk_le_of_surjective hsur
  rw [mk_arrow, lift_id, lift_id, mk_ix, mk_nat] at h
  refine le_antisymm (h.trans ?_) (self_le_power _ one_le_aleph0)
  unfold D
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le (hl.trans (le_succ _)) (mk_ix _).le ?_)
  refine ciSup_le' fun x ↦ ?_
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right (mk_Iio_succ_le x)).trans (hp.le.trans (le_succ _))

/-- Countable sequences at the first successor. -/
public theorem countable_power_K : K ^ ℵ₀ = K :=
  successor_power aleph0_lt_continuum.le continuum_power_aleph0

/-- Countable sequences at the second successor. -/
public theorem countable_power_M : M ^ ℵ₀ = M := successor_power large_K.le countable_power_K

/-- Countable sequences of indices. -/
public theorem countable_power_L : L ^ ℵ₀ = L := successor_power large_M.le countable_power_M

/-- Bound the cardinality of the family of countable subsets of a fixed set
by enumerating each nonempty subset. -/
public theorem countable_subsets {X : Type} {κ : Cardinal.{0}} (hl : ℵ₀ ≤ κ)
    (hp : κ ^ ℵ₀ = κ) {S : Set X} (hs : #S ≤ κ) :
    #{T : Set X // T ⊆ S ∧ T.Countable} ≤ κ := by
  classical
  let f (q : Option (ℕ → S)) : {T : Set X // T ⊆ S ∧ T.Countable} := match q with
    | none => ⟨∅, empty_subset _, countable_empty⟩
    | some a => ⟨range (Subtype.val ∘ a), by
        rintro _ ⟨n, rfl⟩
        exact (a n).property, countable_range _⟩
  have h : Function.Surjective f := by
    rintro ⟨T, hT, hc⟩
    rcases T.eq_empty_or_nonempty with rfl | hn
    · exact ⟨none, rfl⟩
    obtain ⟨a, ha⟩ := hc.exists_eq_range hn
    exact ⟨some (fun n ↦ ⟨a n, hT (ha.symm ▸ mem_range_self n)⟩), Subtype.ext ha.symm⟩
  refine (mk_le_of_surjective h).trans ?_
  rw [mk_option, mk_arrow, lift_id, lift_id, mk_nat]
  exact (add_le_add_left ((power_le_power_right hs).trans hp.le) _).trans
    (add_eq_left hl (one_le_aleph0.trans hl)).le

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
