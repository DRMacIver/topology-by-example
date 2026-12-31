/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Model
public import TopologyByExample.OpenProblems.Resolved.CoverRows.Certificate
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Consistency of the triangular matrix

All quantifiers range over sets of the model. Both uncountable cardinals are
preserved by the forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

open TreePoset CaptureFormula FormulaMeta

private theorem finite_sets
    {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) : Term fun V _ ρ ↦ finSubsetsIn V (t V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ finSubsetsIn V (ρ 0) := by
    refine ⟨fun _ _ _ h ↦ finSubsetsIn_mem (h 0), ?_⟩
    have hp : Uniform.{u} fun V _ ρ ↦ ∀ x ∈ V,
        x ∈ ρ 0 ↔ x ⊆ ρ 1 ∧ IsFiniteIn V x := by uform_auto
    refine hp.of_iff fun V _ ρ hρ ↦ ⟨fun ht ↦ ?_, fun e x hx ↦ ?_⟩
    · refine ZFSet.ext fun x ↦ ?_
      rw [mem_finSubsetsIn (hρ 1)]
      exact ⟨fun h ↦ ⟨trans (hρ 0) h, (ht x (trans (hρ 0) h)).mp h⟩,
        fun h ↦ (ht x h.1).mpr h.2⟩
    change ρ 0 = finSubsetsIn V (ρ 1) at e
    rw [e, mem_finSubsetsIn (hρ 1), and_iff_right hx]
  exact h.substitute (.last ht)

theorem sentence : HasSentence.{u} fun V _ ↦ InModel V (aleph2In V) (aleph1In V) := by
  apply HasSentence.of_uniform
  unfold InModel bits EqOn line
  uform_auto [finite_sets]

/-- The matrix principle for finite sets of ordinals below ω₂. -/
def Principle : Prop :=
  InModel (Set.univ : Set ZFSet.{0}) (aleph2In Set.univ) (aleph1In Set.univ)

/-- The triangular matrix principle is consistent with ZFC. -/
def consistent : ConsistentWithZFC Principle :=
  Classical.choice (HasSentence.consistent sentence Iff.rfl exists_model)

end TopologyByExample.Forcing.Triangle
