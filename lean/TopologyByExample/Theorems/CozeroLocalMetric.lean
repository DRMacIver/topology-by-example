/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroChartCover
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.BasisMultiplicityComparisons
public import TopologyByExample.Theorems.TinyBundle009

/-!
# Embedding normal metacompact locally metrizable spaces in W-groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EmbedsInWGroup

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- Shrink a point-finite cover of metrizable open subspaces. -/
theorem of_local_metric [hl : LocallyMetrizableSpace X] [hm : MetacompactSpace X]
    [NormalSpace X] : EmbedsInWGroup X := by
  classical
  have : LocallyHausdorffSpace X := LocallyMetrizableSpace.locally_hausdorff
  have : T1Space X := LocallyHausdorffSpace.t1
  choose A ha hma using hl.out
  have hor : ⋃₀ range (fun x ↦ interior (A x)) = Set.univ :=
    eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨_, mem_range_self x, mem_interior_iff_mem_nhds.mpr (ha x)⟩
  obtain ⟨V, ho, hc, hf, hr⟩ := hm.pointFinite_refinement _
    (forall_mem_range.mpr fun x ↦ isOpen_interior) hor
  let U (i : V) := (i.val : Set X)
  have hU (i : V) : IsOpen (U i) := ho _ i.property
  have met (i : V) : MetrizableSpace (U i) := by
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := hr _ i.property
    have := hma x
    exact (IsEmbedding.inclusion (hs.trans interior_subset)).metrizableSpace
  obtain ⟨W, hw, hs, hwc⟩ := exists_open_shrinking_of_pointFinite U hU
    (by simpa only [sUnion_eq_iUnion] using hc) hf
  have bases (i : V) : HasPointCountableBase (U i) := by
    have := met i
    have := sigmaLocallyFiniteBase_of_metrizableSpace (X := U i)
    exact HasSigmaPointFiniteBase.of_sigmaLocallyFinite.pointCountable
  exact of_chart_cover U W hU (fun x ↦ (hf x).countable) (fun i ↦ by
    have := met i
    infer_instance) bases hw hs hwc

end

end TopologyByExample.EmbedsInWGroup
