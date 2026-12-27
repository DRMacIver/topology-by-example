/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap

/-!
# Covering dimension of compact spaces that are locally subsets of a Euclidean space

A compact metrizable space that is locally embedded in `ℝⁿ` has covering dimension at most `n`; a
space of covering dimension at most `n` contains no cube of dimension `n + 1`; and a compact space
that has continuous maps with arbitrarily small fibres to spaces of dimension at most `n` has
dimension at most `n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

/-- Subsets of `ℝⁿ` have covering dimension at most `n`. -/
theorem coveringDimLe_of_embedding {X : Type} [TopologicalSpace X] {n : ℕ}
    {f : X → Fin n → ℝ} (hf : IsEmbedding f) : TopologyByExample.CoveringDimLe X n := by
  classical
  have : MetrizableSpace X := hf.metrizableSpace
  let p (y : Fin n → ℝ) (i : ℕ) : ℝ := if h : i < n then y ⟨i, h⟩ else √2
  have hp : Continuous p := continuous_pi fun i ↦ by
    by_cases h : i < n
    · simpa only [p, h, dite_true] using continuous_apply _
    · simpa only [p, h, dite_false] using continuous_const
  have hpe : IsEmbedding p := by
    refine IsEmbedding.of_leftInverse (f := fun (z : ℕ → ℝ) (i : Fin n) ↦ z i) (fun y ↦ ?_)
      (continuous_pi fun i ↦ continuous_apply _) hp
    funext i
    simp only [p, i.isLt, dite_true]
  refine DimBasic.coveringDimLe_iff.1 (DimensionGap.coveringDimLe_of_largeInductiveDimLe
    (Decomposition.largeInductiveDimLe_of_embedding (hpe.comp hf) fun S q x hS ↦ ?_))
  have h : ∃ i, ¬ S i < n := by
    by_contra! h
    have h1 := Fintype.card_le_of_injective (fun i ↦ (⟨S i, h i⟩ : Fin n))
      fun i j hij ↦ hS (congrArg Fin.val hij)
    simp at h1
  obtain ⟨i, hi⟩ := h
  refine ⟨i, ?_⟩
  simp only [Function.comp_apply, p, hi, dite_false]
  exact fun h ↦ irrational_sqrt_two ⟨q i, h.symm⟩

/-- Compact spaces that are locally embedded in `ℝⁿ` have covering dimension at most `n`. -/
theorem coveringDimLe_of_local {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {n : ℕ}
    (h : ∀ x : X, ∃ U : Set X, U ∈ 𝓝 x ∧ ∃ f : U → Fin n → ℝ, IsEmbedding f) :
    TopologyByExample.CoveringDimLe X n := by
  choose U hU f hf using h
  choose K hK hKc hKU using fun x ↦ exists_mem_nhds_isClosed_subset (hU x)
  obtain ⟨t, ht⟩ := finite_cover_nhds hK
  have h1 : TopologyByExample.CoveringDimLe (univ : Set X) n := by
    refine Frames.coveringDimLe_of_subset_iUnion isClosed_univ (fun x : t ↦ K x)
      (fun x ↦ hKc x) ?_ fun x ↦ ?_
    · intro x _
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht.ge (mem_univ x))
      exact mem_iUnion.2 ⟨⟨y, hy⟩, hxy⟩
    · exact coveringDimLe_of_embedding ((hf x).comp (IsEmbedding.inclusion (hKU x)))
  exact PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (Homeomorph.Set.univ X).symm.isClosedEmbedding h1

/-- A space of dimension at most `n` contains no cube of dimension `n + 1`. -/
theorem no_cube {X : Type} [TopologicalSpace X] [T2Space X] {n : ℕ}
    (h : TopologyByExample.CoveringDimLe X n) {f : (Fin (n + 1) → unitInterval) → X}
    (hf : Continuous f) (hi : Function.Injective f) : False :=
  DimensionGap.cube_not_le n (DimBasic.coveringDimLe_iff.2
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (hf.isClosedEmbedding hi) h))

/-- Dimension by maps with small fibres. -/
theorem coveringDimLe_of_fibres {X : Type} [TopologicalSpace X] [CompactSpace X] {n : ℕ}
    (h : ∀ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ →
      ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : T2Space Y) (q : X → Y), Continuous q ∧
        TopologyByExample.CoveringDimLe Y n ∧ ∀ y, ∃ i, q ⁻¹' {y} ⊆ U i) :
    TopologyByExample.CoveringDimLe X n := by
  intro m U hU hc
  obtain ⟨Y, _, _, q, hq, hd, hs⟩ := h m U hU hc
  obtain ⟨V, hV, hVW, hVc, hn⟩ := hd m (fun i ↦ (q '' (U i)ᶜ)ᶜ)
    (fun i ↦ (hq.isClosedMap _ (hU i).isClosed_compl).isOpen_compl) (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨i, hi⟩ := hs y
      refine mem_iUnion.2 ⟨i, ?_⟩
      rintro ⟨x, hx, rfl⟩
      exact hx (hi rfl))
  refine ⟨fun i ↦ q ⁻¹' V i, fun i ↦ (hV i).preimage hq, fun i x hx ↦ ?_, ?_, fun x ↦ hn (q x)⟩
  · by_contra hxU
    exact hVW i hx ⟨x, hxU, rfl⟩
  · rw [← preimage_iUnion, hVc, preimage_univ]

end TopologyByExample.OpenProblems.Resolved.SevenSphere
