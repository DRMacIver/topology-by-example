/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCardinals
public import TopologyByExample.Spaces.PrueferScale
public import TopologyByExample.Spaces.PsiSpectrum

/-!
# Counting the boundary components of pseudonormal Prüfer surfaces

The zero directions give a closed discrete test set. Applying the
coding theorem for separable Fréchet–Urysohn spaces shows that the
possible numbers of centres are the cardinalities of λ-sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace Cardinal CardinalCharacteristics PsiPartitions

/-- The upper half-plane is dense in every such surface. -/
theorem dense_sky (A : Set ℝ) : DenseRange (sky A) := by
  intro p
  rcases cases_space p with ⟨x, rfl⟩ | ⟨a, s, rfl⟩
  · exact subset_closure (mem_range_self x)
  apply mem_closure_iff.mpr
  intro U ho h
  obtain ⟨r, hr, hu⟩ := ray_mem_of_mem ho h
  let y : Ioi (0 : ℝ) := ⟨r / 2, half_pos hr⟩
  exact ⟨ray a s y, hu y (half_lt_self hr), mem_range_self _⟩

/-- Every nonempty open set in a partially Prüferised surface has size continuum. -/
theorem open_size {A : Set ℝ} {U : Set (Space A)} (ho : IsOpen U) (hn : U.Nonempty) :
    #U = 𝔠 := by
  apply le_antisymm ((mk_set_le U).trans_eq (cardinality A))
  obtain ⟨_, hu, ⟨x, y⟩, rfl⟩ := Dense.inter_open_nonempty (dense_sky A) U ho hn
  let f (t : ℝ) := sky A (t, y)
  have hf : Continuous f :=
    (isOpenEmbedding_sky A).continuous.comp (continuous_id.prodMk continuous_const)
  have hi : Function.Injective f :=
    fun _ _ h ↦ congrArg Prod.fst ((isOpenEmbedding_sky A).injective h)
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp (ho.preimage hf) x hu
  rw [Real.ball_eq_Ioo] at hb
  have he := mk_image_eq (s := Ioo (x - r) (x + r)) hi
  rw [mk_Ioo_real (show x - r < x + r by linarith)] at he
  exact he.symm.trans_le (mk_le_mk_of_subset (image_subset_iff.mpr hb))

/-- A Prüfer surface with κ centres can be pseudonormal exactly for the
cardinalities of λ-sets in the Cantor space. -/
theorem spectrum (κ : Cardinal.{0}) :
    (∃ A : Set ℝ, PseudonormalSpace (Space A) ∧ #A = κ) ↔
      ∃ T : Set Bits, LambdaSet T ∧ #T = κ := by
  constructor
  · rintro ⟨A, h, rfl⟩
    have := t2 A
    have := separable A
    have := firstCountable A
    obtain ⟨hc, hd, he⟩ := zero_section A
    obtain ⟨T, ht, hT⟩ := exists_lambdaSet hc hd
    exact ⟨T, ht, hT.trans he⟩
  rintro ⟨T, ht, rfl⟩
  exact ⟨cantorCopy T, pseudonormalSpace_iff.mpr ((lambda_cantorCopy T).mpr ht),
    cardinality_cantorCopy T⟩

/-- At every uncountable κ the surface and Ψ-like questions are equivalent. -/
theorem spectrum_iff_realizes {κ : Cardinal.{0}} (h : ℵ₀ < κ) :
    (∃ A : Set ℝ, PseudonormalSpace (Space A) ∧ #A = κ) ↔ Realizes κ :=
  (spectrum κ).trans (realizes_iff h).symm

/-- Countable sets of centres are λ-sets. -/
theorem lambda_of_countable {A : Set ℝ} (h : A.Countable) : Lambda A := by
  have := h.to_subtype
  intro S _
  simpa using (to_countable Sᶜ).isGδ_compl

/-- A set of centres of size continuum is uncountable. -/
theorem uncountable_of_continuum {A : Set ℝ} (h : #A = 𝔠) : ¬A.Countable :=
  fun hc ↦ (aleph0_lt_continuum.trans_eq h.symm).not_ge
    (le_aleph0_iff_set_countable.mpr hc)

/-- Under CH the discrete zero section of the scale example has size continuum. -/
theorem continuum_of_ch {A : Set ℝ} (h : #A = boundingNumber)
    (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ E : Set (Space A), IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E :=
  continuum_section_iff.mpr (h.trans (bounding_dominating_eq_of_ch hc).1)

/-- In the small bounding number case with large continuum no closed discrete
set in the scale example has size continuum. -/
theorem not_continuum_of_small {A : Set ℝ} (h : #A = boundingNumber)
    (hb : boundingNumber = ℵ₁) (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    ¬∃ E : Set (Space A), IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E :=
  fun he ↦ hc ((continuum_section_iff.mp he).symm.trans (h.trans hb))

end TopologyByExample.Pruefer
