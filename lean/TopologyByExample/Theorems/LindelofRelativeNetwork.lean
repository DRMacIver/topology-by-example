/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofRelativePowers
public import TopologyByExample.Theorems.LindelofDeleted
import all TopologyByExample.Theorems.CoverGames

/-!
# Networks from relative compactness and separation

Finite covering of a relative piece replaces compactness in
the usual network construction from a separating family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoverGames.SigmaRelative

open Cardinals

variable {X : Type*} [TopologicalSpace X] [SigmaRelative X]

/-- Finite intersections of a separating family, traced on a countable
cover by relative pieces, form a network. -/
theorem exists_network {S : Set (Set X)}
    (hs : ∀ x y : X, x ≠ y → ∃ U ∈ S, x ∈ U ∧ y ∉ closure U) :
    ∃ N : Set (Set X), N.Countable ∧ IsNetwork
      ((fun p : Set X × Set (Set X) ↦ p.1 ∩ ⋂₀ p.2) ''
        (N ×ˢ {F : Set (Set X) | F.Finite ∧ F ⊆ S})) := by
  classical
  obtain ⟨s, he, hc⟩ := SigmaRelative.out (X := X)
  refine ⟨_, countable_range s, fun x U ho hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x)
  let W := {V : Set X | ∃ T ∈ S, x ∈ T ∧ V = (closure T)ᶜ}
  have hw : Legal .point (insert U W) := by
    refine ⟨⟨U, mem_insert _ _⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro V (rfl | ⟨T, _, _, rfl⟩)
      · exact ho
      exact isClosed_closure.isOpen_compl
    rintro _ ⟨y, rfl⟩
    by_cases h : x = y
    · exact ⟨U, mem_insert _ _, singleton_subset_iff.mpr (h ▸ hx)⟩
    obtain ⟨T, ht, hxt, hyt⟩ := hs x y h
    exact ⟨(closure T)ᶜ, .inr ⟨T, ht, hxt, rfl⟩, singleton_subset_iff.mpr hyt⟩
  obtain ⟨D, hd, hf, hu⟩ := hc n _ hw
  choose! g hg h₁ h₂ using fun V (hV : V ∈ D ∩ W) ↦ hV.2
  let F := g '' (D ∩ W)
  have hfs : F ⊆ S := image_subset_iff.mpr hg
  have hfx : x ∈ ⋂₀ F := mem_sInter.mpr (forall_mem_image.mpr h₁)
  refine ⟨_, ⟨(s n, F), ⟨mem_range_self _, (hf.inter_of_left W).image _, hfs⟩, rfl⟩,
    ⟨hn, hfx⟩, fun y hy ↦ ?_⟩
  obtain ⟨V, hv, hyv⟩ := hu hy.1
  rcases hd hv with rfl | hm
  · exact hyv
  rw [h₂ V ⟨hv, hm⟩] at hyv
  exact (hyv (subset_closure (mem_sInter.mp hy.2 _ (mem_image_of_mem g ⟨hv, hm⟩)))).elim

/-- In the Hausdorff case Lindelöfness of the deleted square yields
a countable network. -/
theorem network_of_deleted_square [T2Space X] (h : LindelofDeletedSquare X) :
    CountableNetwork X := by
  obtain ⟨S, hs, -, he⟩ := exists_separating_of_lindelof_deleted_square h
  obtain ⟨N, hn, hN⟩ := exists_network he
  exact ⟨⟨_, (hn.prod (countable_ofPred_finite_subset hs)).image _, hN⟩⟩

/-- A Gδ diagonal suffices since the whole square is Lindelöf. -/
theorem network_of_diagonal [T2Space X] (h : IsGδ (diagonal X)) : CountableNetwork X :=
  network_of_deleted_square (lindelof_deleted_square
    (LindelofSquare.of_omega (productive (X := X)).omega) h)

end TopologyByExample.CoverGames.SigmaRelative
