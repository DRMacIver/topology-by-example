/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Moving an ultrafilter member away from itself

Extracted from `OpenProblems.Resolved.TwoLimits` for use in the library.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter

namespace TopologyByExample.UltrafilterMotion

/-! ### Functions without fixed points -/

/-- A colouring that alternates along decreasing steps. -/
private def down (g : ℕ → ℕ) (m : ℕ) : Bool := if g m < m then !(down g (g m)) else false
termination_by m

/-- A colouring that alternates along increasing steps below `n`. -/
private def up (g : ℕ → ℕ) (n m : ℕ) : Bool :=
  if m < g m ∧ g m ≤ n then !(up g n (g m)) else false
termination_by n - m

/-- A function without fixed points moves some member of an ultrafilter off itself. -/
theorem exists_free (u : Ultrafilter ℕ) {g : ℕ → ℕ} (hg : ∀ m, g m ≠ m) :
    ∃ N ∈ u, ∀ m ∈ N, g m ∉ N := by
  have key {D : Set ℕ} (hD : D ∈ u) (c : ℕ → Prop) (hc : ∀ m ∈ D, (c m ↔ ¬ c (g m))) :
      ∃ N ∈ u, ∀ m ∈ N, g m ∉ N := by
    rcases u.mem_or_compl_mem {m | c m} with h | h
    · exact ⟨_, inter_mem hD h, fun m hm hm' ↦ (hc m hm.1).mp hm.2 hm'.2⟩
    · exact ⟨_, inter_mem hD h, fun m hm hm' ↦ hm.2 ((hc m hm.1).mpr hm'.2)⟩
  rcases u.mem_or_compl_mem {m | g m < m} with h | h
  · refine key h (fun m ↦ down g m = true) fun m (hm : g m < m) ↦ ?_
    rw [down, ite_eq_left hm]
    simp
  · refine key h (fun m ↦ ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), up g n m = true)
      fun m (hm : ¬ g m < m) ↦ ?_
    have hm' : m < g m := lt_of_le_of_ne (not_lt.mp hm) (hg m).symm
    rw [← Ultrafilter.eventually_not]
    refine eventually_congr ?_
    have h1 : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), g m ≤ n :=
      (eventually_ge_atTop (g m)).filter_mono Nat.hyperfilter_le_atTop
    filter_upwards [h1] with n hn
    rw [up, ite_eq_left ⟨hm', hn⟩]
    simp

end TopologyByExample.UltrafilterMotion
