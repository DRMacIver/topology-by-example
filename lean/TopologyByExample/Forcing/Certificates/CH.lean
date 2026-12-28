/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Cohen.NotCH
public import TopologyByExample.Forcing.Collapse.CH
public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.Sentences.Cardinals

/-!
# Independence of the continuum hypothesis

ZFC neither proves nor refutes the continuum hypothesis, by soundness and the two models obtained by
forcing.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- `ZFC` does not prove `CH` (by Cohen forcing + soundness). -/
theorem not_provable_zfc_ch : ¬ Provable zfcTheory chSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_CH.{0}
    ⟨M, fun hs ↦ h (satisfies_chSentence_iff.mp hs)⟩

/-- `ZFC` does not prove `¬ CH` (by `σ`-closed collapse forcing + soundness). -/
theorem not_provable_zfc_not_ch : ¬ Provable zfcTheory (.not chSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_ch_constructible.{0}
    ⟨M, satisfies_chSentence_iff.mpr h⟩

/-- **Independence of the Continuum Hypothesis from `ZFC`:** neither `CH` nor `¬ CH` is
provable in first-order logic from `zfcTheory`. -/
theorem ch_independent_of_zfc :
    ¬ Provable zfcTheory chSentence ∧ ¬ Provable zfcTheory (.not chSentence) :=
  ⟨not_provable_zfc_ch, not_provable_zfc_not_ch⟩

end TopologyByExample.Forcing
