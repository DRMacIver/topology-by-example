/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Properties
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# First-order sentences for free sets and the existence of a covering algebra

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open TreePoset FormulaMeta

theorem FreeBlocksIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ FreeBlocksIn V := by
  have hu : Uniform.{0} fun V _ _ ↦ FreeBlocksIn V := by
    unfold FreeBlocksIn IsCofinalAleph1In Blocks Block Misses
    uform_auto
  exact HasSentence.of_uniform (P := FreeBlocksIn) hu

private def raw (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ X ∈ V, ∃ B ∈ V, ∃ H ∈ V, X ∈ B ∧ (∀ b ∈ B, b ⊆ X) ∧ ∅ ∈ B ∧
    (∀ b ∈ B, ∀ c ∈ B, b ∪ c ∈ B) ∧ (∀ b ∈ B, ∀ c ∈ B, b \ c ∈ B) ∧
    ZFSet.IsFunc (aleph1In V) B H ∧
    (∀ i ∈ aleph1In V, ∀ F ∈ finSubsetsIn V (aleph1In V), (∀ j ∈ F, i ∈ j) →
      ¬ Covers H F (apply H i)) ∧
    ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
      ∀ f ∈ V, ZFSet.IsFunc J B f → (∀ i ∈ J, apply f i ⊆ apply H i) → HasCover V J f

theorem LabelsIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ LabelsIn V := by
  have hu : Uniform.{0} fun V _ _ ↦ raw V := by
    unfold raw IsCofinalAleph1In HasCover Covers
    uform_auto
  obtain ⟨φ, hs, h⟩ := HasSentence.of_uniform (P := raw) hu
  refine ⟨φ, hs, fun V _ ↦ (h V).trans ?_⟩
  constructor
  · rintro ⟨X, hx, B, hb, H, hh, ht, hs, he, hu, hd, hf, ha, hc⟩
    exact ⟨X, hx, B, hb, H, hh, ⟨ht, hs, he, hu, hd, hf, ha⟩, hc⟩
  · rintro ⟨X, hx, B, hb, H, hh, a, hc⟩
    exact ⟨X, hx, B, hb, H, hh, a.top, a.sub, a.bot, a.union, a.diff, a.func, a.free, hc⟩

end TopologyByExample.Forcing.LabelCovers
