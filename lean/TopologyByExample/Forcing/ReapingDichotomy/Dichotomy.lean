/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Order
public import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# The P-ideal dichotomy as a sentence

The domain is an arbitrary set of the model. Countable families and
countable subsets are both interpreted in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ThinSets TreePoset FormulaMeta

/-- An uncountable set whose countable subsets belong to the given ideal. -/
@[expose] def ThinSets.HasHomogeneous (V : Set ZFSet.{u}) [TransitiveModel V]
    (X I : ZFSet.{u}) : Prop :=
  ∃ B ∈ V, B ⊆ X ∧ ¬ IsCountableIn V B ∧ ∀ A ∈ V, A ⊆ B → IsCountableIn V A → A ∈ I

/-- The P-ideal dichotomy for ideals on every set of the model. -/
@[expose] def PIdealDichotomyIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ X ∈ V, ∀ I ∈ V, IsPIdeal V X I → HasHomogeneous V X I ∨ CountablyCovered V X I

private theorem uniform_isPIdeal : Uniform.{u} fun V _ ρ ↦ IsPIdeal V (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ a ∈ ρ 1, a ⊆ ρ 0) ∧ (∀ a ∈ ρ 1, IsCountableIn V a) ∧
      ∅ ∈ ρ 1 ∧ (∀ x ∈ ρ 0, ∀ a ∈ ρ 1, insert x a ∈ ρ 1) ∧
      (∀ a ∈ ρ 1, ∀ b ∈ ρ 1, a ∪ b ∈ ρ 1) ∧
      (∀ a ∈ V, ∀ b ∈ ρ 1, a ⊆ b → a ∈ ρ 1) ∧
      ∀ B ∈ V, B ⊆ ρ 1 → IsCountableIn V B →
        ∃ c ∈ ρ 1, ∀ b ∈ B, Almost (finSubsetsIn V (ρ 0)) b c := by
    unfold Almost
    uform_auto
  refine h.of_iff fun _ _ _ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨hs, hc, he, ha, hu, hm, hp⟩
    exact ⟨hρ 0, hρ 1, fun a ↦ hs a, fun a ↦ hc a, he, fun x a hx ↦ ha x hx a,
      fun a b haf ↦ hu a haf b, fun a b hv h hb ↦ hm a hv b hb h, fun B ↦ hp B⟩
  · intro h
    exact ⟨fun _ ha ↦ h.sub ha, fun _ ha ↦ h.countable ha, h.empty,
      fun _ hx _ ha ↦ h.adjoin hx ha, fun _ ha _ hb ↦ h.add ha hb,
      fun _ ha _ hb hs ↦ h.mono ha hs hb, fun _ hb ↦ h.upper hb⟩

/-- One closed sentence expresses the P-ideal dichotomy in every transitive model. -/
theorem PIdealDichotomyIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ PIdealDichotomyIn M :=
  HasSentence.of_uniform (by
    unfold PIdealDichotomyIn HasHomogeneous CountablyCovered Orthogonal
    uform_auto [uniform_isPIdeal])

end TopologyByExample.Forcing
