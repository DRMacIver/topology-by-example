/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Sets
import Mathlib.Order.WellFoundedSet
import Mathlib.Tactic.TypeStar

/-!
# Greedy choices on the face poset

A nonempty face of dimension at most `n` has at most `2^(n+1)`
predecessors. If each predecessor rules out at most one choice,
we can avoid all forbidden choices by induction over the faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.HyperspaceDimension


/-- Nonempty sets of at most `n+1` indices. -/
abbrev Face (m n : ℕ) :=
  {s : Finset (Fin m) // s.Nonempty ∧ s.card ≤ n + 1}

/-- One more choice than the bound on the number of predecessors. -/
abbrev Options (n : ℕ) := Fin (2 ^ (n + 1) + 1)

variable {m n : ℕ}

theorem predecessors_small (s : Face m n) (f : Iio s → Options n) : ¬ Surjective f := by
  classical
  let _ := Fintype.ofFinite (Iio s)
  let e (t : Iio s) : ↥s.val.powerset :=
    ⟨t.val.val, Finset.mem_powerset.mpr (show t.val.val ⊆ s.val from t.property.le)⟩
  have hi : Injective e := by
    intro i j he
    have h := congrArg Subtype.val he
    exact Subtype.ext (Subtype.ext h)
  have hc := Fintype.card_le_of_injective e hi
  rw [Fintype.card_coe, Finset.card_powerset] at hc
  have h : Fintype.card (Iio s) < Fintype.card (Options n) := by
    rw [Fintype.card_fin]
    exact Nat.lt_succ_of_le (hc.trans (Nat.pow_le_pow_right (by decide) s.property.2))
  exact fun hs ↦ h.not_ge (Fintype.card_le_of_surjective f hs)

private theorem fresh (s : Face m n) (R : Iio s → Options n → Prop)
    (h : ∀ t i j, R t i → R t j → i = j) : ∃ i, ∀ t, ¬ R t i := by
  classical
  have ex (t) : ∃ i, ∀ j, R t j → j = i := by
    by_cases ht : ∃ i, R t i
    · obtain ⟨i, hi⟩ := ht
      exact ⟨i, fun j hj ↦ h t j i hj hi⟩
    · exact ⟨0, fun j hj ↦ (ht ⟨j, hj⟩).elim⟩
  choose f hf using ex
  by_contra! hn
  have hs : Surjective f := by
    intro i
    obtain ⟨t, ht⟩ := hn i
    exact ⟨t, (hf t i ht).symm⟩
  exact predecessors_small s f hs

/-- In a family of lists of sets assume every set on one list meets at
most one set on any other list. Select a set from each list so that
sets selected on comparable faces are disjoint. -/
theorem greedy {X : Type*} (B : Face m n → Options n → Set X)
    (h : ∀ s t i j k, (B s i ∩ B t j).Nonempty → (B s i ∩ B t k).Nonempty → j = k) :
    ∃ p : Face m n → Options n, ∀ s t, s < t → Disjoint (B s (p s)) (B t (p t)) := by
  classical
  have step (s : Face m n) (old : ∀ t, t < s → Options n) :
      ∃ i, ∀ t : Iio s, ¬ (B t.val (old t.val t.property) ∩ B s i).Nonempty :=
    fresh s _ fun t ↦ h t.val s _
  let next (s : Face m n) (old : ∀ t, t < s → Options n) := (step s old).choose
  let p : Face m n → Options n := wellFounded_lt.fix next
  refine ⟨p, fun s t hst ↦ ?_⟩
  have he : p t = (step t (fun i _ ↦ p i)).choose := wellFounded_lt.fix_eq next t
  rw [he]
  exact disjoint_left.mpr fun x hx hy ↦
    (step t (fun i _ ↦ p i)).choose_spec ⟨s, hst⟩ ⟨x, hx, hy⟩

end TopologyByExample.HyperspaceDimension
