/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Edges
import TopologyByExample.Forcing.VariableLadders.Checks
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Expressing the ladder witness by one sentence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open TreePoset FormulaMeta

private def raw (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ E ∈ V, ∃ L ∈ V, ∃ F ∈ V,
    (Edges.mk E L F).Checks V ∧
    (∀ A ∈ V, A ⊆ aleph1In V →
      ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) ZFSet.omega g ∧ (Edges.mk E L F).Separates A g) ∧
    ¬ ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) ZFSet.omega g ∧ (Edges.mk E L F).SeparatesAll g

/-- A single sentence expresses the existence of the weighted ladder system. -/
theorem WitnessIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ WitnessIn V := by
  have hu : Uniform.{0} fun V _ _ ↦ raw V := by
    unfold raw Edges.Checks Edges.Separates Edges.SeparatesAll Edges.tip Edges.cut
    dsimp only
    uform_auto
  obtain ⟨φ, hs, h⟩ := HasSentence.of_uniform (P := raw) hu
  refine ⟨φ, hs, fun V _ ↦ (h V).trans ?_⟩
  constructor
  · rintro ⟨E, he, L, hl, F, hf, hv, ha⟩
    exact ⟨_, hv.valid he hl hf, ha⟩
  rintro ⟨D, hv, ha⟩
  exact ⟨_, hv.index_mem, _, hv.ladder_mem, _, hv.cuts, hv.checks, ha⟩

end TopologyByExample.Forcing.VariableLadders
