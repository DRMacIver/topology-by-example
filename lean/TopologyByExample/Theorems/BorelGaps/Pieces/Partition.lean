/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Pieces.Regions
import TopologyByExample.Theorems.ConnectedCuts.ClopenPartition

/-!
# A countable partition away from the residue

Pass to a countable subfamily of the clopen regions, then delete
the earlier sets from each one. Label the residue separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} {p : X → (ℕ → Bool)} {I : Bool → Set (Set X)}

/-- The complement of the residue is a disjoint union of countably many
clopens on each of which all restrictions are generated. -/
theorem residue_partition [Countable X] (ho : ∀ i, orth (I i) = I (!i)) :
    ∃ U : ℕ → Set (ℕ → Bool), (∀ n, IsClopen (U n) ∧ GeneratedOn p I (U n)) ∧
      Pairwise (Disjoint on U) ∧ ⋃ n, U n = (residue p I)ᶜ := by
  let S := {V | IsClopen V ∧ GeneratedOn p I V}
  obtain ⟨T, ht, hs, he⟩ := isOpen_sUnion_countable S fun _ hv ↦ hv.1.isOpen
  obtain ⟨W, hw⟩ := (ht.insert ∅).exists_eq_range (insert_nonempty _ _)
  have h (n) : W n ∈ S := by
    have hm : W n ∈ insert ∅ T := hw.symm ▸ mem_range_self n
    rcases mem_insert_iff.mp hm with hn | hn
    · rw [hn]
      exact ⟨isClopen_empty, generatedOn_of_finite ho (by rw [preimage_empty]; exact finite_empty)⟩
    exact hs hn
  refine ⟨disjointed W, fun n ↦ ⟨ConnectedCuts.disjointed_clopen (fun k ↦ (h k).1) n,
    GeneratedOn.mono (h n).2 (disjointed_subset W n)⟩, disjoint_disjointed W, ?_⟩
  change ⋃ n, disjointed W n = (⋃₀ S)ᶜᶜ
  rw [iUnion_disjointed, ← sUnion_range, ← hw, sUnion_insert, empty_union, he, compl_compl]

/-- Label the residual cell by none and each other cell by its index. -/
theorem label_partition {T : Type} {U : ℕ → Set T} {F : Set T}
    (hd : Pairwise (Disjoint on U)) (he : ⋃ n, U n = Fᶜ) :
    ∃ g : T → Option ℕ, (∀ z, g z = none ↔ z ∈ F) ∧
      ∀ n z, g z = some n ↔ z ∈ U n := by
  have h (z : T) : ∃ j : Option ℕ, (j = none ↔ z ∈ F) ∧ ∀ n, j = some n ↔ z ∈ U n := by
    by_cases hz : z ∈ F
    · refine ⟨none, iff_of_true rfl hz, fun n ↦ iff_of_false (by nofun) ?_⟩
      exact fun hn ↦ (show z ∈ Fᶜ from he ▸ mem_iUnion.mpr ⟨n, hn⟩) hz
    obtain ⟨m, hm⟩ := mem_iUnion.mp (show z ∈ ⋃ n, U n from he.symm ▸ hz)
    refine ⟨some m, iff_of_false (by nofun) hz, fun n ↦ ?_⟩
    rw [Option.some.injEq]
    exact ⟨fun e ↦ e ▸ hm, fun hn ↦ by_contra fun ne ↦ disjoint_left.mp (hd ne) hm hn⟩
  choose g hg hi using h
  exact ⟨g, hg, fun n z ↦ hi z n⟩

end TopologyByExample.Alpha.Transversal.Separation
