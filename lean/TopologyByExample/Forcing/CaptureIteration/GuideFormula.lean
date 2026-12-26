/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.GuideRows
public import TopologyByExample.Forcing.CaptureFormula.Membership

/-!
# Expressing a family of guides in a formula

Quantifying over all conditions of the model is sufficient to specify
each guide. In the defining test the condition is known to be internal,
so membership can be expressed by an equivalent predicate on codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns


open CaptureFormula TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D W : ZFSet.{u}}
  {r s : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Work with the internal quantifiers used in a first-order definition. -/
theorem guideRows_iff (hd : D ∈ V) (hw : W ∈ V) (hm : ∀ ⦃d p⦄, d ∈ D → r d p → p ∈ V)
    (he : ∀ d ∈ D, ∀ p ∈ V, s d p ↔ r d p) :
    (∀ d ∈ D, ∀ p ∈ V, p ∈ apply W d ↔ s d p) ↔ GuideRows D W r := by
  constructor
  · intro h d h' p
    have k (hp : p ∈ V) := (h d h' p hp).trans (he d h' p hp)
    exact ⟨fun hp ↦ (k (trans (apply_mem hw (trans hd h')) hp)).mp hp,
      fun hp ↦ (k (hm h' hp)).mpr hp⟩
  exact fun h d h' p hp ↦ (h h').trans (he d h' p hp).symm

/-- The set of finite words, with a variable alphabet. -/
theorem words_term : Term.{u} fun _ _ ρ ↦ finSeqs (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ finSeqs_mem_of_mem (h 0)) ?_
  simp only [mem_finSeqs]
  uform_auto

end TopologyByExample.Forcing.CaptureIteration
