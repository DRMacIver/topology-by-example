/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferSpectrum
public import TopologyByExample.Spaces.PrueferCovers
public import TopologyByExample.Spaces.PrueferLocalModel
public import TopologyByExample.Theorems.LocalProperties

/-!
# Examples of partially Prüferised surfaces

Rational centres give a metrizable surface. A scale and the full Cantor
set give opposite pseudonormality values at uncountable sets of centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace Cardinal

/-- The chart for the upper half-plane works even when there are no centres. -/
theorem nonempty (A : Set ℝ) : Nonempty (Space A) :=
  ⟨sky A (0, ⟨1, one_pos⟩)⟩

/-- The points at height one are distinct. -/
theorem nontrivial (A : Set ℝ) : Nontrivial (Space A) := by
  let y : Ioi (0 : ℝ) := ⟨1, one_pos⟩
  exact ⟨_, _, show sky A (0, y) ≠ sky A (1, y) from
    fun h ↦ zero_ne_one (congrArg Prod.fst ((isOpenEmbedding_sky A).injective h))⟩

/-- Each point has a compact neighbourhood. -/
theorem weaklyLocallyCompact (A : Set ℝ) : WeaklyLocallyCompactSpace (Space A) := by
  have := locallyCompact A
  infer_instance

/-- Even a single countable neighbourhood would contradict the size of open sets. -/
theorem not_locally_countable (A : Set ℝ) : ¬LocallyCountableSpace (Space A) := by
  intro h
  obtain ⟨x⟩ := nonempty A
  obtain ⟨U, hu, hc⟩ := h.out x
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (aleph0_lt_continuum.trans_eq (open_size ho ⟨x, hx⟩).symm).not_ge
    (le_aleph0_iff_set_countable.mpr (hc.mono hv))

/-- Rational centres give an example with countable boundary index set. -/
theorem countable_rationals : (range ((↑) : ℚ → ℝ)).Countable :=
  countable_range _


open OpenProblems.Solutions.Sweep30E1

/-- The full Prüfer half-plane has cardinality continuum. -/
theorem full_cardinality : #PruferHalf = 𝔠 :=
  (Cardinal.mk_congr fullHomeomorph.toEquiv).symm.trans (cardinality _)

/-- The zero section witnesses a closed discrete subset of size continuum
in the full Prüfer half-plane. -/
theorem full_continuum :
    ∃ E : Set PruferHalf, IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E := by
  obtain ⟨hc, hd, he⟩ := zero_section (univ : Set ℝ)
  refine ⟨_, fullHomeomorph.isClosed_image.mpr hc, hd.image fullHomeomorph.isInducing, ?_⟩
  rw [mk_image_eq fullHomeomorph.injective, he, mk_univ, mk_real]

/-- Every cardinal at most the bounding number occurs as the number of
centres of a pseudonormal Prüfer surface. -/
theorem spectrum_of_le {κ : Cardinal.{0}} (h : κ ≤ CardinalCharacteristics.boundingNumber) :
    ∃ A : Set ℝ, PseudonormalSpace (Space A) ∧ #A = κ := by
  obtain ⟨T, ht, he⟩ := (spectrum _).mp
    ⟨scaleExample, pseudonormalSpace_iff.mpr lambda_example, cardinality_example⟩
  exact (spectrum κ).mpr (ht.exists_of_le (h.trans_eq he.symm))

end TopologyByExample.Pruefer
