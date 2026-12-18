/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness

/-!
# Open refinements of private extensions

Restrict the cover to the original points, refine it there and take inverse images
under the projection. These still refine the given cover, since each open set
containing an original point also contains its leaves. Inverse images preserve
local finiteness and point finiteness. The converse implications follow from
the closed embedding of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem pull_cover {A B : Type*} (f : A → B) {U : Set (Set B)}
    (hc : ⋃₀ U = univ) : ⋃₀ ((fun u ↦ f ⁻¹' u) '' U) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (f x) : f x ∈ ⋃₀ U)
  exact mem_sUnion.mpr ⟨f ⁻¹' u, mem_image_of_mem _ hu, hx⟩

variable {U : Set (Set (PrivateExtension X))} {V : Set (Set X)}

private theorem restrict_open (ho : ∀ u ∈ U, IsOpen u) :
    ∀ v ∈ (fun u ↦ base ⁻¹' u) '' U, IsOpen v := by
  rintro _ ⟨u, hu, rfl⟩
  exact (ho u hu).1

private theorem expand_open (ho : ∀ v ∈ V, IsOpen v) :
    ∀ w ∈ expand '' V, IsOpen w := by
  rintro _ ⟨v, hv, rfl⟩
  exact open_expand (ho v hv)

private theorem expand_refines (ho : ∀ u ∈ U, IsOpen u)
    (hr : ∀ v ∈ V, ∃ w ∈ (fun u ↦ base ⁻¹' u) '' U, v ⊆ w) :
    ∀ w ∈ expand '' V, ∃ u ∈ U, w ⊆ u := by
  rintro _ ⟨v, hv, rfl⟩
  obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hr v hv
  exact ⟨u, hu, (preimage_mono (f := proj) hs).trans (expand_subset (ho u hu))⟩

omit [TopologicalSpace X] in
private theorem expand_point_finite (hf : ∀ x, {v : V | x ∈ v.val}.Finite) :
    ∀ y, {w : ↥(expand '' V) | y ∈ w.val}.Finite := by
  intro y
  apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
  apply ((hf (proj y)).image (fun v : V ↦ expand v.val)).subset
  rintro _ ⟨⟨_, ⟨v, hv, rfl⟩⟩, hy, rfl⟩
  exact ⟨⟨v, hv⟩, hy, rfl⟩

/-- The private extension preserves and reflects paracompactness. -/
theorem paracompact_iff : ParacompactSpace (PrivateExtension X) ↔ ParacompactSpace X := by
  refine ⟨fun _ ↦ embedding.paracompactSpace, fun h ↦ paracompactSpace_iff_sets.mpr ?_⟩
  intro U ho hc
  obtain ⟨V, hv, hw, hf, hr⟩ :=
    paracompactSpace_iff_sets.mp h _ (restrict_open ho) (pull_cover base hc)
  refine ⟨expand '' V, expand_open hv, pull_cover proj hw,
    locallyFinite_subtype_iff.mpr ?_, expand_refines ho hr⟩
  intro y
  obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.mp hf (proj y)
  refine ⟨expand t, continuous_proj.continuousAt.preimage_mem_nhds ht,
    (hfin.image expand).subset ?_⟩
  rintro _ ⟨⟨v, hv', rfl⟩, z, h₁, h₂⟩
  exact ⟨v, ⟨hv', proj z, h₁, h₂⟩, rfl⟩

/-- The private extension preserves and reflects metacompactness. -/
theorem metacompact_iff : MetacompactSpace (PrivateExtension X) ↔ MetacompactSpace X := by
  refine ⟨fun _ ↦ embedding.metacompactSpace, fun h ↦ ⟨fun U ho hc ↦ ?_⟩⟩
  obtain ⟨V, hv, hw, hf, hr⟩ := h.pointFinite_refinement _ (restrict_open ho) (pull_cover base hc)
  exact ⟨expand '' V, expand_open hv, pull_cover proj hw,
    expand_point_finite hf, expand_refines ho hr⟩

/-- The private extension preserves and reflects countable metacompactness. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace (PrivateExtension X) ↔ CountablyMetacompactSpace X := by
  refine ⟨fun _ ↦ embedding.countablyMetacompactSpace, fun h ↦ ⟨fun U hu ho hc ↦ ?_⟩⟩
  obtain ⟨V, hv, hw, hf, hr⟩ :=
    h.pointFinite_refinement _ (hu.image _) (restrict_open ho) (pull_cover base hc)
  exact ⟨expand '' V, expand_open hv, pull_cover proj hw,
    expand_point_finite hf, expand_refines ho hr⟩

end TopologyByExample.PrivateExtension
