/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Separation.GDelta

/-!
# Isolated points of locally compact almost P-spaces

In a compact Hausdorff space of countable tightness, Juhász's lemma
finds a nonempty closed Gδ inside the closure of a countable set. The
almost P property then makes every point of that Gδ isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a T₁ almost P-space, a Gδ subset of the closure of a countable
set consists entirely of isolated points. -/
theorem isolated_of_closure_countable [T1Space X] (h : AlmostPSpace X)
    {G D : Set X} (hg : IsGδ G) (hd : D.Countable) (hs : G ⊆ closure D)
    {x : X} (hx : x ∈ G) : IsOpen ({x} : Set X) := by
  have hsub : G ⊆ D := by
    intro y hy
    by_contra hn
    obtain ⟨z, hz⟩ := h _ (hg.inter hd.isGδ_compl) ⟨y, hy, hn⟩
    obtain ⟨w, hw, hwd⟩ := mem_closure_iff.mp (hs (interior_subset hz).1)
      _ isOpen_interior hz
    exact (interior_subset hw).2 hwd
  have he : G ∩ (D \ {x})ᶜ = {x} := by
    refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ⟨hx, fun h ↦ h.2 rfl⟩)
    exact by_contra fun hh ↦ hy.2 ⟨hsub hy.1, hh⟩
  have hg' : IsGδ ({x} : Set X) :=
    he ▸ hg.inter (hd.mono (sdiff_subset (s := D) (t := {x}))).isGδ_compl
  obtain ⟨y, hy⟩ := h _ hg' (singleton_nonempty _)
  obtain rfl : y = x := interior_subset hy
  exact subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hy)

/-- Intersect a relative Gδ presentation with the ambient Gδ set. -/
private theorem gdelta_image {K : Set X} (hk : IsGδ K) {G : Set K} (hg : IsGδ G) :
    IsGδ (Subtype.val '' G : Set X) := by
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  choose V hv he using fun n ↦ isOpen_induced_iff.mp (hu n)
  have eq : (Subtype.val '' (⋂ n, U n) : Set X) = K ∩ ⋂ n, V n := by
    simp_rw [← he, ← preimage_iInter, image_preimage_eq_inter_range, Subtype.range_coe,
      inter_comm K]
  rw [eq]
  exact hk.inter (IsGδ.iInter_of_isOpen hv)

open OpenProblems.Solutions.TbeOp0080 in
/-- Isolated points are dense in a locally compact Hausdorff almost P-space
of countable tightness. -/
theorem denseIsolated_of_tight [WeaklyLocallyCompactSpace X] [T2Space X]
    [CountablyTightSpace X] (h : AlmostPSpace X) : DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨L, hl, hxl, hlu⟩ := exists_compact_subset hu hx
  have : CompletelyRegularSpace X :=
    completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  obtain ⟨f, hf, hfx, hfl⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x _ isOpen_interior hxl
  let K := f ⁻¹' {0}
  have hkl : K ⊆ L := by
    intro y hy
    refine interior_subset (by_contra fun hn ↦ ?_)
    exact zero_ne_one ((show f y = 0 from hy).symm.trans (hfl hn))
  have : CompactSpace K :=
    isCompact_iff_compactSpace.mp (hl.of_isClosed_subset (isClosed_singleton.preimage hf) hkl)
  have : Nonempty K := ⟨⟨x, hfx⟩⟩
  have : CountablyTightSpace K := CountablyTightSpace.subtype _
  obtain ⟨G, -, hg, ⟨y, hy⟩, D, hd, hs⟩ :=
    exists_isClosed_isGδ_subset_closure_countable (X := K)
  have hkg := gdelta_image (show IsGδ K from IsGδ.preimage hf (IsGδ.singleton _)) hg
  have hsub : Subtype.val '' G ⊆ closure (Subtype.val '' D : Set X) :=
    (image_mono hs).trans (image_closure_subset_closure_image continuous_subtypeVal)
  exact ⟨y, hlu (hkl y.property),
    isolated_of_closure_countable h hkg (hd.image _) hsub (mem_image_of_mem _ hy)⟩

end TopologyByExample.AlmostPSpace
