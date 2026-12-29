/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.ThinSets.Rows
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# The thin set principle as a sentence

The ideal and both kinds of small subsets are terms. In particular the
requirements on countable sets are interpreted relative to each model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset CaptureFormula FormulaMeta

namespace ThinSets

private theorem term_ideal : Term.{u} fun V _ ρ ↦ ideal V (ρ 0) (ρ 1) := by
  refine Term.of_mem (fun _ _ _ h ↦ ideal_mem (h 0) (h 1)) ?_
  simp only [ideal, ZFSet.mem_sep, Thin]
  uform_auto

/-- The hypotheses on a relation for adding an uncountable thin set. -/
theorem uniform_admits : Uniform.{u} fun V _ ρ ↦ Admits V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ i ∈ ρ 0, ZFSet.pair i i ∈ ρ 1) ∧
      (∀ A ∈ cntSubsetsIn V (ideal V (ρ 0) (ρ 1)),
        ∃ d ∈ ideal V (ρ 0) (ρ 1), ∀ a ∈ A, Almost (finSubsetsIn V (ρ 0)) a d) ∧
      (∀ c ∈ cntSubsetsIn V (ρ 0), ¬ Covered (finSubsetsIn V (ρ 0)) (ρ 1) c →
        ∃ d ∈ ideal V (ρ 0) (ρ 1), d ⊆ c ∧ d ∉ finSubsetsIn V (ρ 0)) ∧
      ∀ b ∈ powersetIn V (ρ 0), ¬ IsCountableIn V b →
        ∃ c ∈ cntSubsetsIn V (ρ 0), c ⊆ b ∧ ¬ Covered (finSubsetsIn V (ρ 0)) (ρ 1) c := by
    unfold Almost Covered
    uform_auto [term_ideal]
  exact h.of_iff fun _ _ _ _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩,
    fun h ↦ ⟨h.self, h.upper, h.thin, h.uncovered⟩⟩

end ThinSets

/-- One closed formula states the thin set principle in every transitive model. -/
theorem ThinSetPrincipleIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ ThinSetPrincipleIn M) :=
  HasSentence.of_uniform (by
    unfold ThinSetPrincipleIn realsIn ThinSets.HasThinSet ThinSets.Thin
    uform_auto [ThinSets.uniform_admits])

end TopologyByExample.Forcing
