/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle021
public import TopologyByExample.Wip.LiphamComplexity.Mixing

/-!
# Localized cuts in the Polish example

A test family as used by Rodrigues supplies localized cuts on the final Polish
space. Its construction therefore cannot hold for arbitrary values of the
covering number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open PolishBiconnectedVL Cardinal CardinalCharacteristics

/-- A strengthened form of the Polish existence problem. -/
def LocalizedPolishExample : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : PolishSpace X) (_ : Nontrivial X)
    (_ : BiconnectedSpace X), ¬HasDispersionPoint X ∧ ∃ d : ℕ → X, HasLocalizedCuts d

/-- The intermediate carrier version. -/
def AnalyticMixingExample : Prop :=
  ∃ M : Set K, AnalyticSet M ∧ D ⊆ M ∧ Mixes M ∧ HasPairs M

/-- The actual projection of the space has the monochromatic graph property. -/
theorem admitsPairs_piX (t : TestFamilyData) :
    AdmitsPairs (piX t) QuotX.mark := by
  intro c
  obtain ⟨J, he, b, hb⟩ := t.hPair c
  refine ⟨J, b, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := (he.subset ⟨hx, piX_mem_M0 t x⟩).2
  have hxn : x ∈ piX t ⁻¹' {markedPt n} := hn.symm
  rw [piX_preimage_markedPt] at hxn
  exact ⟨n, hxn, hb n (hn ▸ hx)⟩

/-- Localized cuts in the final space, with precisely the original marked points. -/
theorem localized_quotX (t : TestFamilyData) : HasLocalizedCuts (QuotX.mark (data := t)) :=
  (admitsPairs_piX t).localized (continuous_piX t) (fun _ ↦ rfl)

/-- Any realization of the test-family assumptions forces the small covering number. -/
theorem cov_eq_of_testFamilyData (t : TestFamilyData) : meagreCoveringNumber = ℵ₁ :=
  (localized_quotX t).cov_eq_of_polish (not_hasDispersionPoint_quotX t)

/-- Positive implication from the same coanalytic induction hypothesis used
in the construction. -/
theorem localized_of_induction (h : VidnyanszkyCoanalyticInduction) : LocalizedPolishExample :=
  ⟨Space h, inferInstance, Space.polishSpace h, Space.nontrivial h, Space.biconnectedSpace h,
    Space.not_hasDispersionPoint h, _, localized_quotX (spaceData h)⟩

/-- If the covering number is larger than ℵ₁, any Polish example must avoid
this localized form of the cuts. -/
theorem not_localized_of_cov_ne (h : meagreCoveringNumber ≠ ℵ₁) : ¬LocalizedPolishExample := by
  rintro ⟨X, _, _, _, _, hn, d, hd⟩
  exact h (hd.cov_eq_of_polish hn)

/-- The intermediate set provided by coanalytic induction meets the hypotheses. -/
theorem mixing_of_induction (h : VidnyanszkyCoanalyticInduction) : AnalyticMixingExample := by
  obtain ⟨M, ha, hdy, hm, hp⟩ := exists_analytic_M0 h
  refine ⟨M, ha, ?_, hm, hp⟩
  rintro _ ⟨n, rfl⟩
  exact hdy (pickPt n) (enumTask n).1

/-- The negative implication for intermediate sets. -/
theorem not_mixing_of_cov_ne (h : meagreCoveringNumber ≠ ℵ₁) : ¬AnalyticMixingExample := by
  rintro ⟨M, ha, hd, hm, hp⟩
  exact h (cov_eq_of_mixing_pairs ha hd hm hp)

end TopologyByExample.LiphamComplexity
