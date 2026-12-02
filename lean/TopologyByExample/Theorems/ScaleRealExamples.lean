/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScaleNonSigmaCompact
public import TopologyByExample.Theorems.ScaleHurewicz

/-!
# An actual real Hurewicz example in every finite power

The canonical real Cantor embedding transfers the bounding-scale construction
to a set of reals of exact cardinality b. Every finite power is Hurewicz, but
the space is not sigma compact and contains no nonempty perfect real subset.
All statements follow from the actual ZFC scale construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- The standard embedding of binary sequences into the real Cantor set. -/
def cantorReal (x : ℕ → Bool) : ℝ := (cantorSetHomeomorphNatToBool.symm x).val

/-- The standard real Cantor code is a topological embedding. -/
theorem isEmbedding_cantorReal : IsEmbedding cantorReal :=
  IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding

/-- The real copy of the scale with finite supports. -/
def realScaleSet (f : BoundingIndex → ℕ → ℕ) : Set ℝ := cantorReal '' withFiniteSupport f

/-- The real scale set has exactly b points. -/
theorem cardinal_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    #(realScaleSet f) = boundingNumber :=
  (Cardinal.mk_image_eq isEmbedding_cantorReal.injective).trans
    (cardinal_withFiniteSupport f hf hi)

/-- Every finite power of the real scale set has the Hurewicz covering property. -/
theorem hurewicz_realScaleSet_finite_power (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) (n : ℕ) : Hurewicz (Fin n → realScaleSet f) := by
  let E : withFiniteSupport f ≃ₜ realScaleSet f :=
    isEmbedding_cantorReal.homeomorphImage _
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  let : ZeroDimensionalSpace (realScaleSet f) :=
    zeroDimensionalSpace_of_isInducing E.symm.isInducing
  let EP := Homeomorph.piCongrRight (fun _ : Fin n ↦ E)
  apply hurewicz_of_continuous_images_bounded
  intro Ψ hΨ
  have h := finite_power_images_bounded f hf hi hu (Ψ ∘ EP) (hΨ.comp EP.continuous)
  rwa [EP.surjective.range_comp] at h

/-- The real scale set is not sigma compact. -/
theorem not_sigmaCompactSpace_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) : ¬SigmaCompactSpace (realScaleSet f) := by
  intro h
  let E : withFiniteSupport f ≃ₜ realScaleSet f :=
    isEmbedding_cantorReal.homeomorphImage _
  exact not_sigmaCompactSpace_scale f hf hi hu E.isClosedEmbedding.sigmaCompactSpace

/-- Compact real subsets of the scale set are countable. -/
theorem countable_compact_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {K : Set ℝ} (hK : IsCompact K)
    (hKA : K ⊆ realScaleSet f) : K.Countable := by
  have hKr : K ⊆ range cantorReal := hKA.trans (image_subset_range _ _)
  have hp := isEmbedding_cantorReal.isInducing.isCompact_preimage' hK hKr
  have hsub : cantorReal ⁻¹' K ⊆ withFiniteSupport f := by
    intro x hx
    obtain ⟨y, hy, he⟩ := hKA hx
    exact isEmbedding_cantorReal.injective he ▸ hy
  have hc := (countable_compact_scale f hf hi hu hp hsub).image cantorReal
  rwa [image_preimage_eq_of_subset hKr] at hc

/-- The real scale set contains no nonempty perfect real subset. -/
theorem no_perfect_subset_realScaleSet (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {P : Set ℝ} (hP : Perfect P)
    (hPA : P ⊆ realScaleSet f) : P = ∅ := by
  by_contra hp
  have hPr : P ⊆ range cantorReal := hPA.trans (image_subset_range _ _)
  have hPc : IsCompact P := IsCompact.of_isClosed_subset
    (isCompact_range isEmbedding_cantorReal.continuous) hP.isClosed hPr
  have hc := countable_compact_realScaleSet f hf hi hu hPc hPA
  obtain ⟨e, heP, _, hei⟩ := hP.exists_nat_bool_injection (Set.ne_empty_iff_nonempty.mp hp)
  have hpre : e ⁻¹' P = Set.univ := Set.eq_univ_of_forall fun x ↦ heP (mem_range_self x)
  have hcount := hc.preimage hei
  rw [hpre, countable_univ_iff] at hcount
  exact not_countable_cantor hcount

/-- A ZFC real set of cardinality b is Hurewicz in every finite power but not sigma compact. -/
theorem exists_real_hurewicz_finite_powers_not_sigmaCompact :
    ∃ A : Set ℝ, #A = boundingNumber ∧ (∀ n : ℕ, Hurewicz (Fin n → A)) ∧
      ¬SigmaCompactSpace A ∧ ∀ P : Set ℝ, Perfect P → P ⊆ A → P = ∅ := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  exact ⟨realScaleSet f, cardinal_realScaleSet f hf hi,
    hurewicz_realScaleSet_finite_power f hf hi hu,
    not_sigmaCompactSpace_realScaleSet f hf hi hu,
    fun _ hP hPA ↦ no_perfect_subset_realScaleSet f hf hi hu hP hPA⟩

end TopologyByExample.ScaleSets
