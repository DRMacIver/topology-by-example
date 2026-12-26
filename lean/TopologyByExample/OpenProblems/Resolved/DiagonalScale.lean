/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.DiagonalCovers
import TopologyByExample.Theorems.DiagonalScale

/-!
# A bounding scale whose space fails single gamma selections

Under CH one can arrange that each scale point follows a graph and every
graph occurs on infinitely many rows of some scale point. The covers
obtained by excluding single graph entries then admit no diagonal γ-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open SpmAndArxivSurveys CardinalCharacteristics

private theorem eq_bounding :
    OpenProblems.boundingNumber = CardinalCharacteristics.boundingNumber := by
  unfold OpenProblems.boundingNumber CardinalCharacteristics.boundingNumber
  congr 1
  ext κ
  constructor
  · rintro ⟨F, hc, hu⟩
    refine ⟨F, ?_, hc⟩
    rintro ⟨g, hg⟩
    obtain ⟨a, ha, hn⟩ := hu g
    exact hn (eventually_atTop.mp (hg a ha))
  rintro ⟨F, hu, hc⟩
  refine ⟨F, hc, fun g ↦ ?_⟩
  by_contra! h
  exact hu ⟨g, fun a ha ↦ eventually_atTop.mpr (h a ha)⟩

private def selectionAt (b : Cardinal.{0}) : Prop :=
  ∀ f : b.ord.ToType → ℕ → ℕ, Function.Injective f → (∀ i, StrictMono (f i)) →
    (∀ i j, i < j → EventuallyLeNat (f i) (f j)) → (∀ g, ∃ i, ¬ EventuallyLeNat (f i) g) →
    SelectionPrinciples.SOne (SelectionPrinciples.gammaCovers (DiagonalScale.space f))
      (SelectionPrinciples.gammaCovers (DiagonalScale.space f))

/-- Under CH there is a bounding-scale space failing S₁(Γ, Γ). -/
public theorem not_op2634_of_ch (hCH : continuum.{0} = aleph 1) :
    ¬TsabanBScaleSpaceSatisfiesS1GammaGamma := by
  intro h
  change selectionAt OpenProblems.boundingNumber at h
  rw [eq_bounding] at h
  unfold selectionAt at h
  have hb : CardinalCharacteristics.boundingNumber = 𝔠 :=
    boundingNumber_le_continuum.antisymm (hCH.le.trans aleph_one_le_boundingNumber)
  obtain ⟨f, m, r, hf, hi, hlt, hu, hm, hr, he⟩ := DiagonalScale.exists_scale hb
  apply DiagonalScale.not_gamma_gamma f m r hm hr he
  refine h f hf hi (fun a b hab ↦ eventually_atTop.mp ((hlt a b hab).mono fun _ hn ↦ hn.le)) ?_
  intro g
  by_contra! hg
  apply hu
  refine ⟨g, ?_⟩
  rintro _ ⟨a, rfl⟩
  exact eventually_atTop.mpr (hg a)

end TopologyByExample.OpenProblems.Resolved
