/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftIdeals.Thresholds
public import Mathlib.Order.WellFounded
import Mathlib.Tactic.Linarith

/-!
# The ascending chain condition for shift orbit closures

For countable groups the shift orbit closures in the discrete remainder
admit no strictly increasing sequence. In particular every point lies
in a maximal orbit closure. For the integers this is the
shift formulation of Zelenyuk's theorem on principal left ideals of
βℤ (Fundamenta Mathematicae 258 (2022), 225–235).

Suppose a chain exists. The backwards recursion at each level is
bounded on the ultrafilter of that level, whether or not one knows a
bound at the next level. Once this is known at every level, the
recursion must increment by two almost everywhere. Each shift loses
at most one, giving an arbitrarily large lower bound at the first level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.ShiftIdeals

variable {G : Type*} [AddGroup G] {p : ℕ → Free G}

namespace Distances

variable (D : Distances p)

/-- Terminal level for the recursion at the given group element. -/
def horizon (t : G) : ℕ := (D.stop t).choose

theorem R_stop (t : G) : ∀ n ≥ D.horizon t, D.R t n = 0 := by
  intro n hn
  rw [R, (D.stop t).choose_spec n hn, threshold_zero]

/-- The value of the backwards recursion at level n. -/
def w (n : ℕ) (t : G) := response (D.R t) (D.horizon t) n

theorem w_nonneg (n : ℕ) (t : G) : 0 ≤ D.w n t := response_nonneg _ _ _

theorem w_eq (n : ℕ) (t : G) : D.w n t = step (D.R t n) (D.w (n + 1) t) :=
  response_eq (D.R_stop t) n

theorem w_change (n : ℕ) (z : G) :
    ∀ᶠ t in (p n).val, |D.w n (t + z) - D.w n t| ≤ 1 := by
  filter_upwards [D.change n z] with t ht
  exact (response_variation (D.R_stop _) (D.R_stop _) ht).trans (budget_le_one n)

theorem transfer_bound {n : ℕ} (h : p n ∈ orbit (p (n + 1))) {B : ℝ}
    (hb : ∀ᶠ t in (p (n + 1)).val, D.w (n + 1) t ≤ B) :
    ∀ᶠ t in (p n).val, D.w (n + 1) t ≤ B + 1 := by
  apply transfer h
  intro z
  filter_upwards [hb, D.w_change (n + 1) z] with t ht hv
  linarith [(abs_le.mp hv).2]

/-- If the next value is unbounded it exceeds any fixed threshold on
each translate, so the present value is zero. In either case it is bounded. -/
theorem bounded {n : ℕ} (h : p n ∈ orbit (p (n + 1))) :
    ∃ B, ∀ᶠ t in (p n).val, D.w n t ≤ B := by
  by_cases hb : ∃ B, ∀ᶠ t in (p (n + 1)).val, D.w (n + 1) t ≤ B
  · obtain ⟨B, hb⟩ := hb
    refine ⟨B + 1 + 2, ?_⟩
    filter_upwards [D.transfer_bound h hb] with t ht
    rw [D.w_eq]
    exact (min_le_left _ _).trans (add_le_add_left ht 2)
  refine ⟨0, transfer h fun z ↦ ?_⟩
  obtain ⟨B, hB⟩ := D.low n z
  have he : ∀ᶠ t in (p (n + 1)).val, ¬D.w (n + 1) t ≤ B + 1 :=
    Ultrafilter.eventually_not.mpr fun hh ↦ hb ⟨_, hh⟩
  filter_upwards [he, hB, D.w_change (n + 1) z] with t ht hR hv
  have hs : D.R (t + z) n ≤ D.w (n + 1) (t + z) := by linarith [(abs_le.mp hv).1]
  rw [D.w_eq, step_of_le (D.w_nonneg _ _) hs]

variable (h : ∀ n, p n ∈ orbit (p (n + 1)))

include h

/-- Boundedness forces an increment of two on each ultrafilter. -/
theorem increment (n : ℕ) : ∀ᶠ t in (p n).val, D.w n t = D.w (n + 1) t + 2 := by
  obtain ⟨B, hb⟩ := D.bounded (h (n + 1))
  filter_upwards [D.transfer_bound (h n) hb, D.high n (2 * (B + 1) + 2)] with t ht hR
  rw [D.w_eq]
  exact step_of_ge (by linarith)

theorem lower (k n : ℕ) : ∀ᶠ t in (p n).val, (k : ℝ) ≤ D.w n t := by
  induction k generalizing n with
  | zero =>
    simp only [Nat.cast_zero]
    exact Eventually.of_forall (D.w_nonneg n)
  | succ k ih =>
    have he : ∀ᶠ t in (p n).val, (k : ℝ) - 1 ≤ D.w (n + 1) t := by
      apply transfer (h n)
      intro z
      filter_upwards [ih (n + 1), D.w_change (n + 1) z] with t ht hv
      linarith [(abs_le.mp hv).1]
    filter_upwards [he, D.increment h n] with t ht hx
    rw [Nat.cast_succ, hx]
    linarith

include D in
theorem contradiction : False := by
  obtain ⟨B, hb⟩ := D.bounded (h 0)
  obtain ⟨k, hk⟩ := exists_nat_gt B
  obtain ⟨t, ht, he⟩ := (hb.and (D.lower h k 0)).exists
  exact hk.not_ge (he.trans ht)

end Distances

variable [Countable G]

/-- No strictly increasing sequence of orbit closures of free ultrafilters
exists on a countable discrete group. -/
theorem no_chain : ¬∃ p : ℕ → Free G, ∀ n, orbit (p n) ⊂ orbit (p (n + 1)) := by
  rintro ⟨p, hp⟩
  obtain ⟨D⟩ := distances hp
  exact D.contradiction fun n ↦ (hp n).1 (self_mem _)

/-- Strict reverse inclusion of orbit closures is well-founded. -/
theorem wellFounded : WellFounded (fun q p : Free G ↦ orbit p ⊂ orbit q) :=
  wellFounded_iff_isEmpty_descending_chain.mpr ⟨fun ⟨p, h⟩ ↦ no_chain ⟨p, h⟩⟩

/-- Every point lies in a maximal orbit closure. -/
theorem exists_maximal (p : Free G) :
    ∃ q, p ∈ orbit q ∧ ∀ r, ¬orbit q ⊂ orbit r := by
  obtain ⟨q, hq, hm⟩ := WellFounded.has_min wellFounded {q | p ∈ orbit q} ⟨p, self_mem p⟩
  exact ⟨q, hq, fun r hr ↦ hm r (hr.1 hq) hr⟩

end TopologyByExample.ShiftIdeals
