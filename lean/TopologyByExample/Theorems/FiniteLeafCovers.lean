/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLeafExtension
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Covering properties and clopen leaves

Lift a refinement of the traces by expanding each set and intersecting
with a corresponding cover member. The leaf singletons finish the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.FiniteLeafExtension

variable {X : Type*} [TopologicalSpace X]

private theorem lift_refinement {U : Set (Set (FiniteLeafExtension X))}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (h : ∀ W : Set (Set X), W = (fun u ↦ base ⁻¹' u) '' U →
      (∀ w ∈ W, IsOpen w) → ⋃₀ W = univ →
      ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
        (∀ z, {v : V | z ∈ v.val}.Finite) ∧ ∀ v ∈ V, ∃ w ∈ W, v ⊆ w) :
    ∃ V : Set (Set (FiniteLeafExtension X)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ z, {v : V | z ∈ v.val}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  have cover (z : FiniteLeafExtension X) : ∃ u ∈ U, z ∈ u :=
    mem_sUnion.mp (hc.symm ▸ mem_univ z : z ∈ ⋃₀ U)
  obtain ⟨V, hv, hw, hf, hr⟩ := h _ rfl
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage embedding.continuous)
    (eq_univ_of_forall fun z ↦ by
      obtain ⟨u, hu, hz⟩ := cover (base z)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hz⟩)
  have aux (v : V) : ∃ u ∈ U, v.val ⊆ base ⁻¹' u := by
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨u, hu, hs⟩
  choose f hfu hfs using aux
  let B (v : V) := expand v.val ∩ f v
  refine ⟨range B ∪ range (fun p ↦ {leaf p}), ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ (⟨v, rfl⟩ | ⟨p, rfl⟩)
    · exact ((hv _ v.property).preimage continuous_proj).inter (ho _ (hfu v))
    exact (clopen_leaf p).isOpen
  · rintro (x | p)
    · obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (hw.symm ▸ mem_univ x : x ∈ ⋃₀ V)
      exact mem_sUnion.mpr ⟨B ⟨v, hv'⟩, Or.inl (mem_range_self _), hx, hfs ⟨v, hv'⟩ hx⟩
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self p), rfl⟩
  · intro z
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((hf (proj z)).image B).insert {z}).subset
    rintro _ ⟨⟨_, (⟨v, rfl⟩ | ⟨p, rfl⟩)⟩, hz, rfl⟩
    · exact Or.inr ⟨v, hz.1, rfl⟩
    exact Or.inl (congrArg singleton (show z = leaf p from hz).symm)
  rintro _ (⟨v, rfl⟩ | ⟨p, rfl⟩)
  · exact ⟨_, hfu v, inter_subset_right⟩
  obtain ⟨u, hu, hp⟩ := cover (leaf p)
  exact ⟨_, hu, singleton_subset_iff.mpr hp⟩

/-- Metacompactness is preserved and reflected. -/
theorem metacompact_iff : MetacompactSpace (FiniteLeafExtension X) ↔ MetacompactSpace X := by
  refine ⟨fun _ ↦ embedding.metacompactSpace, fun h ↦ ⟨fun U ho hc ↦ ?_⟩⟩
  exact lift_refinement ho hc fun W _ ↦ h.pointFinite_refinement W

/-- Countable metacompactness is preserved and reflected. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace (FiniteLeafExtension X) ↔ CountablyMetacompactSpace X := by
  refine ⟨fun _ ↦ embedding.countablyMetacompactSpace, fun h ↦ ⟨fun U hu ho hc ↦ ?_⟩⟩
  exact lift_refinement ho hc fun W he ↦ h.pointFinite_refinement W (he ▸ hu.image _)

instance [Nonempty X] : HasNontrivialConvergentSequence (FiniteLeafExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨fun n ↦ leaf (x, n), base x, fun _ _ e ↦ congrArg Prod.snd (leaf.inj e),
    tendsto_leaf tendsto_const_nhds⟩

/-- A leaf forms a proper clopen singleton. -/
theorem not_connected [Nonempty X] : ¬ PreconnectedSpace (FiniteLeafExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  rcases preconnectedSpace_iff_clopen.mp h _ (clopen_leaf (x, 0)) with he | he
  · simp at he
  have hm : base x ∈ ({leaf (x, 0)} : Set (FiniteLeafExtension X)) := he.symm ▸ mem_univ _
  cases hm

/-- Every neighbourhood of an original point contains a clopen leaf. -/
theorem not_locallyConnected [Nonempty X] : ¬ LocallyConnectedSpace (FiniteLeafExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, hv, hc, _⟩ := locallyConnectedSpace_iff_connected_subsets.mp h (base x) _ univ_mem
  have ht := tendsto_leaf (tendsto_const_nhds (x := x))
  obtain ⟨n, hn⟩ := (ht.eventually (show ∀ᶠ z in 𝓝 (base x), z ∈ V from hv)).exists
  have hs := hc.subset_isClopen (clopen_leaf (x, n)) ⟨_, hn, rfl⟩
  have hm := hs (mem_of_mem_nhds hv)
  cases hm

instance [T0Space X] : T0Space (FiniteLeafExtension X) where
  t0 a b h := by
    cases a with
    | leaf p => exact ((h.mem_open_iff (clopen_leaf p).isOpen).mp rfl : b = leaf p).symm
    | base x =>
      cases b with
      | leaf p => exact (h.mem_open_iff (clopen_leaf p).isOpen).mpr rfl
      | base y => exact congrArg base (inseparable_iff_eq.mp
          (embedding.isInducing.inseparable_iff.mp h))

end TopologyByExample.FiniteLeafExtension
