/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.CClosed
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.LeafBundle025

/-!
# A Fréchet–Urysohn criterion for one-point compactifications

For a locally compact Hausdorff space the one-point compactification is strongly KC
precisely when all countably compact subsets of the original space are compact. Under
complete normality the same criterion detects the Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff

open _root_.OnePoint

variable {X : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

/-- The one-point compactification of a locally compact Hausdorff space is strongly KC
if and only if the countably compact subsets of the original space are compact. -/
theorem stronglyKC_onePoint_iff :
    StronglyKCSpace (OnePoint X) ↔ ∀ A : Set X, IsCountablyCompact A → IsCompact A := by
  constructor
  · intro h A ha
    exact (isClosed_image_coe.mp (h.out _ (ha.image continuous_coe))).2
  intro h
  have away {A : Set (OnePoint X)} (ha : IsCountablyCompact A) (hn : ∞ ∉ A) : IsClosed A := by
    let B := ((↑) : X → OnePoint X) ⁻¹' A
    have he : ((↑) : X → OnePoint X) '' B = A := by
      refine image_preimage_eq_iff.mpr fun y hy ↦ ?_
      exact Classical.byContradiction fun h ↦ hn ((notMem_range_coe_iff.mp h) ▸ hy)
    have hb : IsCountablyCompact B := by
      rwa [isOpenEmbedding_coe.isEmbedding.isCountablyCompact_iff, he]
    rw [← he]
    exact ((h B hb).image continuous_coe).isClosed
  constructor
  intro A ha
  by_cases hn : ∞ ∈ A
  · refine isClosed_of_closure_subset fun x hx ↦ ?_
    by_cases hxi : x = ∞
    · exact hxi.symm ▸ hn
    obtain ⟨V, hv, hc, hvn⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({∞} : Set (OnePoint X))ᶜ from hxi))
    have hav : IsCountablyCompact (A ∩ V) := by
      refine IsCountablyCompact.of_seq_clusterPt fun u hu ↦ ?_
      obtain ⟨y, hy, ht⟩ := ha.seq_clusterPt u (hu.mono fun _ h ↦ h.1)
      exact ⟨y, ⟨hy, hc.mem_of_mapClusterPt ht (hu.mono fun _ h ↦ h.2)⟩, ht⟩
    have hmem : x ∈ closure (A ∩ V) := by
      refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
      obtain ⟨y, ⟨hy, hyv⟩, hya⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hu hv)
      exact ⟨y, hy, hya, hyv⟩
    exact (closure_minimal Subset.rfl (away hav fun h ↦ hvn h.2 rfl) hmem).1
  exact away ha hn

/-- For a completely normal locally compact Hausdorff space, its one-point compactification
is Fréchet–Urysohn if and only if all its countably compact subsets are compact. -/
theorem frechetUrysohn_onePoint_iff [CompletelyNormalSpace X] :
    FrechetUrysohnSpace (OnePoint X) ↔ ∀ A : Set X, IsCountablyCompact A → IsCompact A := by
  rw [← stronglyKC_onePoint_iff]
  have : CompletelyNormalSpace (OnePoint X) := completelyNormalSpace_onePoint
  exact ⟨fun _ ↦ SatA.t2_sequential_stronglyKC, fun _ ↦
    frechetUrysohn_of_countablyCompact_t5_stronglyKC⟩

end TopologyByExample.CompactHausdorff
