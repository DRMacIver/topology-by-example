/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.Theorems.LeafBundle033

/-!
# Comparing punctures of βℕ and its remainder under CH

Transport nonnormality from the canonical remainder to the free ultrafilter presentation,
then combine it with the puncture theorem for the entire compactification.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.PuncturedComparisonsCH

open SpecialPoints Solutions SpmAndArxivSurveys FrontierMined
open scoped Cardinal

private theorem puncture (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) (p : BetaNatRemainder) :
    ¬ NormalSpace {x : BetaNatRemainder // x ≠ p} := by
  intro hn
  have : NormalSpace (Punctured p) := hn
  exact StoneCechRemainder.not_normalSpace_puncture_of_ch hc _
    (puncturedHomeomorph TbeOp2653.remainderHomeomorph p).normalSpace

/-- TBE-OP-1746 holds under CH because both punctures are nonnormal. -/
theorem comparison (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    HartVanMillNonNormalityPuncturedRemainderEquivBetaNat :=
  fun p => ⟨fun _ => AgySetTheoryWave12C.puncturedBetaNatAlwaysNonNormal_of_ch hc p,
    fun _ => puncture hc p⟩

/-- TBE-OP-2599 holds under CH for arbitrary deleted points. -/
theorem weak_point (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) : WeakPPointDeletionNormal :=
  fun p _ _ => puncture hc p

end TopologyByExample.OpenProblems.Resolved.PuncturedComparisonsCH
