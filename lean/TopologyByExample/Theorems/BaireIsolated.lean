/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.SparseTwin021
import Mathlib.Tactic.TypeStar

/-!
# Isolated points in locally countable T_D spaces

A non-isolated singleton is nowhere dense. An open set without isolated points is
therefore locally meagre, hence meagre by the Banach category theorem. In a Baire
space the isolated points are consequently dense, and their singletons give π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a T_D space every non-isolated singleton is nowhere dense. -/
theorem TDSpace.isNowhereDense_singleton [TDSpace X] {x : X} (h : ¬ IsOpen ({x} : Set X)) :
    IsNowhereDense ({x} : Set X) := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro y hy
  have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (interior_subset hy)
  have hx := hxy.mem_open isOpen_interior hy
  obtain ⟨U, Z, hU, hZ, he⟩ := TDSpace.isLocallyClosed_singleton x
  have hxU : x ∈ U := (show x ∈ U ∩ Z from he ▸ mem_singleton x).1
  have hs : closure ({x} : Set X) ⊆ Z :=
    closure_minimal (he.symm ▸ inter_subset_right) hZ
  have he' : U ∩ interior (closure ({x} : Set X)) = {x} :=
    Subset.antisymm ((inter_subset_inter_right U (interior_subset.trans hs)).trans he.ge)
      (singleton_subset_iff.mpr ⟨hxU, hx⟩)
  exact h (he' ▸ hU.inter isOpen_interior)

/-- In a locally countable T_D space every open set missing the isolated points is meagre. -/
theorem TDSpace.isMeagre_of_no_isolated [TDSpace X] [LocallyCountableSpace X]
    {U : Set X} (ho : IsOpen U) (h : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) : IsMeagre U := by
  let S := {V : Set X | IsOpen V ∧ V.Countable ∧ V ⊆ U}
  have hm : IsMeagre (⋃₀ S) := by
    refine isMeagre_sUnion_open S (fun _ hv ↦ hv.1) ?_
    intro V hv
    rw [← biUnion_of_singleton V]
    exact isMeagre_biUnion hv.2.1 fun x hx ↦
      (TDSpace.isNowhereDense_singleton (h x (hv.2.2 hx))).isMeagre
  apply hm.mono
  intro x hx
  obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
  exact mem_sUnion.mpr ⟨U ∩ interior s, ⟨ho.inter isOpen_interior,
    hc.mono (inter_subset_right.trans interior_subset), inter_subset_left⟩,
    hx, mem_interior_iff_mem_nhds.mpr hs⟩

/-- A locally countable T_D space of second category has an isolated point. -/
theorem TDSpace.isolated_of_secondCategory_locallyCountable [TDSpace X] [LocallyCountableSpace X]
    (h : ¬ IsMeagre (univ : Set X)) : HasIsolatedPoint X := by
  by_contra hn
  exact h (TDSpace.isMeagre_of_no_isolated isOpen_univ fun x _ hx ↦ hn ⟨x, hx⟩)

variable [TDSpace X] [LocallyCountableSpace X] [BaireSpace X]

/-- In a locally countable Baire T_D space the isolated points are dense. -/
theorem TDSpace.dense_isolated_of_baire_locallyCountable :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  by_contra h
  exact not_isMeagre_of_isOpen ho hn
    (TDSpace.isMeagre_of_no_isolated ho fun x hx hi ↦ h ⟨x, hx, hi⟩)

/-- A nonempty locally countable Baire T_D space has an isolated point. -/
theorem TDSpace.isolated_of_baire_locallyCountable [Nonempty X] : HasIsolatedPoint X :=
  ⟨TDSpace.dense_isolated_of_baire_locallyCountable.nonempty⟩

/-- Isolated singletons inside a countable neighbourhood form a countable local π-base. -/
theorem CountablePiCharacter.of_td_baire_locallyCountable : CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
  let D := {y ∈ s | IsOpen ({y} : Set X)}
  refine ⟨_, ⟨?_, ?_⟩, (hc.mono (show D ⊆ s from sep_subset _ _)).image
    (fun y ↦ ({y} : Set X))⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact ⟨hy.2, singleton_nonempty y⟩
  · intro U ho hx
    obtain ⟨y, ⟨hy, hys⟩, hi⟩ :=
      TDSpace.dense_isolated_of_baire_locallyCountable.inter_open_nonempty _
        (ho.inter isOpen_interior) ⟨x, hx, mem_interior_iff_mem_nhds.mpr hs⟩
    exact ⟨_, mem_image_of_mem _ (show y ∈ D from ⟨interior_subset hys, hi⟩),
      singleton_subset_iff.mpr hy⟩

/-- The countable chain condition makes the π-base of isolated singletons countable. -/
theorem CountablePiWeight.of_td_baire_locallyCountable_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablePiWeight X := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have hd : Dense D := TDSpace.dense_isolated_of_baire_locallyCountable
  have hc : D.Countable := by
    refine MapsTo.countable_of_injOn (mapsTo_image _ D) singleton_injective.injOn (hccc _ ?_ ?_)
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨hx, singleton_nonempty x⟩
    · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
      exact disjoint_singleton.mpr fun h ↦ hne (congrArg _ h)
  refine of_isolated hc fun U ho hn ↦ ?_
  obtain ⟨x, hx, hi⟩ := hd.inter_open_nonempty U ho hn
  exact ⟨x, hi, hx, hi⟩

end TopologyByExample
