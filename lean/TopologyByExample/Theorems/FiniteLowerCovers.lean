/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLower
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Covers in the finite lower Vietoris hyperspace

The singleton map lets us refine open covers on the original space. For Hausdorff
spaces this map is a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteLower

variable {X : Type*} [TopologicalSpace X]

/-- Distinct points of a finite set can be put in disjoint hit conditions. -/
theorem closedEmbedding [T2Space X] : IsClosedEmbedding (one : X → FiniteLower X) := by
  refine ⟨embedding, isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)⟩
  intro A ha
  obtain ⟨x, hx⟩ := A.ne
  obtain ⟨y, hy, hn⟩ : ∃ y ∈ A.val, y ≠ x := by
    by_contra! h
    exact (ha ⟨x, FiniteLower.ext (Finset.ext fun z ↦ by
      simp only [one, Finset.mem_singleton]
      exact ⟨fun e ↦ e ▸ hx, h z⟩)⟩).elim
  obtain ⟨U, V, hu, hv, hyu, hxv, hd⟩ := t2_separation hn
  refine mem_of_superset (((open_hit hu).inter (open_hit hv)).mem_nhds
    ⟨⟨y, hy, hyu⟩, x, hx, hxv⟩) ?_
  rintro _ ⟨⟨a, ha, h₁⟩, b, hb, h₂⟩ ⟨z, rfl⟩
  exact disjoint_left.mp hd (Finset.mem_singleton.mp ha ▸ h₁) (Finset.mem_singleton.mp hb ▸ h₂)

/-- Weak local compactness restricts to the closed subspace of singletons. -/
theorem weaklyLocallyCompact_of_extension [T2Space X]
    [WeaklyLocallyCompactSpace (FiniteLower X)] : WeaklyLocallyCompactSpace X :=
  closedEmbedding.weaklyLocallyCompactSpace

/-- σ-local compactness restricts to the closed subspace of singletons. -/
theorem sigmaLocallyCompact_of_extension [T2Space X]
    (h : SigmaCompactSpace (FiniteLower X) ∧ WeaklyLocallyCompactSpace (FiniteLower X)) :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  obtain ⟨_, _⟩ := h
  exact ⟨closedEmbedding.sigmaCompactSpace, weaklyLocallyCompact_of_extension⟩

/-- Hits of members of a countable basis form a countable subbasis. -/
theorem secondCountable [SecondCountableTopology X] : SecondCountableTopology (FiniteLower X) := by
  refine ⟨⟨hit '' countableBasis X, (countable_countableBasis X).image hit, le_antisymm ?_ ?_⟩⟩
  · refine le_generateFrom_iff_subset_isOpen.mpr ?_
    rintro _ ⟨V, hv, rfl⟩
    exact open_hit (isOpen_of_mem_countableBasis hv)
  change generateFrom _ ≤ generateFrom (generators X)
  refine le_generateFrom_iff_subset_isOpen.mpr ?_
  rintro _ ⟨U, hu, rfl⟩
  let t := generateFrom (hit '' countableBasis X)
  change IsOpen[t] (hit U)
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro A ⟨x, hx, hv⟩
  obtain ⟨V, hV, hxv, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hv hu
  have ho : IsOpen[t] (hit V) := isOpen_generateFrom_of_mem (mem_image_of_mem _ hV)
  refine mem_of_superset (ho.mem_nhds ⟨x, hx, hxv⟩) ?_
  rintro B ⟨y, hy, he⟩
  exact ⟨y, hy, hs he⟩

private def pull (U : Set (Set (FiniteLower X))) : Set (Set X) :=
  (fun u ↦ one ⁻¹' u) '' U

variable {U : Set (Set (FiniteLower X))} {V : Set (Set X)}

private theorem pull_open (ho : ∀ u ∈ U, IsOpen u) : ∀ v ∈ pull U, IsOpen v := by
  rintro _ ⟨u, hu, rfl⟩
  exact (ho u hu).preimage cont_one

omit [TopologicalSpace X] in
private theorem pull_cover (hc : ⋃₀ U = univ) : ⋃₀ pull U = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (one x) : one x ∈ ⋃₀ U)
  exact mem_sUnion.mpr ⟨one ⁻¹' u, mem_image_of_mem _ hu, hx⟩

private theorem lift_cover (ho : ∀ u ∈ U, IsOpen u) (hv : ∀ v ∈ V, IsOpen v)
    (hc : ⋃₀ V = univ) (hf : ∀ x, {v : V | x ∈ v.val}.Finite)
    (hr : ∀ v ∈ V, ∃ u ∈ pull U, v ⊆ u) :
    ∃ W : Set (Set (FiniteLower X)), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧
      (∀ A, {w : W | A ∈ w.val}.Finite) ∧ ∀ w ∈ W, ∃ u ∈ U, w ⊆ u := by
  refine ⟨hit '' V, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ ⟨v, he, rfl⟩
    exact open_hit (hv v he)
  · intro A
    obtain ⟨x, hx⟩ := A.ne
    obtain ⟨v, he, hxv⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    exact mem_sUnion.mpr ⟨hit v, mem_image_of_mem _ he, x, hx, hxv⟩
  · intro A
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (A.val.finite_toSet.biUnion fun x _ ↦ (hf x).image (fun v : V ↦ hit v.val)).subset
    rintro _ ⟨⟨_, ⟨v, he, rfl⟩⟩, ⟨x, hx, h⟩, rfl⟩
    exact mem_iUnion₂.mpr ⟨x, hx, ⟨v, he⟩, h, rfl⟩
  rintro _ ⟨v, he, rfl⟩
  obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hr v he
  refine ⟨u, hu, ?_⟩
  rintro A ⟨x, hx, h⟩
  have hspec : SpecLE (one x) A := upward (Finset.singleton_subset_iff.mpr hx)
  exact specLE_iff_forall_isOpen.mp hspec _ (ho u hu) (hs h)

/-- The finite lower Vietoris hyperspace preserves metacompactness. -/
theorem metacompact [MetacompactSpace X] : MetacompactSpace (FiniteLower X) := by
  refine ⟨fun U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hw, hf, hr⟩ :=
    MetacompactSpace.pointFinite_refinement _ (pull_open ho) (pull_cover hc)
  exact lift_cover ho hv hw hf hr

/-- The finite lower Vietoris hyperspace preserves countable metacompactness. -/
theorem countablyMetacompact [CountablyMetacompactSpace X] :
    CountablyMetacompactSpace (FiniteLower X) := by
  refine ⟨fun U hu ho hc ↦ ?_⟩
  obtain ⟨V, hv, hw, hf, hr⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement _ (hu.image _) (pull_open ho) (pull_cover hc)
  exact lift_cover ho hv hw hf hr

end TopologyByExample.FiniteLower
