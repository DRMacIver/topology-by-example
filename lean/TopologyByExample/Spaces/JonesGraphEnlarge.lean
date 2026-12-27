/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSafe

/-!
# Enlarging the countable group of transformations

Closure by successive composition and inversion retains countability.
Both directions of each generator are represented by routes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

/-- One step of closure under the two operations. -/
def expand (T : Set Skew) : Set Skew := (T ∪ Skew.symm '' T) ∪ image2 Skew.trans T T

private theorem expand_countable {T : Set Skew} (h : T.Countable) : (expand T).Countable :=
  (h.union (h.image _)).union (h.image2 h _)

theorem countable_group {P : Skew → Prop} {T : Set Skew} (ht : T.Countable)
    (hr : Skew.refl ∈ T) (hp : ∀ g ∈ T, P g) (hs : ∀ g, P g → P g.symm)
    (hc : ∀ g k, P g → P k → P (g.trans k)) :
    ∃ H ⊇ T, H.Countable ∧ ClosedGroup H ∧ ∀ g ∈ H, P g := by
  let A (i : ℕ) := expand^[i] T
  have he (i) : A (i + 1) = expand (A i) := iterate_succ_apply' _ _ _
  have hm : Monotone A := monotone_nat_of_le_succ fun i ↦ by
    rw [he]
    exact fun _ h ↦ Or.inl (Or.inl h)
  have hb : T ⊆ ⋃ i, A i := subset_iUnion A 0
  refine ⟨_, hb, countable_iUnion ?_, ⟨hb hr, ?_, ?_⟩, ?_⟩
  · intro i
    induction i with
    | zero => exact ht
    | succ i ih => rw [he]; exact expand_countable ih
  · intro g k hg hk
    obtain ⟨i, hi⟩ := mem_iUnion.mp hg
    obtain ⟨j, hj⟩ := mem_iUnion.mp hk
    refine mem_iUnion.mpr ⟨max i j + 1, ?_⟩
    rw [he]
    exact Or.inr (mem_image2_of_mem (hm (le_max_left i j) hi) (hm (le_max_right i j) hj))
  · intro g hg
    obtain ⟨i, hi⟩ := mem_iUnion.mp hg
    refine mem_iUnion.mpr ⟨i + 1, ?_⟩
    rw [he]
    exact Or.inl (Or.inr (mem_image_of_mem _ hi))
  intro g hg
  obtain ⟨i, hi⟩ := mem_iUnion.mp hg
  clear hg
  induction i generalizing g with
  | zero => exact hp g hi
  | succ i ih =>
    rw [he] at hi
    rcases hi with (h | ⟨k, h, rfl⟩) | ⟨k, hk, m, hm, rfl⟩
    · exact ih _ h
    · exact hs _ (ih _ h)
    exact hc _ _ (ih _ hk) (ih _ hm)

end

end TopologyByExample.JonesGraph
