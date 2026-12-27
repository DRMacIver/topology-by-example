/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Separation.Hausdorff
import TauCetiPlane.Topology.LocallyConnected

/-!
# Compact connected locally connected neighbourhoods in images

Suppose a continuous map sends a compact set onto a neighbourhood of a
point. If each point of the fibre has a basis of compact connected
locally connected neighbourhoods, the same is true at the image point.
Take a finite cover of the compact fibre and unite the corresponding
images. Compactness ensures that this union contains a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-- Transferring a compact connected locally connected neighbourhood
basis from a compact fibre to its image point. -/
theorem exists_compact_connected_nhds_of_image_mem_nhds
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} (hf : Continuous f) {S : Set X} (hs : IsCompact S)
    {y : Y} (hy : f '' S ∈ 𝓝 y)
    (h : ∀ x ∈ S, f x = y → ∀ U ∈ 𝓝 x,
      ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsCompact V ∧ IsConnected V ∧ LocallyConnectedSpace V)
    {U : Set Y} (hu : U ∈ 𝓝 y) :
    ∃ V ∈ 𝓝 y, V ⊆ U ∧ IsCompact V ∧ IsConnected V ∧ LocallyConnectedSpace V := by
  let A := S ∩ f ⁻¹' {y}
  have hA : IsCompact A := hs.inter_right (isClosed_singleton.preimage hf)
  have hW (x : A) : ∃ W ∈ 𝓝 x.val, W ⊆ f ⁻¹' U ∧ IsCompact W ∧
      IsConnected W ∧ LocallyConnectedSpace W := by
    have he : f x = y := x.property.2
    exact h _ x.property.1 he _ (hf.continuousAt.preimage_mem_nhds (he.symm ▸ hu))
  choose W hw hs' hk hc hl using hW
  obtain ⟨s, hcov⟩ := hA.elim_finite_subcover (fun x : A ↦ interior (W x))
    (fun _ ↦ isOpen_interior)
    (fun x hx ↦ mem_iUnion.mpr
      ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr (hw ⟨x, hx⟩)⟩)
  let O := ⋃ i : s, interior (W i)
  let M := fun i : s ↦ f '' W i
  have hclosed : IsClosed (f '' (S \ O)) :=
    ((hs.diff (isOpen_iUnion fun _ ↦ isOpen_interior)).image hf).isClosed
  have hn : y ∉ f '' (S \ O) := by
    rintro ⟨x, ⟨hx, hno⟩, hxy⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcov (show x ∈ A from ⟨hx, hxy⟩))
    exact hno (mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩)
  have hm : (⋃ i, M i) ∈ 𝓝 y := by
    refine mem_of_superset (inter_mem hy (hclosed.isOpen_compl.mem_nhds hn)) ?_
    rintro _ ⟨⟨x, hx, rfl⟩, hn'⟩
    have hxo : x ∈ O := Classical.byContradiction fun hno ↦ hn' ⟨x, ⟨hx, hno⟩, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hxo
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ (interior_subset hi)⟩
  have hmk (i : s) : IsCompact (M i) := (hk i).image hf
  have hmc (i : s) : IsPreconnected (M i) :=
    (hc i).isPreconnected.image _ hf.continuousOn
  have hml (i : s) : LocallyConnectedSpace (M i) :=
    TauCeti.locallyConnectedSpace_image_of_isCompact (hk i) hf.continuousOn
  have hmy (i : s) : y ∈ M i :=
    ⟨i.val.val, mem_of_mem_nhds (hw i), i.val.property.2⟩
  exact ⟨_, hm, iUnion_subset fun i ↦ image_subset_iff.mpr (hs' i), isCompact_iUnion hmk,
    ⟨⟨y, mem_of_mem_nhds hm⟩, isPreconnected_iUnion ⟨y, mem_iInter.mpr hmy⟩ hmc⟩,
    (locallyFinite_of_finite M).locallyConnectedSpace_iUnion fun i ↦ (hmk i).isClosed⟩

end TopologyByExample
