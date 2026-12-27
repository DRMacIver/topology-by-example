/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import Mathlib.Topology.Connected.PathConnected
import TopologyByExample.Theorems.LeafBundle004

/-!
# Path components of infinite Toronto spaces

Either all paths are constant, or every subspace of full cardinality
is path connected. In the T₁ case with a nonconstant path this applies
in particular to each nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

/-- A full subset of a path connected Toronto space is path connected. -/
theorem isPathConnected_of_card [PathConnectedSpace X] {S : Set X} (h : #X ≤ #S) :
    IsPathConnected S := by
  obtain ⟨e⟩ := out S (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))
  exact isPathConnected_iff_pathConnectedSpace.mpr e.pathConnectedSpace

variable [Infinite X]

private theorem no_singleton_component {a b : X} (hne : a ≠ b) (hab : Joined a b) :
    ∀ x : X, ∃ y ≠ x, Joined x y := by
  let S := {x : X | ∃ y ≠ x, Joined x y}
  have hc : #↥(Sᶜ : Set X) < #X := by
    by_contra! h
    obtain ⟨e⟩ := out Sᶜ (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))
    exact (e a).property ⟨e b, fun he ↦ hne (e.injective (Subtype.ext he.symm)),
      (hab.map e.continuous).map continuous_subtypeVal⟩
  have hs : #S = #X := by simpa using mk_compl_of_infinite _ hc
  obtain ⟨e⟩ := out S (Cardinal.eq.mp hs.symm)
  intro x
  obtain ⟨y, hy, ⟨p⟩⟩ := (e x).property
  have hym : y ∈ S := ⟨e x, hy.symm, (Joined.symm ⟨p⟩)⟩
  have hxy : JoinedIn S (e x).val y := by
    refine ⟨p, fun t ↦ ?_⟩
    by_cases ht : p t = (e x).val
    · exact ht.symm ▸ (e x).property
    refine ⟨e x, Ne.symm ht, Joined.symm ?_⟩
    simpa only [Path.extend_zero, Path.extend_extends'] using
      (show Joined (p.extend 0) (p.extend t) from ⟨p.truncateOfLE t.property.1⟩)
  refine ⟨e.symm ⟨y, hym⟩, fun he ↦ hy ?_, ?_⟩
  · exact congrArg Subtype.val ((e.symm_apply_eq.mp he))
  · simpa using (hxy.joined_subtype.map e.symm.continuous)

/-- Two distinct points joined by a path force path connectedness. -/
theorem pathConnected_of_joined {a b : X} (hne : a ≠ b) (hab : Joined a b) :
    PathConnectedSpace X := by
  have hcomp (x : X) : #↥((pathComponent x)ᶜ : Set X) < #X := by
    by_contra! h
    let S := insert x ((pathComponent x)ᶜ)
    have hs := h.trans (mk_le_mk_of_subset (subset_insert x _))
    obtain ⟨e⟩ := out S (Cardinal.eq.mp (le_antisymm hs (mk_set_le _)))
    let z : S := ⟨x, mem_insert _ _⟩
    obtain ⟨y, hy, hzy⟩ := no_singleton_component hne hab (e.symm z)
    have hx : Joined z (e y) := by simpa using hzy.map e.continuous
    have he : (e y).val = x :=
      (e y).property.resolve_right fun hn ↦ hn (hx.map continuous_subtypeVal)
    exact hy (e.eq_symm_apply.mpr (Subtype.ext he))
  refine ⟨inferInstance, fun x y ↦ ?_⟩
  have hc : #(pathComponent x) = #X := by simpa using mk_compl_of_infinite _ (hcomp x)
  by_contra hn
  have hs : pathComponent x ⊆ (pathComponent y)ᶜ :=
    fun _ hx hy ↦ hn (Joined.trans hx (Joined.symm hy))
  exact (hcomp y).not_ge (hc.ge.trans (mk_le_mk_of_subset hs))

variable [PathConnectedSpace X] [T1Space X]

/-- A nonempty open set in an infinite T₁ path connected Toronto space
has small complement. -/
theorem small_compl_of_isOpen {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) :
    #↥(Uᶜ : Set X) < #X := by
  refine TorontoBeta.small_closed ?_ hu.isClosed_compl (compl_ne_univ.mpr hn)
  rintro ⟨x, hx⟩
  have h : IsClopen ({x} : Set X) := ⟨isClosed_singleton, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (show y ∈ ({x} : Set X) by rw [h.eq_univ (singleton_nonempty _)]; trivial)

/-- Every nonempty open set is path connected. -/
theorem isPathConnected_of_isOpen {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) :
    IsPathConnected U := by
  apply isPathConnected_of_card
  simpa using (mk_compl_of_infinite _ (small_compl_of_isOpen hu hn)).ge

end TopologyByExample.TorontoSpace
