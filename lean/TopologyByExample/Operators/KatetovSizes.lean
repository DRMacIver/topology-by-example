/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.Subspaces.Traces
public import TopologyByExample.Theorems.Subspaces.Dense
import Mathlib.Tactic.TypeStar

/-!
# Closed discrete sets and size bounds in Katětov extensions

Over a space with no isolated points, closed discrete subsets are nowhere
dense and stay closed in the extension. The dense open copy gives direct
comparisons of density and cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

/-- A closed discrete subset of a crowded space stays closed discrete in the extension. -/
theorem closedDiscrete_image (hi : ¬ HasIsolatedPoint X) {S : Set X}
    (hc : IsClosed S) (hd : IsDiscrete S) : IsClosed (base '' S) ∧ IsDiscrete (base '' S) := by
  have he : Dense Sᶜ := by
    apply dense_iff_inter_open.mpr
    intro U ho hn
    by_contra hm
    have hs : U ⊆ S := fun x hx ↦ by_contra fun h ↦ hm ⟨x, hx, h⟩
    obtain ⟨x, hx⟩ := hn
    obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ (hs hx)
    have hx' : x ∈ V ∩ S := he.symm ▸ mem_singleton x
    have he' : V ∩ U = {x} := Subset.antisymm
      ((inter_subset_inter_right _ hs).trans he.subset) (singleton_subset_iff.mpr ⟨hx'.1, hx⟩)
    exact hi ⟨x, he' ▸ hv.inter ho⟩
  have ht : base ⁻¹' (base '' S)ᶜ = Sᶜ := by rw [preimage_compl, embedding.injective.preimage_image]
  refine ⟨isOpen_compl_iff.mp ⟨ht.symm ▸ hc.isOpen_compl, fun p _ ↦ ?_⟩,
    hd.image embedding.isEmbedding.isInducing⟩
  rw [ht]
  exact p.mem_iff.mpr ⟨hc.isOpen_compl, p.supported.choose_spec.1 _ hc.isOpen_compl he⟩

/-- Add the closed discrete remainder to the original countable cover. -/
theorem sigmaClosedDiscrete_of_crowded (hi : ¬ HasIsolatedPoint X)
    [h : SigmaClosedDiscreteSpace X] : SigmaClosedDiscreteSpace (KatetovExtension X) := by
  obtain ⟨D, hc, hd⟩ := h.out
  let A : ℕ → Set (KatetovExtension X)
    | 0 => (range base)ᶜ
    | n + 1 => base '' D n
  refine ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases h : y ∈ range base
    · obtain ⟨x, rfl⟩ := h
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ x))
      exact ⟨n + 1, mem_image_of_mem _ hn⟩
    exact ⟨0, h⟩
  rintro (_ | n)
  · exact ⟨embedding.isOpen_range.isClosed_compl, discrete_remainder⟩
  exact closedDiscrete_image hi (hd n).1 (hd n).2

/-- Closed discrete sets of size at least continuum survive in the extension. -/
theorem closedDiscreteContinuum (hi : ¬ HasIsolatedPoint X)
    (h : ∃ S : Set X, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S) :
    ∃ S : Set (KatetovExtension X), IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  obtain ⟨S, hc, hd, hs⟩ := h
  obtain ⟨hc', hd'⟩ := closedDiscrete_image hi hc hd
  refine ⟨_, hc', hd', ?_⟩
  rwa [mk_image_eq embedding.injective]

/-- The local countable chain condition restricts to the original open copy. -/
theorem reflect_locallyCCC [LocallyCCCSpace (KatetovExtension X)] : LocallyCCCSpace X :=
  LocallyCCCSpace.of_openEmbedding embedding

/-- Disjoint open families can be traced in both directions. -/
theorem ccc_iff :
    (∀ S : Set (Set (KatetovExtension X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  ⟨Subspaces.ccc_dense embedding.isEmbedding dense,
    Subspaces.ccc_of_dense embedding.continuous dense⟩

/-- The original copy is open and dense, so the density is the same. -/
theorem density_le_iff :
    Cardinals.density (KatetovExtension X) ≤ 𝔠 ↔ Cardinals.density X ≤ 𝔠 := by
  refine ⟨fun h ↦ (Subspaces.density_open embedding).trans h, fun h ↦ ?_⟩
  obtain ⟨D, hd, hs⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  exact (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨base '' D, dense.dense_of_mapsTo embedding.continuous hd (mapsTo_image _ _),
      (mk_image_le).trans hs⟩

/-- The inclusion is injective. -/
theorem reflect_cardinality (h : #(KatetovExtension X) ≤ 2 ^ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  (mk_le_of_injective embedding.injective).trans h

end TopologyByExample.KatetovExtension
