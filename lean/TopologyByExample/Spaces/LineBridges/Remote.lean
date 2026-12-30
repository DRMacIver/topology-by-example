/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Branch

/-!
# Choosing a ray from an ordinary point

In the circle of an ordinary point, avoid the mark of the given
bridge if possible. At the mark itself take the side opposite to
the one used by the bridge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- A path to the common point passing no bridge and respecting the
one-sided restrictions at both marks of the nth bridge. -/
structure Remote (n : ℕ) (x : Space) (i : ℕ) (A : Set Space) : Prop where
  /-- The set contains a path from the point to the common point. -/
  joins : JoinedIn A x hub
  /-- No bridge lies in the set. -/
  only : ∀ k, link k ∉ A
  /-- Points other than the common point lie on one circle. -/
  where_old : ∀ m t, old m t ∈ A → m = i
  /-- If the first mark is present, the side approaching the bridge is absent. -/
  first : marked n ∈ A → ∀ t < 0, old (circle n) ((visit n).2 + t) ∉ A
  /-- If the second mark is present, the side approaching the bridge is absent. -/
  last : marked (n + 1) ∈ A →
    ∀ t > 0, old (circle (n + 1)) ((visit (n + 1)).2 + t) ∉ A

private theorem remote_of_set (n i : ℕ) (x : Space) (V : Set ℝ)
    (hj : JoinedIn (insert hub (old i '' V)) x hub)
    (hl : circle n = i → (visit n).2 ∈ V → ∀ v < (visit n).2, v ∉ V)
    (hr : circle (n + 1) = i → (visit (n + 1)).2 ∈ V → ∀ v > (visit (n + 1)).2, v ∉ V) :
    ∃ A, Remote n x i A := by
  have he (m : ℕ) (t : ℝ) (h : old m t ∈ insert hub (old i '' V)) : m = i ∧ t ∈ V := by
    rcases h with e | ⟨v, hv, e⟩
    · exact (old_ne _ _ e).elim
    exact ⟨(old_eq e).1.symm, (old_eq e).2 ▸ hv⟩
  refine ⟨_, hj, ?_, fun m t h ↦ (he m t h).1, ?_, ?_⟩
  · rintro k (e | ⟨v, _, e⟩)
    · exact row.apart _ _ e.symm
    exact neat _ _ _ e
  · intro hp t ht h
    exact hl (he _ _ hp).1 (he _ _ hp).2 _ (add_lt_of_neg_right _ ht) (he _ _ h).2
  intro hp t ht h
  exact hr (he _ _ hp).1 (he _ _ hp).2 _ (lt_add_of_pos_right _ ht) (he _ _ h).2

theorem ordinary (n i : ℕ) (t : ℝ) : ∃ A, Remote n (old i t) i A := by
  have left : JoinedIn (insert hub (old i '' Iic t)) (old i t) hub :=
    arm_left (arm_old i t _) (.inr ⟨t, le_rfl, rfl⟩) (.inl rfl)
      (fun v hv ↦ .inr ⟨v, hv.le, rfl⟩)
  have right : JoinedIn (insert hub (old i '' Ici t)) (old i t) hub :=
    arm_right (arm_old i t _) (.inr ⟨t, le_rfl, rfl⟩) (.inl rfl)
      (fun v hv ↦ .inr ⟨v, hv.le, rfl⟩)
  by_cases hi : circle n = i
  · have hn : circle (n + 1) ≠ i := hi ▸ (separate n).symm
    rcases lt_or_ge t (visit n).2 with h | h
    · exact remote_of_set n i _ _ left (fun _ hp ↦ (h.not_ge hp).elim)
        (fun he ↦ (hn he).elim)
    exact remote_of_set n i _ _ right (fun _ _ _ hv ↦ (hv.trans_le h).not_ge)
      (fun he ↦ (hn he).elim)
  rcases lt_or_ge (visit (n + 1)).2 t with h | h
  · exact remote_of_set n i _ _ right (fun he ↦ (hi he).elim)
      (fun _ hp ↦ (h.not_ge hp).elim)
  exact remote_of_set n i _ _ left (fun he ↦ (hi he).elim)
    (fun _ _ _ hv ↦ (h.trans_lt hv).not_ge)

theorem remote (n : ℕ) (y : HawaiianEarring) : ∃ i A, Remote n (row.base y) i A := by
  rcases old_cases y with e | ⟨i, t, e⟩ <;> rw [e]
  · exact ⟨0, remote_of_set n 0 _ ∅ (.refl (.inl rfl))
      (fun _ hp ↦ hp.elim) (fun _ hp ↦ hp.elim)⟩
  exact ⟨i, ordinary n i t⟩

end BridgedEarring

end TopologyByExample.LineBridges
