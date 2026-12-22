/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibreChain.Base
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Paracompactness

/-!
# Separation and covering properties of finite chains

Every closed set contains the bottom points of the fibres it meets.
Thus open separations and locally finite refinements on the bottom section
lift along the projection. Real-valued maps factor through the projection
and cozero complements lift because the projection is open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FibreChain

variable {X : Type} [TopologicalSpace X] (n : X → ℕ)

/-- Chains preserve normality. -/
theorem normalSpace [NormalSpace X] : NormalSpace (Space n) where
  normal A B ha hb hd := by
    obtain ⟨U, V, hu, hv, hau, hbv, hd'⟩ := normal_separation
      (ha.preimage continuous_bottom) (hb.preimage continuous_bottom) (hd.preimage (bottom n))
    exact ⟨_, _, hu.preimage continuous_base, hv.preimage continuous_base,
      fun z hz ↦ hau ((specializes_bottom z).mem_closed ha hz),
      fun z hz ↦ hbv ((specializes_bottom z).mem_closed hb hz), hd'.preimage Space.base⟩

/-- Chains preserve paracompactness. -/
theorem paracompactSpace [ParacompactSpace X] : ParacompactSpace (Space n) := by
  constructor
  intro ι U ho hc
  obtain ⟨V, hv, hcover, hlf, hs⟩ := precise_refinement (fun i ↦ bottom n ⁻¹' U i)
    (fun i ↦ (ho i).preimage continuous_bottom) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨ι, fun i ↦ Space.base ⁻¹' V i, fun i ↦ (hv i).preimage continuous_base, ?_,
    hlf.preimage_continuous continuous_base,
    fun i ↦ ⟨i, fun z hz ↦ (specializes_bottom z).mem_open (ho i) (hs i hz)⟩⟩
  rw [← preimage_iUnion, hcover, preimage_univ]

/-- Chains also preserve countable paracompactness on its own. -/
theorem countablyParacompactSpace [CountablyParacompactSpace X] :
    CountablyParacompactSpace (Space n) := by
  constructor
  intro U hc ho hu
  let V : U → Set X := fun u ↦ bottom n ⁻¹' u.val
  have := hc.to_subtype
  have hv : ⋃₀ range V = univ := by
    unfold V
    rw [sUnion_range, ← preimage_iUnion, ← sUnion_eq_iUnion, hu, preimage_univ]
  obtain ⟨W, hw, hcover, hlf, hs⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range V) (countable_range V)
    (forall_mem_range.mpr fun u ↦ (ho _ u.property).preimage continuous_bottom) hv
  refine ⟨range (fun w : W ↦ Space.base (n := n) ⁻¹' w.val),
    forall_mem_range.mpr fun w ↦ (hw _ w.property).preimage continuous_base, ?_,
    (hlf.preimage_continuous continuous_base).on_range, forall_mem_range.mpr fun w ↦ ?_⟩
  · rw [sUnion_range, ← preimage_iUnion, ← sUnion_eq_iUnion, hcover, preimage_univ]
  obtain ⟨_, ⟨u, rfl⟩, hwu⟩ := hs _ w.property
  exact ⟨_, u.property, fun z hz ↦ (specializes_bottom z).mem_open (ho _ u.property) (hwu hz)⟩

/-- Cozero complementation lifts because every cozero set is a union of fibres. -/
theorem cozeroComplementedSpace [CozeroComplementedSpace X] :
    CozeroComplementedSpace (Space n) := by
  constructor
  intro U hu
  have hb := hu.preimage continuous_bottom
  have he : U = Space.base ⁻¹' (bottom n ⁻¹' U) := by
    obtain ⟨f, hf, h⟩ := hu
    apply compl_injective
    rw [← preimage_compl, ← preimage_compl, ← h]
    ext z
    change f z = 0 ↔ f (bottom n z.base) = 0
    rw [((specializes_bottom z).map hf).eq]
  obtain ⟨V, hv, hd, hden⟩ := CozeroComplementedSpace.out _ hb
  refine ⟨Space.base ⁻¹' V, hv.preimage continuous_base, ?_, ?_⟩
  · rw [he]
    exact hd.preimage Space.base
  rw [he, ← preimage_union]
  exact hden.preimage open_base

end TopologyByExample.FibreChain
