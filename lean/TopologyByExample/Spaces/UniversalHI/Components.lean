/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.Separation.Regular

/-!
# Separating components in compact Hausdorff spaces

A closed set whose components avoid another closed set has a clopen neighbourhood
avoiding that set. For use with two different closed subspaces we record the corresponding
component saturation and a relatively clopen enlargement in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]

/-- Compact Hausdorff components can be separated from closed sets by clopens. -/
theorem clopen_separation {F G : Set X} (hf : IsClosed F) (hg : IsClosed G)
    (hd : ∀ x ∈ F, ∀ y ∈ G, y ∉ connectedComponent x) :
    ∃ U, IsClopen U ∧ F ⊆ U ∧ Disjoint U G := by
  let q : X → ConnectedComponents X := ConnectedComponents.mk
  have hq : Continuous q := ConnectedComponents.continuous_coe
  have hs : q '' F ⊆ (q '' G)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hd x hx y hy (ConnectedComponents.coe_eq_coe'.mp he)
  obtain ⟨C, hc, hf', hg'⟩ := exists_clopen_of_closed_subset_open (hf.isCompact.image hq).isClosed
    (hg.isCompact.image hq).isClosed.isOpen_compl hs
  exact ⟨q ⁻¹' C, hc.preimage hq, image_subset_iff.mp hf',
    disjoint_left.mpr fun _ hx hy ↦ hg' hx (mem_image_of_mem q hy)⟩

/-- The union in the ambient space of all components of `A` that meet `F`. -/
def hull (A F : Set X) : Set X :=
  (Subtype.val : A → X) '' (ConnectedComponents.mk ⁻¹'
    (ConnectedComponents.mk '' ((Subtype.val : A → X) ⁻¹' F)))

theorem closed_hull {A F : Set X} (ha : IsClosed A) (hf : IsClosed F) : IsClosed (hull A F) := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have hc := ((hf.preimage (continuous_subtypeVal (p := (· ∈ A)))).isCompact.image
    ConnectedComponents.continuous_coe).isClosed
  exact ((hc.preimage ConnectedComponents.continuous_coe).isCompact.image
    continuous_subtypeVal).isClosed

omit [T2Space X] in
theorem hull_witness {A F : Set X} (ha : IsClosed A) {x : X} (hx : x ∈ hull A F) :
    ∃ K ⊆ A, IsCompact K ∧ IsPreconnected K ∧ x ∈ K ∧ (K ∩ F).Nonempty := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  obtain ⟨y, ⟨z, hz, he⟩, rfl⟩ := hx
  have hy : y ∈ connectedComponent z := ConnectedComponents.coe_eq_coe'.mp he.symm
  refine ⟨Subtype.val '' connectedComponent z, ?_,
    isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
    isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn,
    mem_image_of_mem _ hy, z.val, mem_image_of_mem _ mem_connectedComponent, hz⟩
  rintro _ ⟨u, _, rfl⟩
  exact u.property

/-- A relatively clopen neighbourhood of `F` within `A`, avoiding `G`. -/
theorem exists_relative_clopen {A F G : Set X} (ha : IsClosed A) (hf : IsClosed F)
    (hg : IsClosed G) (hs : F ⊆ A) (hd : Disjoint (hull A F) G) :
    ∃ U, IsClosed U ∧ IsClosed (A \ U) ∧ F ⊆ U ∧ U ⊆ A ∧ Disjoint U G := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  let v : A → X := Subtype.val
  have hv : Continuous v := continuous_subtypeVal
  have h (x : A) (hx : x ∈ v ⁻¹' F) (y : A) (hy : y ∈ v ⁻¹' G) (he : y ∈ connectedComponent x) :
      False :=
    disjoint_left.mp hd ⟨y, ⟨x, hx, (ConnectedComponents.coe_eq_coe'.mpr he).symm⟩, rfl⟩ hy
  obtain ⟨C, hc, hc', hc''⟩ := clopen_separation (hf.preimage hv) (hg.preimage hv) h
  have he : A \ (v '' C) = v '' Cᶜ := by
    ext x
    constructor
    · rintro ⟨hx, hx'⟩
      exact ⟨⟨x, hx⟩, fun h ↦ hx' ⟨⟨x, hx⟩, h, rfl⟩, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      refine ⟨y.property, ?_⟩
      rintro ⟨z, hz, he⟩
      exact hy (Subtype.ext he ▸ hz)
  refine ⟨v '' C, (hc.isClosed.isCompact.image hv).isClosed, ?_, ?_, ?_, ?_⟩
  · rw [he]
    exact (hc.compl.isClosed.isCompact.image hv).isClosed
  · exact fun x hx ↦ ⟨⟨x, hs hx⟩, hc' hx, rfl⟩
  · rintro _ ⟨x, _, rfl⟩
    exact x.property
  · rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ hy
    exact disjoint_left.mp hc'' hx hy

end TopologyByExample.UniversalHI
