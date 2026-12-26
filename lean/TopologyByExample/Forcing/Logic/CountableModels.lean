/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ZFC

/-!
# Unprovability from countable transitive models

If a sentence fails in some countable transitive model of ZFC, then ZFC does not prove it; if it
holds in one, then ZFC does not refute it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

/-- If a closed sentence `φ` fails in some countable transitive model of ZFC, then `ZFC` does not
prove `φ`. -/
theorem not_provable_zfc_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, ¬ Satisfies M.carrier φ) :
    ¬ Provable zfcTheory φ := by
  intro hprov
  obtain ⟨M, hnot⟩ := h
  exact hnot (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory)

/-- If a closed sentence `φ` holds in some countable transitive model of ZFC, then `ZFC` does not
prove `¬ φ` (i.e., `φ` is consistent with `ZFC`). -/
theorem not_provable_zfc_not_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, Satisfies M.carrier φ) :
    ¬ Provable zfcTheory (.not φ) := by
  intro hprov
  obtain ⟨M, hsat⟩ := h
  exact (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory) hsat

end TopologyByExample.Forcing
