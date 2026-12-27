/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics

/-!
# Finite intersections over successive layers

Refined neighbourhoods of finitely many successive layers have to
intersect in any region of uncountable open sets meeting the first
layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

namespace Layers

variable {X : Type} [TopologicalSpace X] {m : ℕ} {D : ℕ → Set X} {W : Set X}

/-- An original open set meeting the next layer and contained up to
countable errors in each of the specified refined neighbourhoods. -/
private theorem reach (hw : IsOpen W) (hn : (D 0 ∩ W).Nonempty)
    (hl : ∀ n, D n ⊆ closure (D (n + 1))) {V : Fin m → Set (CountableDeletion X)}
    (hv : ∀ i, IsOpen (V i)) (hs : ∀ i : Fin m, mk '' D i ⊆ V i) (k : ℕ) (hk : k ≤ m) :
    ∃ O : Set X, IsOpen O ∧ O ⊆ W ∧ (D k ∩ O).Nonempty ∧
      ∀ i : Fin m, i.val < k → (out ⁻¹' O \ V i).Countable := by
  induction k with
  | zero => exact ⟨W, hw, Subset.rfl, hn, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
  | succ k ih =>
    obtain ⟨O, ho, ht, ⟨x, hx, hxo⟩, hc⟩ := ih (Nat.le_of_succ_le hk)
    let i : Fin m := ⟨k, hk⟩
    obtain ⟨P, hp, hxp, hd⟩ := near_open (hv i) (hs i (mem_image_of_mem mk hx))
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hl k hx) _ (ho.inter hp) ⟨hxo, hxp⟩
    refine ⟨O ∩ P, ho.inter hp, inter_subset_left.trans ht, ⟨y, hy', hy⟩, fun j hj ↦ ?_⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hj) with h | h
    · apply (hc j h).mono
      intro z hz
      exact ⟨hz.1.1, hz.2⟩
    have he : j = i := Fin.ext h
    subst j
    apply hd.mono
    intro z hz
    exact ⟨hz.1.2, hz.2⟩

/-- Refined neighbourhoods of the first m layers all meet. -/
theorem hit (hw : IsOpen W) (hn : (D 0 ∩ W).Nonempty)
    (h : ∀ V : Set X, IsOpen V → V ⊆ W → V.Nonempty → ¬V.Countable)
    (hl : ∀ n, D n ⊆ closure (D (n + 1))) {V : Fin m → Set (CountableDeletion X)}
    (hv : ∀ i, IsOpen (V i)) (hs : ∀ i : Fin m, mk '' D i ⊆ V i) :
    ∃ y, ∀ i, y ∈ V i := by
  obtain ⟨O, ho, ht, ⟨x, _, hx⟩, hc⟩ := reach hw hn hl hv hs m le_rfl
  by_contra! he
  apply h O ho ht ⟨x, hx⟩
  apply ((countable_iUnion fun i ↦ hc i i.isLt).image out).mono
  intro y hy
  obtain ⟨i, hi⟩ := he (mk y)
  exact ⟨mk y, mem_iUnion.mpr ⟨i, hy, hi⟩, rfl⟩

end Layers

end TopologyByExample.CountableDeletion
