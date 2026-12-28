/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointThin
public import TopologyByExample.Theorems.ProjectiveProperties
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.Consolidated.Dimension
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Projective σ-compactness under CH

An enumeration of the compact subsets and the Michael modification
test suffice on productively Lindelöf subspaces of a compact metric
space. Apply this to the images of an arbitrary space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample.ProductivelyLindelof

/-- At most ℵ₁ compact subsets suffice for the compact test to imply
σ-compactness. -/
theorem sigmaCompact_of_few_compacta {K : Type} [TopologicalSpace K] [T2Space K]
    [CompactSpace K] {Y : Set K} [LindelofSpace (Yᶜ : Set K)] (hp : ProductivelyLindelof Y)
    (hs : #{F : Set K // F ⊆ Y ∧ IsCompact F} ≤ ℵ₁) : IsSigmaCompact Y := by
  classical
  let C := {F : Set K // F ⊆ Y ∧ IsCompact F}
  obtain ⟨a⟩ : Nonempty (C ↪ OmegaOne) :=
    (Cardinal.le_def C OmegaOne).mp (hs.trans_eq OrdinalCardinalities.omegaOne.symm)
  by_contra hn
  have aux (i : OmegaOne) : ∃ x ∈ Y, ∀ F : C, a F ≤ i → x ∉ F.val := by
    let D := a ⁻¹' Iic i
    have hd : D.Countable := (OmegaOne.countable_Iic i).preimage a.injective
    have hsub : ¬ Y ⊆ ⋃ F ∈ D, F.val := by
      intro h
      apply hn
      rw [Subset.antisymm h (iUnion₂_subset fun F _ ↦ F.property.1)]
      exact isSigmaCompact_biUnion hd fun F _ ↦ F.property.2.isSigmaCompact
    obtain ⟨x, hx, he⟩ := not_subset.mp hsub
    exact ⟨x, hx, fun F hF h ↦ he (mem_iUnion₂.mpr ⟨F, hF, h⟩)⟩
  choose f hf ha using aux
  apply not_countable (α := OmegaOne)
  apply hp.countable_of_preimage f (range_subset_iff.mpr hf)
  intro F hF hc
  let c : C := ⟨F, hF, hc⟩
  exact (OmegaOne.countable_Iio (a c)).mono fun i hi ↦
    lt_of_not_ge fun h ↦ ha i c h hi

/-- Under CH all separable metrizable continuous images of a
productively Lindelöf space are σ-compact. -/
theorem projectivelySigmaCompact_of_ch {X : Type*} [TopologicalSpace X]
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) (hp : ProductivelyLindelof X) :
    ProjectivelySigmaCompact X := by
  intro Y _ _ _ f hf hs
  let := metrizableSpaceMetric Y
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Y)
  have h := (hp.image hf hs).image he.continuous.rangeFactorization rangeFactorization_surjective
  rw [← isSigmaCompact_univ_iff, he.isSigmaCompact_iff, image_univ]
  apply h.sigmaCompact_of_few_compacta
  rw [← hch]
  refine le_trans ?_ (Dimension.Wage.mk_isClosed_le (Y := ℕ → unitInterval))
  exact mk_le_of_injective (f := fun F ↦ ⟨F.val, F.property.2.isClosed⟩)
    fun _ _ heq ↦ Subtype.ext (Subtype.mk.inj heq)

end TopologyByExample.ProductivelyLindelof
