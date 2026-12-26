/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.NyikosExtensions.Tychonoff

/-!
# Tychonoff dense extensions and the two cardinal characteristics

Question 3.9 of Bardyla, Nyikos and Zdomskyy asks for the extension theorem
under 𝔟 = 𝔰 = 𝔠. In fact the extension theorem is equivalent to these
cardinal equalities. In particular it fails under 𝔰 = ℵ₁ and ¬CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.NyikosExtensions

open SpmAndArxivSurveys

/-- The two descriptions of eventual domination give the same minimum. -/
theorem boundingNumber_eq : boundingNumber = CardinalCharacteristics.boundingNumber := by
  unfold boundingNumber CardinalCharacteristics.boundingNumber
  congr 1
  ext κ
  change (∃ F : Set (ℕ → ℕ), #F = κ ∧ ∀ g, ∃ f ∈ F, ¬ EventuallyLeNat f g) ↔
    ∃ F : Set (ℕ → ℕ), CardinalCharacteristics.IsUnbounded F ∧ #F = κ
  refine exists_congr fun F ↦ ?_
  rw [and_comm]
  refine and_congr_left fun _ ↦ ?_
  unfold CardinalCharacteristics.IsUnbounded CardinalCharacteristics.IsEventuallyBounded
  push Not
  simp only [EventuallyLeNat, EventuallyLE, eventually_atTop]

/-- Deleting finite members of a splitting family does not change the minimum. -/
theorem splittingNumber_eq : splittingNumber = CardinalCharacteristics.splittingNumber := by
  obtain ⟨S, hs, hc⟩ := CardinalCharacteristics.splittingNumber_exists_witness
  refine le_antisymm (csInf_le' ⟨S, hs, hc⟩) ?_
  refine le_csInf ⟨_, S, hs, rfl⟩ ?_
  rintro κ ⟨T, ht, rfl⟩
  exact CardinalCharacteristics.splittingNumber_le_of_witness ht

/-- TBE-OP-1726 is equivalent to 𝔟 = 𝔰 = 𝔠. -/
theorem bardyla_iff : BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact ↔
    CardinalCharacteristics.boundingNumber = 𝔠 ∧ CardinalCharacteristics.splittingNumber = 𝔠 := by
  constructor
  · intro H
    refine Nyikos.bounds_of_embeddings fun X _ _ _ _ _ h ↦ ?_
    obtain ⟨Y, t, _, h₂, h₃, e, he, -⟩ := H X (Nyikos.topWeight_lt_of_mk_lt h)
    exact ⟨Y, t, inferInstance, h₂, h₃, e, he⟩
  intro H X _ _ _ h
  obtain ⟨Y, t, h₁, h₂, h₃, e, he⟩ := Nyikos.tychonoff_extension H.1 H.2 h
  exact ⟨Y, t, h₁, h₂, h₃, e, he⟩

/-- TBE-OP-11173, the conditional question as posed by the authors. -/
theorem bardyla_conditional :
    BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompactConditional := by
  intro hb hs
  apply bardyla_iff.mpr
  rw [← boundingNumber_eq, ← splittingNumber_eq]
  exact ⟨hb.trans hs, hs⟩

/-- The negative direction of TBE-OP-1726 follows from 𝔰 = ℵ₁ and ¬CH. -/
theorem not_bardyla_of_small_splitting
    (h : CardinalCharacteristics.splittingNumber = aleph 1 ∧ continuum.{0} ≠ aleph 1) :
    ¬ BardylaNyikosZdomskyyDenseEmbedFirstCountableCountablyCompact :=
  fun H ↦ h.2 ((bardyla_iff.mp H).2.symm.trans h.1)

end TopologyByExample.OpenProblems.Solutions.NyikosExtensions
