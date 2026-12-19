/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSelectionRegions
public import TopologyByExample.Theorems.PiBases

/-!
# Countable π-weight from minimal open regions

In semi-Hausdorff or semiregular R₀ spaces, the open regions obtained from
the strong Choquet game and Rothberger property are minimal nonempty open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountablePiWeight

variable {X : Type*} [TopologicalSpace X]

/-- Minimal nonempty open sets forming a π-base are countable under the
countable chain condition. -/
theorem of_minimal_regions
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ∀ O : Set X, IsOpen O → O.Nonempty → ∃ W ⊆ O, IsOpen W ∧ W.Nonempty ∧
      ∀ U : Set X, IsOpen U → (W ∩ U).Nonempty → W ⊆ U) : CountablePiWeight X := by
  let B := {W : Set X | IsOpen W ∧ W.Nonempty ∧
    ∀ U : Set X, IsOpen U → (W ∩ U).Nonempty → W ⊆ U}
  have hb (U) (hu : U ∈ B) : IsOpen U ∧ U.Nonempty := ⟨hu.1, hu.2.1⟩
  refine ⟨B, ⟨hb, fun O ho hn ↦ ?_⟩, hccc B hb ?_⟩
  · obtain ⟨W, hs, hw⟩ := h O ho hn
    exact ⟨W, hw, hs⟩
  intro U hu W hw hne
  exact disjoint_left.mpr fun x hx hy ↦ hne (Subset.antisymm
    (hu.2.2 W hw.1 ⟨x, hx, hy⟩) (hw.2.2 U hu.1 ⟨x, hy, hx⟩))

variable [StronglyChoquetSpace X]

/-- A semi-Hausdorff strongly Choquet Rothberger space satisfying the countable
chain condition has a countable π-base of open singletons. -/
theorem of_choquet_semiHausdorff [SemiHausdorffSpace X]
    (hw : CoverGames.Wins .point .one .sequence X)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablePiWeight X := by
  refine of_minimal_regions hccc fun O ho hn ↦ ?_
  obtain ⟨W, x, hs, hwo, hwn, h⟩ := SatE.exists_region_of_choquet_rothberger hw ho hn
  refine ⟨W, hs, hwo, hwn, ?_⟩
  rw [SatE.singleton_of_region hwn h]
  rintro U _ ⟨_, rfl, hu⟩
  exact singleton_subset_iff.mpr hu

/-- A semiregular R₀ strongly Choquet Rothberger space satisfying the countable
chain condition has a countable π-base. -/
theorem of_choquet_semiregular [SemiregularSpace X] [R0Space X]
    (hw : CoverGames.Wins .point .one .sequence X)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablePiWeight X := by
  refine of_minimal_regions hccc fun O ho hn ↦ ?_
  obtain ⟨W, x, hs, hwo, hwn, h⟩ := SatE.exists_region_of_choquet_rothberger hw ho hn
  have hspec (y : X) (hy : y ∈ W) : y ⤳ x := by
    refine specializes_iff_forall_open.mpr fun U hu hx ↦ ?_
    obtain ⟨V, hv, hxv, hvu⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact hvu (h V hv hxv hy)
  refine ⟨W, hs, hwo, hwn, ?_⟩
  rintro U hu ⟨y, hy, hyu⟩ z hz
  exact (hspec z hz).mem_open hu ((hspec y hy).inseparable.specializes'.mem_open hu hyu)

end TopologyByExample.CountablePiWeight
