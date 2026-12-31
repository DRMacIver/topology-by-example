/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowSpine
public import TopologyByExample.Theorems.CoreCube.Tubes
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Closed noncompact sets converging to a point

Every neighbourhood of an active site contains all sufficiently late
rows at that site. In the k-Menger game, use the increasing cover by
spine windows for the next row in each inning. A point on that row
escapes every finite selection. These points converge to the site,
providing a compact set missed by the selections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoreCube.Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Every row is noncompact. -/
theorem not_isCompact_row (r : A.Index) :
    ¬ IsCompact (range (row r : Option ℕ → Space A S T)) := by
  intro h
  obtain ⟨n, hn⟩ := compact_spineWindow r h
  exact spineTail_not_mem r n (hn (mem_range_self _))

private theorem misses_spineTail (r : A.Index) {F : Set (Set (Space A S T))}
    (hs : F ⊆ range (spineWindow r)) (hf : F.Finite) :
    ∃ n, spineTail r n ∉ ⋃₀ F := by
  classical
  choose! f he using fun V (hv : V ∈ F) ↦ show ∃ n, spineWindow r n = V from hs hv
  obtain ⟨n, hn⟩ := (hf.image f).bddAbove
  refine ⟨n, ?_⟩
  rintro ⟨V, hv, hx⟩
  rw [← he V hv] at hx
  exact spineTail_not_mem r n (monotone_spineWindow r (hn (mem_image_of_mem _ hv)) hx)

/-- The windows on each row form a legal k-cover. -/
theorem legal_spineWindows (r : A.Index) :
    CoverGames.Legal .compact (range (spineWindow r : ℕ → Set (Space A S T))) := by
  refine ⟨range_nonempty _, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact open_spineWindow r n
  · rintro _ ⟨n, hn⟩
    exact spineTail_not_mem r n (hn.symm ▸ mem_univ _)
  · intro K hk
    obtain ⟨n, hn⟩ := compact_spineWindow r hk
    exact ⟨_, mem_range_self n, hn⟩

/-- Entire rows converge to an active site. -/
theorem eventually_row_subset {d : A.D} (hd : d ∈ A.active)
    {U : Set (Space A S T)} (hu : U ∈ 𝓝 (base d.val)) :
    ∀ᶠ n in atTop, range (row (d, n)) ⊆ U := by
  obtain ⟨V, hv, ho, hmem⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := has_tail ho d hd hmem
  exact (eventually_ge_atTop n).mono fun j hj ↦ range_subset_iff.mpr fun i ↦ hv (hn j hj i)

/-- At an active site there is no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace (ha : A.active.Nonempty) :
    ¬ WeaklyLocallyCompactSpace (Space A S T) := by
  obtain ⟨d, hd⟩ := ha
  intro h
  obtain ⟨K, hk, hm⟩ := h.exists_compact_mem_nhds (base d.val)
  obtain ⟨n, hn⟩ := (eventually_row_subset hd hm).exists
  exact not_isCompact_row (d, n) (hk.of_isClosed_subset (closed_row _) hn)

/-- No neighbourhood of an active site is way below the whole space. -/
theorem not_coreCompactSpace (ha : A.active.Nonempty) : ¬ CoreCompactSpace (Space A S T) := by
  obtain ⟨d, hd⟩ := ha
  intro h
  obtain ⟨U, hu, hm, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ (base d.val) (mem_univ _)
  obtain ⟨n, hn⟩ := (eventually_row_subset hd (hu.mem_nhds hm)).exists
  let r : A.Index := (d, n)
  obtain ⟨F, hs, hf, hc⟩ := hw.2 (range (spineWindow r)) (legal_spineWindows r).2.1
    (fun x _ ↦ by
      obtain ⟨m, hm⟩ := exists_spineWindow r x
      exact ⟨_, mem_range_self m, hm⟩)
  obtain ⟨m, hmiss⟩ := misses_spineTail r hs hf
  exact hmiss (hc (hn (mem_range_self _)))

/-- Even a single active site excludes the k-Menger property. -/
theorem not_kMenger (ha : A.active.Nonempty) :
    ¬ CoverGames.Wins .compact .fin .sequence (Space A S T) := by
  obtain ⟨d, hd⟩ := ha
  intro h
  let U (n : ℕ) := range (spineWindow (d, n) : ℕ → Set (Space A S T))
  obtain ⟨F, _, hF⟩ := h.out
  obtain ⟨hs, hc⟩ := hF U (fun n ↦ legal_spineWindows (d, n))
  choose f hf using fun n ↦ misses_spineTail (d, n) (hs n).1 (hs n).2
  let x : ℕ → Space A S T := fun n ↦ spineTail (d, n) (f n)
  have hx : Tendsto x atTop (𝓝 (base d.val)) := by
    refine tendsto_def.mpr fun V hv ↦ ?_
    exact (eventually_row_subset hd hv).mono fun n hn ↦ hn (mem_range_self _)
  obtain ⟨V, hv, hV⟩ := hc _ hx.isCompact_insert_range
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact hf n ⟨V, hn, hV (mem_insert_of_mem _ (mem_range_self n))⟩

end TopologyByExample.CoreCube.Space
