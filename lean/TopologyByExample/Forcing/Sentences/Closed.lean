/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence

/-!
# From a realization theorem to a sentence for a property

The tactic `zf_sentence` proves that a closed formula works for every assignment
in the model. For `HasSentence` it suffices to specialize to the empty assignment.
Use the closure lemmas below to combine the resulting sentences without
unfolding the formulas selected by choice.

This file was written by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- The conjunction of two sentences is a sentence. -/
theorem ZFFormula.IsSentence.and {φ ψ : ZFFormula} (hφ : φ.IsSentence) (hψ : ψ.IsSentence) :
    (φ.and ψ).IsSentence := by
  change max φ.freeBound ψ.freeBound = 0
  rw [hφ, hψ]
  rfl

/-- The negation of a sentence is a sentence. -/
theorem ZFFormula.IsSentence.not {φ : ZFFormula} (hφ : φ.IsSentence) :
    φ.not.IsSentence := hφ

/-- Use `refine HasSentence.of_realize ?_` before `zf_sentence`. -/
theorem HasSentence.of_realize {Q : (M : Set ZFSet.{u}) → [TransitiveModel M] → Prop}
    (h : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (M : Set ZFSet.{u}) [TransitiveModel M] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ Q M)) : HasSentence Q := by
  obtain ⟨φ, hs, hφ⟩ := h
  exact ⟨φ, hs, fun M _ ↦ hφ M _ fun _ ↦ TransitiveModel.empty_mem M⟩

end TopologyByExample.Forcing
