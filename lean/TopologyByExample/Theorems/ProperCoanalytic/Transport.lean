/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProperCoanalytic.Avoidance

/-!
# No universal coanalytic set under coanalytic induction

A Borel isomorphism transfers the result for Cantor space to any uncountable
Polish space. Thus under coanalytic induction no coanalytic relation can have
as its sections precisely the coanalytic non-Borel sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ProperCoanalytic

open DescriptiveSetTheory MeasureTheory

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X]

/-- Omit a non-Borel coanalytic set from the sections of a coanalytic relation
on an uncountable Polish space. -/
theorem omission (hV : VidnyanszkyCoanalyticInduction) (hX : ¬Countable X)
    {U : Set (X × X)} (hU : AnalyticSet Uᶜ) (h : ∀ p, ¬MeasurableSet (row U p)) :
    ∃ B : Set X, AnalyticSet Bᶜ ∧ ¬MeasurableSet B ∧ ∀ p, ∃ b ∈ row U p, b ∉ B := by
  have : PolishSpace Cantor := {}
  have : PolishSpace (Cantor × Cantor) := {}
  let e : X ≃ᵐ Cantor := PolishSpace.measurableEquivNatBoolOfNotCountable hX
  let R := (fun w : Cantor × Cantor ↦ (e.symm w.1, e.symm w.2)) ⁻¹' U
  have hR : AnalyticSet Rᶜ :=
    coanalytic_preimage_of_measurable
      ((e.symm.measurable.comp measurable_fst).prodMk (e.symm.measurable.comp measurable_snd)) hU
  have hn (p : Cantor) : ¬MeasurableSet (row R p) := by
    intro hm
    have he : e ⁻¹' row R p = row U (e.symm p) := by ext; simp [row, R]
    exact h (e.symm p) (he ▸ e.measurable hm)
  obtain ⟨B, hB, hnb, hmiss⟩ := proper_omission hV hR hn
  refine ⟨e ⁻¹' B, coanalytic_preimage_of_measurable e.measurable hB, ?_, ?_⟩
  · intro hm
    have he : e.symm ⁻¹' (e ⁻¹' B) = B := by ext; simp
    exact hnb (he ▸ e.symm.measurable hm)
  · intro p
    obtain ⟨b, hb, he⟩ := hmiss (e p)
    refine ⟨e.symm b, ?_, ?_⟩
    · simpa only [row, R, mem_ofPred_eq, mem_preimage, MeasurableEquiv.symm_apply_apply] using hb
    · simpa only [mem_preimage, MeasurableEquiv.apply_symm_apply] using he

/-- Under coanalytic induction, every putative universal coanalytic relation
on an uncountable Polish space misses some non-Borel coanalytic set. -/
theorem not_universal (hV : VidnyanszkyCoanalyticInduction) (hX : ¬Countable X) :
    ¬∃ U : Set (X × X), AnalyticSet Uᶜ ∧ (∀ p, ¬MeasurableSet (row U p)) ∧
      ∀ B : Set X, AnalyticSet Bᶜ → ¬MeasurableSet B → ∃ p, row U p = B := by
  rintro ⟨U, hU, hn, hall⟩
  obtain ⟨B, hB, hnb, hmiss⟩ := omission hV hX hU hn
  obtain ⟨p, rfl⟩ := hall B hB hnb
  obtain ⟨_, hmem, hout⟩ := hmiss p
  exact hout hmem

end TopologyByExample.ProperCoanalytic
