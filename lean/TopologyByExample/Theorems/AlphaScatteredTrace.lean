/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScatteredLayers
public import TopologyByExample.Theorems.AlphaWeakRankCover
public import TopologyByExample.Theorems.AlphaWeakRankBound
import all TopologyByExample.Theorems.CoverGames

/-!
# Covering properties along closed initial segments

Each step from a countable derivative to a countable closed set uses
only the corresponding bound on its isolated points. The closed
segments of a weakly σ-discrete decomposition suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RadialMore.Weak

open CoverGames CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [Weak X] [T1Space X]
  [WeaklySigmaDiscreteSpace X]

/-- The k-Menger test for weakly σ-discrete spaces. -/
theorem countable_layers_of_k_menger (h : Wins .compact .fin .sequence X) : Countable X := by
  refine WeaklySigmaDiscreteSpace.countable_of_derivative fun S hs hd ↦
    countable_of_compact_traces h hs fun K hk ↦ ?_
  exact countable_trace hs isOpen_univ (compact_below hk (subset_univ _))
    (hd.mono inter_subset_left)

/-- Countably many relatively compact sets suffice. -/
theorem countable_layers_of_sigma [SigmaRelative X] : Countable X := by
  obtain ⟨V, he, hv⟩ := SigmaRelative.out (X := X)
  have hw (n : ℕ) : WayBelowOpen (V n) univ := by
    refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
    rcases U.eq_empty_or_nonempty with rfl | hn
    · exact ⟨∅, Subset.rfl, finite_empty, (subset_univ _).trans hc⟩
    refine hv n U ⟨hn, ho, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (hc (mem_univ x))
    exact ⟨A, ha, singleton_subset_iff.mpr hx⟩
  apply WeaklySigmaDiscreteSpace.countable_of_derivative
  intro S hs hd
  have hc := countable_iUnion fun n ↦
    countable_trace hs isOpen_univ (hw n) (hd.mono inter_subset_left)
  rwa [← inter_iUnion, he, inter_univ] at hc

/-- Under a large bounding number, it suffices to count the closed
discrete sets. -/
theorem countable_layers_of_extent
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hb : ¬ boundingNumber = aleph 1) : Countable X := by
  apply WeaklySigmaDiscreteSpace.countable_of_derivative
  intro S hs hd
  obtain ⟨f, hf⟩ := countable_isolated_bounds he hs
  have := (hd.mono (inter_subset_left (t := (univ : Set X)))).to_subtype
  have hc := countable_coe_iff.mp (countable_of_countable_bounds hb f hf)
  exact (hc.union hd).mono fun x hx ↦
    or_iff_not_imp_right.mpr fun hn ↦ ⟨⟨hx, mem_univ x⟩, hn⟩

end TopologyByExample.RadialMore.Weak
