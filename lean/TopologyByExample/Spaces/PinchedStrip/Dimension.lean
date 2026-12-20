/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedStrip.Topology
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.OrderedBound
import TopologyByExample.Theorems.DimensionPairs
import all TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Dimension bounds on the pinched strip

A finite open cover can be shrunk off the exceptional fibre by shrinking
on the product. Keeping a single original neighbourhood of the pinch
then increases the multiplicity by at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.PinchedStrip
open Space PolishSpaces

private theorem orderedRay : GeneralizedOrderedSpace (OnePoint LongRay) :=
  generalizedOrdered_of_orderable ClosedLongRay.linearlyOrderable

private theorem orderedInterval : GeneralizedOrderedSpace unitInterval :=
  generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩

private theorem product_dim : CoveringDimLe Strip 3 := by
  have := orderedRay
  have := orderedInterval
  exact coveringDimLe_prod_of_compact (GeneralizedOrderedSpace.dimAtMostOne
    (X := OnePoint LongRay)).out (GeneralizedOrderedSpace.dimAtMostOne (X := unitInterval)).out

private theorem core_dim : CoveringDimLe Core 4 := by
  intro m U hu hc
  obtain ⟨V, hv, hs, hcover, horder⟩ := product_dim m (fun i ↦ q ⁻¹' U i)
    (fun i ↦ (hu i).preimage continuous_q)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  obtain ⟨k, hk⟩ := mem_iUnion.mp (show e 0 ∈ ⋃ i, U i by rw [hc]; trivial)
  let W (i) := if i = k then U k else (q '' (V i)ᶜ)ᶜ
  refine ⟨W, fun i ↦ ?_, fun i x hx ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold W
    split
    · exact hu k
    · exact (continuous_q.isClosedMap _ (hv i).isClosed_compl).isOpen_compl
  · obtain ⟨y, rfl⟩ := quotient_q.surjective x
    by_cases he : i = k
    · subst i
      simpa [W] using hx
    simp only [W, ite_eq_right he, mem_compl_iff] at hx
    exact hs i (show y ∈ V i from by_contra fun h ↦ hx (mem_image_of_mem _ h))
  · by_cases hx : x ∈ U k
    · exact mem_iUnion.mpr ⟨k, by simpa [W]⟩
    obtain ⟨y, rfl⟩ := quotient_q.surjective x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, V i by rw [hcover]; trivial)
    have he : i ≠ k := fun h ↦ hx (h ▸ hs i hi)
    refine mem_iUnion.mpr ⟨i, ?_⟩
    simp only [W, ite_eq_right he, mem_compl_iff]
    rintro ⟨z, hz, h⟩
    obtain rfl | ⟨_, hy, _, hy'⟩ := (q_eq _ _).mp h
    · exact hz hi
    have hy0 : q y = e 0 := (q_eq _ _).mpr (.inr ⟨hy, rfl, hy', Or.inr rfl⟩)
    exact hx (hy0.symm ▸ hk)
  · obtain ⟨y, rfl⟩ := quotient_q.surjective x
    have h : {i | q y ∈ W i} ⊆ insert k {i | y ∈ V i} := by
      intro i hi
      by_cases h : i = k
      · exact .inl h
      simp only [W, ite_eq_right h, mem_compl_iff, mem_ofPred_eq] at hi
      exact .inr (by_contra fun hn ↦ hi (mem_image_of_mem _ hn))
    exact (ncard_le_ncard h).trans ((ncard_insert_le _ _).trans (Nat.succ_le_succ (horder y)))

/-- The covering dimension is at most four. -/
theorem finiteDimensionalSpace : FiniteDimensionalSpace Space := by
  refine ⟨4, ?_⟩
  intro m U hu hc
  obtain ⟨V, hv, hs, hcover, horder⟩ := core_dim m
    (fun i ↦ base ⁻¹' U i) (fun i ↦ (hu i).preimage continuous_base)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun i ↦ proj ⁻¹' V i, fun i ↦ (hv i).preimage continuous_proj,
    fun i x hx ↦ (specializes_proj x).mem_open (hu i) (hs i hx), ?_, fun x ↦ horder (proj x)⟩
  rw [← preimage_iUnion, hcover, preimage_univ]

/-- The product chart and the two copies of the long edge are countable-dimensional. -/
theorem countableDimensionalSpace : CountableDimensionalSpace Space := by
  let A : ℕ → Set Space
    | 0 => range tip
    | 1 => range (base ∘ e)
    | _ => range (fun x : away ↦ base (q x.val))
  apply CountableDimensionalSpace.of_cover A
  · rintro (x | t) _
    · by_cases hx : x ∈ range e
      · obtain ⟨t, rfl⟩ := hx
        exact mem_iUnion.mpr ⟨1, mem_range_self t⟩
      obtain ⟨y, rfl⟩ := quotient_q.surjective x
      exact mem_iUnion.mpr ⟨2, mem_range_self (⟨y, hx⟩ : away)⟩
    · exact mem_iUnion.mpr ⟨0, mem_range_self t⟩
  have := orderedRay
  have := orderedInterval
  have : CountableDimensionalSpace (OnePoint LongRay) :=
    GeneralizedOrderedSpace.countableDimensional
  have : CountableDimensionalSpace unitInterval := GeneralizedOrderedSpace.countableDimensional
  have : CountableDimensionalSpace Strip := prod_countableDimensional
  rintro (_ | (_ | n))
  · exact (Homeomorph.countableDimensionalSpace_iff open_tip.isEmbedding.toHomeomorph).mp
      inferInstance
  · exact (Homeomorph.countableDimensionalSpace_iff
      (closed_base.isEmbedding.comp embed_e.isEmbedding).toHomeomorph).mp inferInstance
  · exact (Homeomorph.countableDimensionalSpace_iff open_strip.isEmbedding.toHomeomorph).mp
      (countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal)

end TopologyByExample.PinchedStrip
