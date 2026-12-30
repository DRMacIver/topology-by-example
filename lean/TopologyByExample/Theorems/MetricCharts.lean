/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.LocalCountabilityImplications
import TopologyByExample.Theorems.LocalCountabilityMetric
import TopologyByExample.Theorems.LocalToGlobal

/-!
# Countable bases from local bases and σ-compactness

Suppose each point has a neighbourhood with a σ-locally finite base.
Given a discrete set and a compact set, cover the compact set by finitely
many such neighbourhoods. Fixing the level of the base isolating a point
in each neighbourhood leaves only finitely many possible points in the
intersection of the two sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Group the points of a discrete set by the level of a basic set isolating them.
Include the points outside the neighbourhood at every level. -/
private theorem discrete_layers {D T : Set X} (hd : IsDiscrete D) (ht : SigmaLocallyFiniteBase T) :
    ∃ A : ℕ → Set X, D ⊆ ⋃ n, A n ∧
      ∀ n, ∀ y ∈ interior T, ∃ U ∈ 𝓝 y, (A n ∩ U).Finite := by
  obtain ⟨B, hb, hf⟩ := ht.exists_basis
  let P (V : Set T) := {x : X | Subtype.val '' V ∩ D = {x}}
  have hp (V : Set T) : (P V).Subsingleton := fun _ hx _ hy ↦
    singleton_injective (Eq.trans (Eq.symm hx) hy)
  refine ⟨fun n ↦ Tᶜ ∪ ⋃ V : B n, P V, ?_, ?_⟩
  · intro x hx
    by_cases hxt : x ∈ T
    · obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
      have hx' : (⟨x, hxt⟩ : T) ∈ Subtype.val ⁻¹' U := (he.ge (mem_singleton x)).1
      obtain ⟨V, hv, hxv, hs⟩ := hb.mem_nhds_iff.mp
        ((hu.preimage continuous_subtypeVal).mem_nhds hx')
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv
      refine mem_iUnion.mpr ⟨n, Or.inr (mem_iUnion.mpr ⟨⟨V, hn⟩, ?_⟩)⟩
      refine Set.Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨⟨_, hxv, rfl⟩, hx⟩)
      rintro _ ⟨⟨z, hz, rfl⟩, hzD⟩
      exact he.le ⟨hs hz, hzD⟩
    · exact mem_iUnion.mpr ⟨0, Or.inl hxt⟩
  · intro n y hy
    obtain ⟨W, hw, hfin⟩ := hf n ⟨y, interior_subset hy⟩
    refine ⟨Subtype.val '' W, ?_, ?_⟩
    · rw [← map_nhds_subtypeVal_eq_nhds (interior_subset hy)
        (mem_interior_iff_mem_nhds.mp hy)]
      exact image_mem_map hw
    · refine (hfin.biUnion (t := fun V : B n ↦ P V) fun V _ ↦ (hp V).finite).subset ?_
      rintro _ ⟨hx, z, hz, rfl⟩
      obtain ⟨V, hv⟩ := mem_iUnion.mp (hx.resolve_left (fun h ↦ h z.property))
      change Subtype.val '' (V : Set T) ∩ D = {z.val} at hv
      have hz' : z ∈ (V : Set T) :=
        Subtype.val_injective.mem_set_image.mp (hv.ge (mem_singleton _)).1
      exact mem_iUnion₂.mpr ⟨V, ⟨z, hz', hz⟩, hv⟩

/-- With σ-locally finite bases on neighbourhoods, discrete sets meet compact sets in
countable sets. -/
theorem IsDiscrete.countable_inter_of_local_base {D K : Set X} (hd : IsDiscrete D)
    (hk : IsCompact K) (h : ∀ x : X, ∃ T ∈ 𝓝 x, SigmaLocallyFiniteBase T) :
    (D ∩ K).Countable := by
  choose T ht hb using h
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover (fun x ↦ interior (T x)) (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (ht x)⟩)
  choose A ha hf using fun i : I ↦ discrete_layers hd (hb i)
  let E (f : I → ℕ) := ⋂ i : I, A i (f i)
  -- Near each point of K, just one coordinate of f gives local finiteness.
  have he (f : I → ℕ) : (E f ∩ K).Finite := by
    refine hk.induction_on (p := fun S ↦ (E f ∩ S).Finite) (by simp)
      (fun _ _ hs hfin ↦ hfin.subset (inter_subset_inter_right _ hs)) ?_ ?_
    · intro S T hs ht
      rw [inter_union_distrib_left]
      exact hs.union ht
    · intro y hy
      obtain ⟨i, hi', hyi⟩ := mem_iUnion₂.mp (hi hy)
      let j : I := ⟨i, hi'⟩
      obtain ⟨U, hu, hfin⟩ := hf j (f j) y hyi
      exact ⟨U, mem_nhdsWithin_of_mem_nhds hu,
        hfin.subset (inter_subset_inter_left _ (iInter_subset _ j))⟩
  refine (countable_iUnion (fun f ↦ (he f).countable)).mono ?_
  rintro x ⟨hx, hxk⟩
  choose f hfx using fun i ↦ mem_iUnion.mp (ha i hx)
  exact mem_iUnion.mpr ⟨f, mem_iInter.mpr hfx, hxk⟩

/-- A σ-compact space has countable spread if every point has a neighbourhood
with a σ-locally finite base. -/
theorem CountableSpread.of_sigmaCompact_of_local_base [SigmaCompactSpace X]
    (h : ∀ x : X, ∃ T ∈ 𝓝 x, SigmaLocallyFiniteBase T) : CountableSpread X := by
  constructor
  intro D hd
  refine (countable_iUnion (fun n ↦ IsDiscrete.countable_inter_of_local_base hd
    (isCompact_compactCovering X n) h)).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := exists_mem_compactCovering x
  exact mem_iUnion.mpr ⟨n, hx, hn⟩

/-- On a σ-compact space, σ-locally finite bases on neighbourhoods suffice for
a countable base on the whole space. -/
theorem secondCountable_of_sigmaCompact_of_local_base [SigmaCompactSpace X]
    (h : ∀ x : X, ∃ T ∈ 𝓝 x, SigmaLocallyFiniteBase T) : SecondCountableTopology X := by
  have : CountableSpread X := CountableSpread.of_sigmaCompact_of_local_base h
  have : LocallyCCCSpace X := LocallyCCCSpace.of_global ccc_of_countableSpread
  have : LocallySecondCountableSpace X := LocallyCCCSpace.of_local_base h
  exact LocallySecondCountableSpace.secondCountable

/-- A σ-compact locally pseudometrizable space is second countable. -/
theorem LocallyPseudoMetrizableSpace.secondCountable_of_sigmaCompact
    [h : LocallyPseudoMetrizableSpace X] [SigmaCompactSpace X] : SecondCountableTopology X := by
  apply secondCountable_of_sigmaCompact_of_local_base
  intro x
  obtain ⟨T, ht, hp⟩ := h.out x
  exact ⟨T, ht, sigmaLocallyFiniteBase_of_pseudoMetrizableSpace⟩

end TopologyByExample
