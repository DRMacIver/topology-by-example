/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCover
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.CoverCharts
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Convex.Topology

/-!
# Local contractibility of unordered pairs of points of the Hilbert cube

Intersect open convex neighbourhoods in the ambient product of real sequence
spaces with the square of the cube. Away from the diagonal, the resulting
contractible neighbourhoods give charts in the unordered configuration space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HilbertPairs

private theorem square_local : LocalHomotopy.LocalContractible (Cube × Cube) := by
  let j : Cube → ℕ → ℝ := Pi.map fun _ ↦ Subtype.val
  have hj : IsEmbedding j := IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  have hc : Convex ℝ (range j) := by
    unfold j
    rw [range_piMap]
    exact convex_pi fun _ _ ↦ by rw [Subtype.range_val]; exact convex_Icc _ _
  let f := Prod.map j j
  have hf : IsEmbedding f := hj.prodMap hj
  have hconv : Convex ℝ (range f) := by
    unfold f
    rw [range_prodMap]
    exact hc.prod hc
  intro x U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨W, hW, hsub⟩ := Filter.mem_comap.mp hu
  obtain ⟨V, ⟨hv, hcv⟩, hs⟩ :=
    (LocallyConvexSpace.convex_basis (𝕜 := ℝ) (f x)).mem_iff.mp hW
  have hx : f x ∈ interior V := mem_interior_iff_mem_nhds.mpr hv
  have ho : IsOpen (f ⁻¹' interior V) := isOpen_interior.preimage hf.continuous
  refine ⟨_, ho.mem_nhds hx, ho, (preimage_mono (interior_subset.trans hs)).trans hsub,
    (hf.homeomorphImage _).contractibleSpace_iff.mpr ?_⟩
  rw [image_preimage_eq_inter_range]
  exact (hcv.interior.inter hconv).contractibleSpace ⟨_, hx, mem_range_self x⟩

/-- Ordered configurations inherit local contractibility as the open
complement of the diagonal. -/
theorem total_localContractible : LocalHomotopy.LocalContractible Total := by
  have ho : IsOpen {p : Cube × Cube | p.1 ≠ p.2} := isOpen_ne_fun continuous_fst continuous_snd
  have h : IsOpenEmbedding (Subtype.val : Total → Cube × Cube) := ho.isOpenEmbedding_subtypeVal
  intro x U hu
  obtain ⟨V, hv, hV, hs, hc⟩ := square_local x.val _ (h.isOpenMap.image_mem_nhds hu)
  have hop := hV.preimage h.continuous
  refine ⟨_, hop.mem_nhds (show x.val ∈ V from mem_of_mem_nhds hv), hop,
    (preimage_mono hs).trans ?_, ?_⟩
  · rw [preimage_image_eq _ h.injective]
  · let e := h.isEmbedding.homeomorphOfSubsetRange (hs.trans (image_subset_range _ _))
    exact e.contractibleSpace_iff.mpr hc

/-- The covering transfers a basis of open contractible neighbourhoods. -/
theorem localContractible : LocalHomotopy.LocalContractible Space :=
  CoverCharts.localContractible quotient_covering.isCoveringMap.isLocalHomeomorph
    quotient_covering.surjective total_localContractible

end TopologyByExample.HilbertPairs
