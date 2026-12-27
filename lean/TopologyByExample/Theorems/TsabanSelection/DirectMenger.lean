/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.RealPowers

/-!
# A direct Menger construction of cardinality 𝔡

The comparison scale and the three-phase construction give a single family of cardinality
𝔡 satisfying single γ-to-open selection but failing Hurewicz selection. If 𝔡 is regular,
the finite powers of the same family are Menger.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open SelectionPrinciples CardinalCharacteristics

/-- Escaping the targets by enumerations of the complements prevents Hurewicz selection. -/
theorem not_hurewicz_of_complementEscapes {J : Type} {f d : J → ℕ → ℕ}
    (hd : IsDominating (range d)) (he : ∀ a, ComplementEscapes (f a) (d a)) :
    ¬Hurewicz (withFiniteSupport f) := by
  have hi (x : withFiniteSupport f) : bitComplement x.val ∈ infiniteSupport := by
    rcases x.property with hx | ⟨a, hx⟩
    · change (support (bitComplement x.val)).Infinite
      rw [support_bitComplement]
      exact hx.infinite_compl
    · rw [← hx]
      exact (he a).choose
  let P (x : withFiniteSupport f) := supportEnum ⟨bitComplement x.val, hi x⟩
  have hp : Continuous P :=
    continuous_supportEnum.comp
      ((continuous_bitComplement.comp continuous_subtypeVal).subtype_mk _)
  intro h
  obtain ⟨g, hg⟩ := h.isEventuallyBounded_range hp
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  let x : withFiniteSupport f := ⟨rangeCode (f a), Or.inr (mem_range_self a)⟩
  exact (he a).choose_spec ((hg _ (mem_range_self x)).trans hga)

/-- A non-dichotomic construction of a Menger non-Hurewicz real set of size 𝔡, with
single γ-to-open selection and no nonempty perfect subset. When 𝔡 is regular this set
also satisfies finite ω-to-ω selection, equivalently the Menger property in finite powers. -/
theorem exists_real_sOne_gamma_open_direct :
    ∃ A : Set ℝ, #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A ∧
      ¬SigmaCompactSpace A ∧ (∀ P : Set ℝ, Perfect P → P ⊆ A → P = ∅) ∧
      (dominatingNumber.ord.cof = dominatingNumber →
        SFinite (omegaCovers A) (omegaCovers A) ∧ ∀ n : ℕ, Menger (Fin n → A)) := by
  obtain ⟨L, f, d, h, hd, he⟩ := FilterScale.exists_escape_scale
  let A := cantorReal '' withFiniteSupport f
  have hc : ConcentratedOn (withFiniteSupport f) finiteSupport dominatingNumber :=
    cardinal_dominatingIndex ▸ h.concentrated
  have hs := sOne_gamma_open_of_concentrated hc countable_finiteSupport
    finiteSupport_nonempty (finiteSupport_subset_withFiniteSupport f)
  let E : withFiniteSupport f ≃ₜ A := isEmbedding_cantorReal.homeomorphImage _
  let : ZeroDimensionalSpace (withFiniteSupport f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  have hA := sOne_gamma_open_of_continuous_surjective E E.continuous E.surjective hs
  have hn : ¬Hurewicz A := fun hH ↦ not_hurewicz_of_complementEscapes hd he
    (hurewicz_of_continuous_surjective E.symm E.symm.continuous E.symm.surjective hH)
  have hk (K : Set ℝ) (hx : IsCompact K) (hy : K ⊆ A) : K.Countable :=
    hc.countable_compact_real countable_finiteSupport dominatingNumber_le_continuum hx hy
  refine ⟨A, (mk_image_eq isEmbedding_cantorReal.injective).trans
    (h.cardinal.trans cardinal_dominatingIndex), hA, menger_of_sOne_gamma_open hA, hn,
    fun _ ↦ hn hurewicz_of_sigmaCompact, fun _ ↦ no_perfect_of_countable_compact hk, ?_⟩
  intro hr
  have hJ : Order.cof DominatingIndex = #DominatingIndex :=
    (Ordinal.cof_toType _).trans (hr.trans cardinal_dominatingIndex.symm)
  have hp := menger_real_power_of_scale h hJ
  exact ⟨sFinite_omega_omega_iff_finite_powers.mpr hp, hp⟩

end TopologyByExample.ScaleSets
