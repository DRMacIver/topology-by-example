/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Arms

/-!
# A route from a bridge along either of its circles

The route to the common point omits both marks of the bridge.
Apart from the bridge and the common point, it stays on the chosen
punctured circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- The ordinary point of the nth mark. -/
def marked (n : ℕ) := old (circle n) (visit n).2

theorem neat (m : ℕ) (t : ℝ) (n : ℕ) : old m t ≠ link n := row.apart _ _

theorem distinct {m n : ℕ} (h : link m = link n) : m = n :=
  congrArg Prod.snd (row.joint_injective h)

/-- A path from a bridge to the common point in the indicated circle. -/
structure Branch (n i : ℕ) (A : Set Space) : Prop where
  /-- The set contains a path from the bridge to the common point. -/
  joins : JoinedIn A (link n) hub
  /-- No other bridge lies in the set. -/
  only : ∀ k, link k ∈ A → k = n
  /-- The other points of the set lie on the chosen circle. -/
  where_old : ∀ m t, old m t ∈ A → m = i
  /-- The first mark of the bridge is omitted. -/
  first : marked n ∉ A
  /-- The second mark of the bridge is omitted. -/
  last : marked (n + 1) ∉ A

private theorem branch_of_set (n i : ℕ) (V : Set ℝ)
    (hj : JoinedIn (insert (link n) (insert hub (old i '' V))) (link n) hub)
    (hl : circle n = i → (visit n).2 ∉ V)
    (hr : circle (n + 1) = i → (visit (n + 1)).2 ∉ V) :
    ∃ A, Branch n i A := by
  have avoid (k : ℕ) (h : circle k = i → (visit k).2 ∉ V) :
      marked k ∉ insert (link n) (insert hub (old i '' V)) := by
    rintro (e | e | ⟨t, ht, e⟩)
    · exact neat _ _ _ e
    · exact old_ne _ _ e
    have he := old_eq e.symm
    exact h he.1 (he.2.symm ▸ ht)
  refine ⟨_, hj, ?_, ?_, avoid n hl, avoid (n + 1) hr⟩
  · rintro k (e | e | ⟨t, _, e⟩)
    · exact distinct e
    · exact (row.apart _ _ e.symm).elim
    exact (neat _ _ _ e).elim
  rintro m t (e | e | ⟨u, _, e⟩)
  · exact (neat _ _ _ e).elim
  · exact (old_ne _ _ e).elim
  exact (old_eq e).1.symm

theorem branch (n : ℕ) {i : ℕ} (hi : i ∈ ends n) : ∃ A, Branch n i A := by
  rcases (show i = circle n ∨ i = circle (n + 1) from hi) with rfl | rfl
  · apply branch_of_set n _ (Iio (visit n).2)
    · exact arm_left (left_end n) (.inl rfl) (.inr (.inl rfl))
        (fun v hv ↦ .inr (.inr ⟨v, hv, rfl⟩))
    · exact fun _ ↦ lt_irrefl _
    exact fun he ↦ ((separate n).symm he).elim
  apply branch_of_set n _ (Ioi (visit (n + 1)).2)
  · exact arm_right (right_end n) (.inl rfl) (.inr (.inl rfl))
      (fun v hv ↦ .inr (.inr ⟨v, hv, rfl⟩))
  · exact fun he ↦ (separate n he).elim
  exact fun _ ↦ lt_irrefl _

end BridgedEarring

end TopologyByExample.LineBridges
