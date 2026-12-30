/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Tails
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Clopen neighbourhoods and closed discrete sets of tips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

namespace Diagram

open Space

variable (d : Diagram I K)

theorem closed_wing (i : I) (n : ℕ) : IsClosed (d.wing i n) := by
  refine isOpen_compl_iff.mp (d.open_iff.mpr ⟨fun s ↦ ?_, fun j hj ↦ ?_⟩)
  · rw [preimage_compl]
    apply isOpen_compl_iff.mpr
    have he : d.fibre s ⁻¹' d.wing i n =
        {_x : K | n ≤ s.length ∧ s = d.key i s.length} ∩ d.region i := by
      ext x
      rw [mem_preimage, layer_wing]
      exact and_assoc.symm
    rw [he]
    exact isClosed_const.inter (d.clopen i).isClosed
  obtain ⟨m, hm⟩ := d.split j i (fun h ↦ hj ((d.tip_wing i j n).mpr h))
  filter_upwards [eventually_ge_atTop m] with r hr x _
  intro h
  have he := ((d.layer_wing i n _ x).mp h).2.1
  rw [d.length] at he
  exact hm _ hr he

theorem zero [ZeroDimensionalSpace K] : ZeroDimensionalSpace d.Space := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
  intro z U hz ho
  cases z with
  | tip i =>
    obtain ⟨n, hn⟩ := d.wing_basis (ho.mem_nhds hz)
    exact ⟨_, ⟨d.closed_wing i n, d.open_wing i n⟩, (d.tip_wing i i n).mpr rfl, hn⟩
  | layer s x =>
    obtain ⟨V, hv, hm, he⟩ := exists_isClopen_mem_of_isOpen ((d.open_iff.mp ho).1 s)
      (show x ∈ d.fibre s ⁻¹' U from hz)
    exact ⟨_, ⟨d.closed_image s hv.1, d.open_fibre s V hv.2⟩,
      mem_image_of_mem (d.fibre s) hm, image_subset_iff.mpr he⟩

theorem discrete_tips : IsDiscrete (range (tip : I → d.Space)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨_, d.open_wing i 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨(d.tip_wing i i 0).mpr rfl, mem_range_self i⟩)⟩
  rintro _ ⟨hw, j, rfl⟩
  exact congrArg tip ((d.tip_wing i j 0).mp hw)

end Diagram

end

end TopologyByExample.PrefixLayers
