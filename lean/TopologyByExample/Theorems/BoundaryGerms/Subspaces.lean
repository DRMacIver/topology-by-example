/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic.TypeStar

/-!
# Locally connected Hausdorff subspaces over a totally disconnected locus

Consider an open, continuous, locally injective map with the
multiple fibres confined to a totally disconnected set. In a
locally connected Hausdorff subspace two points with the same
projection must each be isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

/-- If the map fails to be one-to-one on a locally connected
Hausdorff subspace, the collisions there are isolated points. -/
theorem isolated_collision {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [T2Space Z] [LocallyConnectedSpace Z]
    {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f)
    (hl : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ InjOn f U)
    {A : Set Y} (ht : IsTotallyDisconnected A)
    (hs : ∀ y ∈ Aᶜ, (f ⁻¹' {y}).Subsingleton)
    {g : Z → X} (hg : IsEmbedding g) {x y : Z} (hn : x ≠ y) (he : f (g x) = f (g y)) :
    IsOpen ({x} : Set Z) := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  obtain ⟨W, hw, rfl⟩ := hg.isInducing.isOpen_iff.mp hv
  obtain ⟨L, hL, hm, hi⟩ := hl (g x)
  have h : U ∩ g ⁻¹' L ∩ (f ∘ g) ⁻¹' (f '' W) ∈ 𝓝 x :=
    inter_mem (inter_mem (hu.mem_nhds hx) ((hL.preimage hg.continuous).mem_nhds hm))
      (((ho _ hw).preimage (hc.comp hg.continuous)).mem_nhds ⟨g y, hy, he.symm⟩)
  obtain ⟨B, ⟨hb, hxb, hb'⟩, hB⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp h
  have ha : (f ∘ g) '' B ⊆ A := by
    rintro _ ⟨z, hz, rfl⟩
    by_contra hn
    obtain ⟨w, hw', he'⟩ := (hB hz).2
    have hwg : w = g z := hs _ hn he' rfl
    exact disjoint_left.mp hd (hB hz).1.1 (show g z ∈ W from hwg ▸ hw')
  have hh := ht _ ha (hb'.isPreconnected.image _ (hc.comp hg.continuous).continuousOn)
  have he' : B = {x} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr hxb)
    intro z hz
    exact hg.injective (hi (hB hz).1.2 hm (hh
      (mem_image_of_mem _ hz) (mem_image_of_mem _ hxb)))
  exact he' ▸ hb

end TopologyByExample.BoundaryGerms
