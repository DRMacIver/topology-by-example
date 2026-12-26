/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Spaces.PsiSpectrum

/-!
# A positive case of TBE-OP-3674

The graph family of a bounding scale gives the desired space when the
dominating number is the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.PsiScaleSolution

open Opit1SetTheoretic PsiPartitions CardinalCharacteristics Cardinal

/-- The catalogue's explicit separation clause is pseudonormality. -/
theorem op3674_iff : NyikosPseudonormalPsiLikeCardD ↔
    Realizes CardinalCharacteristics.dominatingNumber := by
  constructor
  · rintro ⟨X, t, D, ht, hl, hf, hc, hd, ho, he, h, hm⟩
    refine ⟨X, t, D, ht, hl, hf, hc, hd, ho, he, ⟨?_⟩, hm⟩
    intro F K hfc hF hK hdis
    obtain ⟨U, V, hu, hv, huv, hfu, hkv⟩ := h F K hF hK hdis hfc
    exact ⟨U, V, hu, hv, hfu, hkv, huv⟩
  rintro ⟨X, t, D, ht, hl, hf, hc, hd, ho, he, h, hm⟩
  refine ⟨X, t, D, ht, hl, hf, hc, hd, ho, he, ?_, hm⟩
  intro F K hF hK hdis hfc
  obtain ⟨U, V, hu, hv, hfu, hkv, huv⟩ := h.out hfc hF hK hdis
  exact ⟨U, V, hu, hv, huv, hfu, hkv⟩

/-- At 𝔡 = ℵ₁ a graph space witnesses the positive side of TBE-OP-3674. -/
theorem op3674 (h : CardinalCharacteristics.dominatingNumber = aleph 1) :
    NyikosPseudonormalPsiLikeCardD :=
  op3674_iff.mpr (realizes_dominatingNumber
    (boundingNumber_le_dominatingNumber.antisymm (h.le.trans aleph_one_le_boundingNumber)))

end TopologyByExample.OpenProblems.Resolved.PsiScaleSolution
