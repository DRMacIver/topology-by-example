/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.SmallJordanDomains
public import TopologyByExample.Theorems.SparseTwin017

/-!
# Small circles at accumulation points of complementary domains

Pass from an ambient Jordan curve on the boundary to an embedding
of the circle into a prescribed relative neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TauCeti

namespace TopologyByExample

/-- If every neighbourhood of a point contains a Jordan curve in
a subspace, the corresponding relative neighbourhoods contain circles. -/
theorem not_noSimpleClosedCurve_of_jordan_curves {X : Type*} [TopologicalSpace X]
    {S : Set X} {x : S} (hx : ∀ U ∈ 𝓝 x.val, ∃ C ⊆ S ∩ U, IsJordanCurve C)
    (W : Set S) (hw : W ∈ 𝓝 x) : ¬NoSimpleClosedCurve W := by
  obtain ⟨U, hu, hsub⟩ := (mem_nhds_subtype S x W).mp hw
  obtain ⟨C, hc, hj⟩ := hx U hu
  obtain ⟨e⟩ := isJordanCurve_iff.mp hj
  let g : C → S := fun z ↦ ⟨z.val, (hc z.property).1⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  let f : C → W := fun z ↦ ⟨g z, hsub (hc z.property).2⟩
  have hf : Continuous f := hg.subtype_mk _
  have hi : Function.Injective f := fun _ _ he ↦
    Subtype.ext (congrArg (fun y : W ↦ y.val.val) he)
  exact fun h ↦ h ⟨f ∘ e.symm, hf.comp e.symm.continuous⟩ (hi.comp e.symm.injective)

/-- Accumulation of infinitely many interior components forces a
simple closed curve in each relative boundary neighbourhood. -/
theorem small_circles_of_infinite_interior_components {K : Set ℂ}
    [LocallyConnectedSpace K] (hk : IsCompact K) (hc : IsPreconnected K)
    (hu : IsPreconnected Kᶜ) {x : frontier K}
    (hx : ∀ V ∈ 𝓝 x.val, (connectedComponentIn (interior K) '' (interior K ∩ V)).Infinite)
    (W : Set (frontier K)) (hw : W ∈ 𝓝 x) : ¬NoSimpleClosedCurve W :=
  not_noSimpleClosedCurve_of_jordan_curves
    (fun _ h ↦ exists_jordanCurve_subset_frontier_inter hk hc hu hx h) W hw

end TopologyByExample
