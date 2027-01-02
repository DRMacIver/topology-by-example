/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Positive
public import TopologyByExample.Theorems.CoherentLocalScottCompact
import all TopologyByExample.Theorems.PointGames

/-!
# The compact-open basis case in ZFC

The compact-open argument of TopologyByExample.Theorems.LeafBundle011
uses the sequence lemma of He and Zhang to give finitely many generators.
Here that finite approximation lets a winning strategy yield an ordinary
countable neighbourhood base without any forcing assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

variable {X : Type*} [TopologicalSpace X]

/-- A countable set in the given open whose saturation is a neighbourhood
is enough to run the countable-reply argument on the whole space. -/
theorem TraceBases.of_countable_approximation {x : X} {u : Moves X} (h : TraceBases x u)
    (hc : ∀ U, IsOpen U → x ∈ U → ∃ D ⊆ U, D.Countable ∧ saturation D ∈ 𝓝 x) :
    (𝓝 x).IsCountablyGenerated := by
  rw [← nhdsWithin_univ]
  apply h.countable_trace
  intro V hv
  obtain ⟨D, hd, hc, hs⟩ := hc _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
  obtain ⟨y, hy, _⟩ := mem_saturation_iff.mp (mem_of_mem_nhds hs)
  obtain ⟨e, he⟩ := hc.exists_eq_range ⟨y, hy⟩
  refine ⟨_, hs, e, fun n ↦ interior_subset (hd (he.symm ▸ mem_range_self n)), fun z hz ↦ ?_⟩
  obtain ⟨w, hw, hwz⟩ := mem_saturation_iff.mp hz.1
  obtain ⟨n, rfl⟩ := he ▸ hw
  exact ⟨n, hwz⟩

/-- In particular, W and the C-space axiom together imply first countability. -/
theorem first_of_c [CSpace X] [WSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨u, hu, hw⟩ := WSpace.out x
  apply (traceBases_of_winning hu hw).of_countable_approximation
  intro U ho hx
  obtain ⟨y, hy, he⟩ := CSpace.exists_mem_interior_saturation U ho x hx
  exact ⟨{y}, singleton_subset_iff.mpr hy, countable_singleton _,
    mem_interior_iff_mem_nhds.mp he⟩

variable [ScottTopologySpace X]

/-- Finite generation of compact opens also holds before taking the
Kolmogorov quotient. Use one representative for each minimal closure. -/
theorem finite_generators {K : Set X} (hk : IsCompact K) (ho : IsOpen K) :
    ∃ D ⊆ K, D.Finite ∧ K ⊆ saturation D := by
  let M := {y ∈ K | ∀ z ∈ K, SpecLE z y → SpecLE y z}
  let C := fun y : X ↦ closure {y}
  have h : SurjOn C M (C '' M) := Subset.rfl
  obtain ⟨D, hs, hi, he⟩ := h.exists_subset_injOn_image_eq
  refine ⟨D, fun _ ha ↦ (hs ha).1, ?_, ?_⟩
  · by_contra hf
    let e := Set.Infinite.natEmbedding _ hf
    obtain ⟨d, hd, he⟩ := CoherentScott.exists_lower_bound ho
      (ScottDenseLower.compact_wayBelow hk Subset.rfl) (fun n ↦ (e n).val)
      (fun n ↦ (hs (e n).property).1)
    obtain ⟨m, _, hm⟩ := he 0
    obtain ⟨n, hn, hn'⟩ := he (m + 1)
    have hmn := ((hs (e m).property).2 _ hd hm).trans hn'
    have hnm := ((hs (e n).property).2 _ hd hn').trans hm
    have eq : C (e m) = C (e n) := Subset.antisymm
      (specLE_iff_specializes.mp hmn).closure_subset
      (specLE_iff_specializes.mp hnm).closure_subset
    exact (show m < n from hn).ne (e.injective (Subtype.ext
      (hi (e m).property (e n).property eq)))
  intro y hy
  obtain ⟨z, hz, hzy, hm⟩ := CoherentScott.exists_minimal_below hk hy
  have hz' : C z ∈ C '' D := he.symm ▸ mem_image_of_mem C (show z ∈ M from ⟨hz, hm⟩)
  obtain ⟨w, hw, he'⟩ := hz'
  have hwz : SpecLE w z := show w ∈ C z from he' ▸ (show w ∈ C w from specLE_refl _)
  exact mem_saturation_iff.mpr ⟨w, hw, hwz.trans hzy⟩

/-- A basis of compact Scott opens yields first countability at every winning point. -/
theorem compact_open_at {x : X} {u : Moves X} (h : TraceBases x u)
    (hb : ∀ U, IsOpen U → x ∈ U → ∃ K ⊆ U, x ∈ K ∧ IsOpen K ∧ IsCompact K) :
    (𝓝 x).IsCountablyGenerated := by
  apply h.of_countable_approximation
  intro U ho hx
  obtain ⟨K, hs, hm, hk, hc⟩ := hb U ho hx
  obtain ⟨D, hd, he, h'⟩ := finite_generators hc hk
  exact ⟨D, hd.trans hs, he.countable, mem_of_superset (hk.mem_nhds hm) h'⟩

theorem first_of_compact_open [PrespectralSpace X] [WSpace X] :
    FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨u, hu, hw⟩ := WSpace.out x
  apply compact_open_at (traceBases_of_winning hu hw)
  intro U ho hx
  obtain ⟨K, ⟨hk, hc⟩, hm, hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
  exact ⟨K, hs, hm, hk, hc⟩

end TopologyByExample.ScottGame
