/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.FinitePowers
public import TopologyByExample.Theorems.TsabanSelection.FilterPowers

/-!
# A real set of size cf(𝔡) with finite ω-cover selections

The free filter yields a set whose every finite power is Menger. Concentration on the
finite supports rules out nonempty perfect subsets of its real copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.ScaleSets

open SelectionPrinciples CardinalCharacteristics

/-- Concentration on a countable core forces compact subsets of the real copy to be
countable. -/
theorem ConcentratedOn.countable_compact_real {A Q : Set (ℕ → Bool)} {κ : Cardinal}
    (ha : ConcentratedOn A Q κ) (hq : Q.Countable) (hκ : κ ≤ 𝔠)
    {K : Set ℝ} (hk : IsCompact K) (hs : K ⊆ cantorReal '' A) : K.Countable := by
  have hr := hs.trans (image_subset_range _ _)
  have hp := isEmbedding_cantorReal.isInducing.isCompact_preimage' hk hr
  have hsub : cantorReal ⁻¹' K ⊆ A := by
    intro x hx
    obtain ⟨y, hy, he⟩ := hs hx
    exact isEmbedding_cantorReal.injective he ▸ hy
  have hc := (countable_compact_of_concentrated ha hq hκ hp hsub).image cantorReal
  rwa [image_preimage_eq_of_subset hr] at hc

/-- A nonempty perfect real set contains an uncountable compact set. -/
theorem no_perfect_of_countable_compact {A : Set ℝ}
    (h : ∀ K : Set ℝ, IsCompact K → K ⊆ A → K.Countable) {P : Set ℝ}
    (hp : Perfect P) (hs : P ⊆ A) : P = ∅ := by
  by_contra he
  obtain ⟨f, hf, hc, hi⟩ := hp.exists_nat_bool_injection (ne_empty_iff_nonempty.mp he)
  have hk := h (range f) (isCompact_range hc) (hf.trans hs)
  have hu := hk.preimage hi
  rw [preimage_range, countable_univ_iff] at hu
  exact not_countable_cantor hu

/-- Uncountable spaces with only countable compact subsets cannot be σ-compact. -/
theorem not_sigmaCompact_of_countable_compact {X : Type*} [TopologicalSpace X] {A : Set X}
    (hu : ℵ₀ < #A) (h : ∀ K : Set X, IsCompact K → K ⊆ A → K.Countable) :
    ¬SigmaCompactSpace A := by
  intro hs
  obtain ⟨K, hk, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr hs
  have hc : A.Countable := he ▸ countable_iUnion fun n ↦ h (K n) (hk n) (he ▸ subset_iUnion K n)
  exact hu.not_ge (le_aleph0_iff_set_countable.mpr hc)

/-- The real copy of a regular length scale with finite supports has Menger finite powers. -/
theorem menger_real_power_of_scale {J : Type} [LinearOrder J] {L : Filter ℕ}
    {f : J → ℕ → ℕ} (h : FilterScale.IsScale L f) (hJ : Order.cof J = #J) (n : ℕ) :
    Menger (Fin n → cantorReal '' withFiniteSupport f) := by
  let A := cantorReal '' withFiniteSupport f
  let e : withFiniteSupport f ≃ₜ A := isEmbedding_cantorReal.homeomorphImage _
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  let : ZeroDimensionalSpace A := zeroDimensionalSpace_of_isInducing e.symm.isInducing
  let p := Homeomorph.piCongrRight (fun _ : Fin n ↦ e)
  exact menger_of_continuous_surjective p p.continuous p.surjective (h.menger_power hJ)

/-- In ZFC there is a real set of size cf(𝔡) satisfying finite ω-to-ω selection.
All of its finite powers are Menger and it has no nonempty perfect subset. -/
theorem exists_real_sFinite_omega_omega_cardinal_cof :
    ∃ A : Set ℝ, #A = dominatingNumber.ord.cof ∧
      SFinite (omegaCovers A) (omegaCovers A) ∧ (∀ n : ℕ, Menger (Fin n → A)) ∧
      ¬SigmaCompactSpace A ∧ ∀ P : Set ℝ, Perfect P → P ⊆ A → P = ∅ := by
  obtain ⟨J, _, L, f, hJ, hreg, h⟩ := FilterScale.exists_scale
  let A := cantorReal '' withFiniteSupport f
  have hcard : #A = dominatingNumber.ord.cof :=
    (mk_image_eq isEmbedding_cantorReal.injective).trans (h.cardinal.trans hJ)
  have hpower := menger_real_power_of_scale h hreg
  have hc (K : Set ℝ) (hk : IsCompact K) (hs : K ⊆ A) : K.Countable :=
    h.concentrated.countable_compact_real countable_finiteSupport
      (hJ.le.trans ((Ordinal.cof_ord_le _).trans dominatingNumber_le_continuum)) hk hs
  have hu : ℵ₀ < #A := aleph0_lt_boundingNumber.trans_le
    (FilterScale.boundingNumber_le_cof_dominatingNumber.trans hcard.ge)
  exact ⟨A, hcard, sFinite_omega_omega_iff_finite_powers.mpr hpower, hpower,
    not_sigmaCompact_of_countable_compact hu hc, fun _ ↦ no_perfect_of_countable_compact hc⟩

end TopologyByExample.ScaleSets
