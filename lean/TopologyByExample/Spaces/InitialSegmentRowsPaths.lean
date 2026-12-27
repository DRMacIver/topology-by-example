/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialSegmentRowsCompact
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.Connectedness
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Paths and compact subsets in the space of initial segments

The map to the row index is continuous for the cofinite topology.
No path can project to more than one index. Every compact subset has
finite intersection with each row, a condition inherited by subsets
and sufficient for compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.InitialSegmentRows

/-- Each path is confined to a single row. -/
theorem joined_row {x y : Space} (hj : Joined x y) : x.row = y.row := by
  let p : Space → _root_.CofiniteTopology ℕ := fun z ↦ .of z.row
  have h : Continuous p := by
    rw [continuous_def]
    intro U hu
    refine ⟨fun _ _ _ _ h ↦ h, fun hn ↦ ?_⟩
    have he : U.Nonempty := by
      obtain ⟨z, hz⟩ := hn
      exact ⟨p z, hz⟩
    have hf := (_root_.CofiniteTopology.isOpen_iff.mp hu he).preimage
      (_root_.CofiniteTopology.of : ℕ ≃ _).injective.injOn
    obtain ⟨n, h⟩ := hf.bddAbove
    refine ⟨n+1, fun i hi j ↦ ?_⟩
    exact not_not.mp fun h' ↦ Nat.not_lt_of_ge (h (show i ∈ _ from h')) hi
  exact _root_.CofiniteTopology.of.injective (hj.map h).eq_of_countable

/-- No path joins points of distinct rows. -/
theorem not_pathConnected : ¬ PathPreconnectedSpace Space :=
  fun h ↦ Nat.zero_ne_one (joined_row (h.joined ⟨0, 0⟩ ⟨1, 0⟩))

/-- Any subset of a compact set in this space is compact. -/
theorem compact_subset {K S : Set Space} (hk : IsCompact K) (hs : S ⊆ K) :
    IsCompact S := by
  classical
  rcases S.eq_empty_or_nonempty with rfl | ⟨s, hs'⟩
  · exact isCompact_empty
  have hr (i : ℕ) : (S ∩ {z : Space | z.row = i}).Finite := by
    obtain ⟨V, ⟨m, rfl⟩, hv⟩ := (cut_legal i).2.2.2 K hk
    refine ((finite_Iio m).image (Space.mk i)).subset ?_
    rintro ⟨j, k⟩ ⟨hx, he⟩
    change j = i at he
    subst j
    exact ⟨k, hv (hs hx) rfl, rfl⟩
  refine isCompact_of_finite_subcover fun {ι} U ho hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hs')
  obtain ⟨n, hn⟩ := (ho i).2 ⟨s, hi⟩
  have hf : (S \ U i).Finite := by
    refine ((finite_Iio n).biUnion (fun j _ ↦ hr j)).subset ?_
    rintro z ⟨hz, h⟩
    exact mem_iUnion₂.mpr ⟨z.row, lt_of_not_ge (fun h' ↦ h (hn _ h' z.col)), hz, rfl⟩
  obtain ⟨t, ht⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun z hz ↦ ?_⟩
  by_cases he : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, he⟩
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (ht ⟨hz, he⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, he⟩

/-- In particular the intersection of compact saturated sets is compact. -/
theorem coherent : CoherentSpace Space :=
  ⟨fun _ _ hk _ _ _ ↦ compact_subset hk inter_subset_left⟩

end TopologyByExample.InitialSegmentRows
