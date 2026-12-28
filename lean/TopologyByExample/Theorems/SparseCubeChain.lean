/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeDecide
public import TopologyByExample.Spaces.OmegaOne

/-!
# Building a chain of countable sets of coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace ChainBounds

variable {P : Type*} {D : Type} [Preorder P]

/-- A condition and a countable set of coordinates. -/
abbrev Entry (P : Type*) (D : Type) := P × {T : Set D // T.Countable}

/-- All the coordinates already used at earlier stages. -/
def earlier {a : OmegaOne} (t : Iio a → Entry P D) := ⋃ i, (t i).2.val

omit [Preorder P] in
private theorem earlier_countable {a : OmegaOne} (t : Iio a → Entry P D) :
    (earlier t).Countable := by
  have := (OmegaOne.countable_Iio a).to_subtype
  exact countable_iUnion fun i ↦ (t i).2.property

/-- At each countable stage add a condition securing a property for the
coordinates considered so far, and record its new coordinates. -/
theorem recursion (h : ChainBounds P) (R : Set D → Entry P D → Prop)
    (step : ∀ p : P, ∀ S : Set D, S.Countable → ∃ u, p ≤ u.1 ∧ R S u) :
    ∃ f : OmegaOne → Entry P D, Monotone (fun a ↦ (f a).1) ∧
      ∀ a, R (⋃ i : Iio a, (f i.val).2.val) (f a) := by
  classical
  obtain ⟨p, _⟩ := h ∅ countable_empty (by simp)
  have advance (a : OmegaOne) (t : Iio a → Entry P D) :
      ∃ u, R (earlier t) u ∧
        (Monotone (fun i ↦ (t i).1) → ∀ i, (t i).1 ≤ u.1) := by
    by_cases ht : Monotone (fun i ↦ (t i).1)
    · have := (OmegaOne.countable_Iio a).to_subtype
      obtain ⟨b, hb⟩ := h _ (countable_range _) ht.isChain_range
      obtain ⟨u, hu, hr⟩ := step b _ (earlier_countable t)
      exact ⟨u, hr, fun _ i ↦ (hb (mem_range_self i)).trans hu⟩
    obtain ⟨u, _, hr⟩ := step p _ (earlier_countable t)
    exact ⟨u, hr, fun hm ↦ (ht hm).elim⟩
  choose g hg hu using advance
  let f : OmegaOne → Entry P D := WellFoundedLT.fix fun a t ↦ g a (fun i ↦ t i i.property)
  have eq (a) : f a = g a (fun i ↦ f i.val) := by
    unfold f
    rw [WellFoundedLT.fix_eq]
  refine ⟨f, ?_, fun a ↦ ?_⟩
  · have mono (a : OmegaOne) : ∀ b < a, (f b).1 ≤ (f a).1 := by
      induction a using WellFoundedLT.induction with
      | ind a ih =>
        intro b hb
        rw [eq a]
        refine hu a (fun i ↦ f i.val) ?_ ⟨b, hb⟩
        intro i j hij
        rcases lt_or_eq_of_le hij with he | rfl
        · exact ih j j.property i he
        exact le_rfl
    intro a b hab
    exact (lt_or_eq_of_le hab).elim (mono b a) (fun he ↦ he ▸ le_rfl)
  rw [eq a]
  exact hg a (fun i ↦ f i.val)

end ChainBounds

end TopologyByExample.SparseCube
