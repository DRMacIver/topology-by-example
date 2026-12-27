/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterCovers
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Images, countable unions and proper preimages of Alster spaces

One of the images in a countable cover meets every member of any
given proper countably complete filter. Pulling back along the
corresponding map reduces the problem to its source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alster

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable family of continuous images of Alster spaces suffices. -/
theorem of_images {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, Alster (A i)) (f : ∀ i, A i → X) (hf : ∀ i, Continuous (f i))
    (hs : ∀ x, ∃ i y, f i y = x) : Alster X := by
  refine iff_filter.mpr fun l hl hi ↦ ?_
  have he : ∃ i, NeBot (comap (f i) l) := by
    by_contra! hn
    have hc (i : ι) : (range (f i))ᶜ ∈ l := by
      by_contra hc
      refine (neBot_iff.mp ?_) (hn i)
      refine comap_neBot fun U hu ↦ ?_
      by_contra! hU
      exact hc (mem_of_superset hu (by
        rintro _ hx ⟨a, rfl⟩
        exact hU a hx))
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem ((countable_iInter_mem).mpr hc)
    obtain ⟨i, y, rfl⟩ := hs x
    exact mem_iInter.mp hx i (mem_range_self y)
  obtain ⟨i, hi⟩ := he
  obtain ⟨m, hm, hm', hm'', K, hk, ht⟩ :=
    iff_filter.mp (h i) (comap (f i) l) hi inferInstance
  exact ⟨map (f i) m, (map_mono hm).trans map_comap_le, inferInstance, inferInstance,
    _, hk.image (hf i), ((hf i).tendsto_nhdsSet (mapsTo_image _ _)).mono_left ht⟩

/-- Continuous surjections preserve the Alster property. -/
theorem image (h : Alster X) {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    Alster Y :=
  of_images (A := fun _ : Unit ↦ X) (fun _ ↦ h) (fun _ ↦ f) (fun _ ↦ hf)
    (fun y ↦ ⟨(), hs y⟩)

/-- The Alster property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : Alster X ↔ Alster Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- Proper preimages of Alster spaces are Alster. -/
theorem preimage (h : Alster Y) {f : X → Y} (hf : IsProperMap f) : Alster X := by
  refine iff_filter.mpr fun l _ _ ↦ ?_
  obtain ⟨m, hm, hm', hm'', K, hk, ht⟩ := h.refine_map l f
  refine ⟨m, hm, hm', hm'', _, hf.isCompact_preimage hk, ?_⟩
  rw [← hf.isClosedMap.comap_nhdsSet_eq hf.continuous]
  exact tendsto_iff_comap.mp ht

/-- Closed subspaces of Alster spaces are Alster. -/
theorem closed (h : Alster X) {S : Set X} (hc : IsClosed S) : Alster S :=
  h.preimage hc.isClosedEmbedding_subtypeVal.isProperMap

/-- Compact spaces have the Alster property. -/
theorem of_compact [CompactSpace X] : Alster X := by
  refine iff_filter.mpr fun l hl hi ↦ ⟨l, le_rfl, hl, hi, _, isCompact_univ, ?_⟩
  rw [nhdsSet_univ]
  exact le_top

/-- σ-compact spaces have the Alster property. -/
theorem of_sigmaCompact [SigmaCompactSpace X] : Alster X := by
  refine of_images (A := fun n ↦ compactCovering X n) (fun n ↦ ?_)
    (fun _ ↦ Subtype.val) (fun _ ↦ continuous_subtypeVal) ?_
  · have := isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
    exact of_compact
  intro x
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((iUnion_compactCovering X).ge (mem_univ x))
  exact ⟨n, ⟨x, hn⟩, rfl⟩

end TopologyByExample.Alster
