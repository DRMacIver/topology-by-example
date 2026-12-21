/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Open expansions with empty intersection

Every point of one of the given closed sets belongs to a unique member of
the cover by complements of the unions of the other sets. Shrinking this
cover therefore preserves the inclusion of each closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Escape

/-- In dimension at most d, any d + 2 pairwise disjoint closed sets have
open expansions with empty intersection. -/
theorem expand {X : Type*} [TopologicalSpace X] {d : ℕ} (hd : CoveringDimLe X d)
    (F : Fin (d + 2) → Set X) (hc : ∀ j, IsClosed (F j))
    (hp : Pairwise (fun i j ↦ Disjoint (F i) (F j))) :
    ∃ U : Fin (d + 2) → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      ∀ x, ¬ ∀ i, x ∈ U i := by
  let V (i : Fin (d + 2)) := ⋂ j ∈ ({i}ᶜ : Set (Fin (d + 2))), (F j)ᶜ
  have ho (i) : IsOpen (V i) :=
    (toFinite _).isOpen_biInter fun j _ ↦ (hc j).isOpen_compl
  have hv : (⋃ i, V i) = univ := by
    apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : ∃ i, x ∈ F i
    · obtain ⟨i, hi⟩ := hx
      exact ⟨i, mem_iInter₂.mpr fun j hj hj' ↦ disjoint_left.mp (hp hj) hj' hi⟩
    exact ⟨0, mem_iInter₂.mpr fun j _ hj ↦ hx ⟨j, hj⟩⟩
  obtain ⟨U, hu, hs, hcov, hord⟩ := hd _ V ho hv
  refine ⟨U, hu, ?_, ?_⟩
  · intro i x hx
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hcov x
    have he : i = j := by
      by_contra hne
      exact mem_iInter₂.mp (hs j hj) i hne hx
    exact he.symm ▸ hj
  · intro x hx
    have he : {i | x ∈ U i} = univ := eq_univ_of_forall hx
    have h := hord x
    rw [he, ncard_univ, Nat.card_fin] at h
    omega

end TopologyByExample.Escape
