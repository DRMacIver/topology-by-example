/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Main

/-!
# TBE-OP-1341 under the Dow–Eisworth hypotheses

Apply the topological reduction to the conjunction from Dow and Eisworth,
*CH and the Moore–Mrowka problem*. The implication does not certify the model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.T5Radial

open CompactHausdorff.Radiality FrontierMined SpmAndArxivSurveys

/-- The countable part only needs sequentiality on separable countably tight
completely normal compacta. -/
theorem of_separation (h : Separation ∧ SeparableSequentiality) :
    ¬ ChZfcBoundary03NotRadialAndT5 := by
  rintro ⟨X, t, hc, ht, hn, hs⟩
  exact hn (radial h.1 h.2)

/-- The strict power inequality and the Moore–Mrówka assertion suffice. -/
theorem of_power_gap (h : (2 : Cardinal.{0}) ^ ℵ₁ ≠ 𝔠 ∧
    ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X],
      CountablyTightSpace X → SequentialSpace X) :
    ¬ ChZfcBoundary03NotRadialAndT5 :=
  of_separation ⟨Or.inl h.1, by intro X t hc ht hn hs; exact h.2 X⟩

/-- The Dow–Eisworth statement in the catalogue implies the negative side of TBE-OP-1341. -/
theorem of_dow_eisworth (h : DowEisworthCompactCountablyTightSequentialUnderCh) :
    ¬ ChZfcBoundary03NotRadialAndT5 :=
  of_power_gap ⟨(h.1.trans_lt (cantor _)).ne', h.2⟩

end TopologyByExample.OpenProblems.Resolved.T5Radial
