/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Model
public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Axioms.Independence.CH

/-!
# Consistency of the large matrix with CH

The corresponding sentence quantifies only over sets and functions of the model,
including finite tests on its second uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

open TreePoset CaptureFormula FormulaMeta

private theorem tests_term : Term.{u} fun V _ _ ↦ tests V (aleph2In V) := by
  have h : Term.{u} fun V _ _ ↦ finSubsetsIn V (bits (aleph2In V)) := by
    refine ⟨fun _ _ _ _ ↦ finSubsetsIn_mem (bits_mem aleph2In_mem),
      .eq_value (F := fun V _ ↦ finSubsetsIn V (bits (aleph2In V)))
        (fun _ _ ↦ finSubsetsIn_mem (bits_mem aleph2In_mem)) ?_⟩
    have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ bits (aleph2In V) ∧ IsFiniteIn V (ρ 0) := by
      unfold bits
      uform_auto
    refine h.of_iff fun V _ ρ hρ ↦ ?_
    rw [mem_finSubsetsIn (bits_mem aleph2In_mem)]
    exact ⟨fun e ↦ ⟨hρ 0, e⟩, And.right⟩
  exact term_prod h h

theorem sentence : HasSentence.{u} fun V _ ↦ CHIn V ∧ InModel V (aleph2In V) := by
  apply HasSentence.of_uniform
  unfold InModel Hits EqOn line left right
  uform_auto [tests_term]

/-- A matrix of size ℵ₂ admitting single selections, together with CH. -/
def Principle : Prop :=
  Cardinal.continuum.{0} = Cardinal.aleph 1 ∧
  InModel (Set.univ : Set ZFSet.{0}) (aleph2In (Set.univ : Set ZFSet.{0}))

/-- A model of the selection principle. -/
def consistent : ConsistentWithZFC Principle :=
  Classical.choice (HasSentence.consistent sentence (and_congr_left fun _ ↦ chIn_univ_iff)
    exists_model)

end TopologyByExample.Forcing.CoverRows
