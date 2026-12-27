/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Incomparability

/-!
# Markers encoding the colours of an outer base

Each marker is a nonempty closed set with regular open complement. Within
a patch the markers for different colours are incomparable, so their deletion
from a set containing the entire patch records one colour.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] {Y : Set X}

/-- A nonempty regular open set meeting the target subspace. -/
abbrev Patch (Y : Set X) := {V // Region V ∧ (V ∩ Y).Nonempty}

/-- A family of closed markers within every patch. -/
structure Markers (Y : Set X) (I : Type) where
  /-- Marker removed to record one colour. -/
  hole : Patch Y → I → Set X
  /-- Each marker lies inside its patch. -/
  inside : ∀ P i, hole P i ⊆ P.val
  /-- No marker is empty. -/
  nonempty : ∀ P i, (hole P i).Nonempty
  /-- Removing a marker preserves regular openness. -/
  regular : ∀ P i, IsRegularOpen (hole P i)ᶜ
  /-- Inclusion of two markers in the same patch forces equal colours. -/
  same : ∀ P i j, hole P i ⊆ hole P j → i = j

/-- There are enough markers if each patch has at least as many regular opens
as there are colours. -/
theorem exists_markers [RegularSpace X] [T1Space X] (hi : ℵ₀ ≤ #I)
    (h : ∀ U, IsRegularOpen U → (U ∩ Y).Nonempty → #I ≤ rho U) :
    Nonempty (Markers Y I) := by
  have step (P : Patch Y) : ∃ f : I → Set X,
      (∀ i, Region (f i) ∧ closure (f i) ⊆ P.val) ∧ ∀ i j, f i ⊆ f j → i = j := by
    obtain ⟨x, hx, hy⟩ := P.property.2
    obtain ⟨V, hv, hvx, hs⟩ := regular_inside P.property.1.1.isOpen hx
    obtain ⟨f, hf, he⟩ := antichain_in hv I hi (h V hv ⟨x, hvx, hy⟩)
    exact ⟨f, fun i ↦ ⟨(hf i).1, (closure_mono (hf i).2).trans hs⟩, he⟩
  choose f hf he using step
  refine ⟨fun P i ↦ closure (f P i), fun P i ↦ (hf P i).2,
    fun P i ↦ (hf P i).1.2.mono subset_closure, fun P i ↦ ?_, fun P i j hij ↦ ?_⟩
  · rw [Set.compl_eq_univ_sdiff]
    exact regular_sdiff isRegularOpen_univ (hf P i).1.1.isOpen
  · exact he P i j (regular_le_of_closure (hf P i).1.1.isOpen
      (hf P j).1.1 (subset_closure.trans hij))

namespace Markers

variable (M : Markers Y I) {P : Patch Y} {i j : I} {A B : Set X}

theorem color_eq (hb : P.val ⊆ A)
    (h : A \ M.hole P i ⊆ B \ M.hole P j) : i = j := by
  refine (M.same P j i ?_).symm
  intro x hx
  by_contra hn
  exact (h ⟨hb (M.inside P _ hx), hn⟩).2 hx

theorem remove_iff (hb : P.val ⊆ B) :
    A \ M.hole P i ⊆ B \ M.hole P i ↔ A ⊆ B := by
  refine ⟨fun h x hx ↦ ?_, fun h ↦ sdiff_subset_sdiff_left h⟩
  by_cases hm : x ∈ M.hole P i
  · exact hb (M.inside _ _ hm)
  · exact (h ⟨hx, hm⟩).1

end Markers

end TopologyByExample.NoetherianBase
