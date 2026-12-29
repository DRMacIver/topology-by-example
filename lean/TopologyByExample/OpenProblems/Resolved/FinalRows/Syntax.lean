/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Hypothesis
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.PointChains.Formula.Terms
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for the matrix principle

Finite partial functions and the family of all accessible lists are
uniform terms. Ordered pair projections then suffice to express the
simultaneous tests on rows and the requested vertical patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel

open TreePoset CaptureFormula
open PointProduct.Single.Formula (term_fst term_snd)

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

private theorem term_partial (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ finPartialFunsIn V (t V ρ) (s V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ finPartialFunsIn V (ρ 0) (ρ 1) := by
    refine Term.of_mem (fun _ _ _ h ↦ finPartialFunsIn_mem (h 0) (h 1)) ?_
    have hp : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ ZFSet.prod (ρ 1) (ρ 2) ∧
        IsFunction (ρ 0) ∧ IsFiniteIn V (dom (ρ 0)) := by uform_auto
    exact hp.of_iff fun _ _ _ h ↦
      (and_iff_right (h 0)).symm.trans (mem_finPartialFunsIn (h 1) (h 2)).symm
  exact h.substitute (.cons ht (.last hs))

private theorem term_lists (ht : Term t) :
    Term fun V _ ρ ↦ lists V (t V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ lists V (ρ 0) := by
    refine Term.of_mem (fun _ _ _ h ↦ lists_mem (h 0)) ?_
    have hp : Uniform.{u} fun V _ ρ ↦
        ρ 0 ∈ cntSubsetsIn V (ZFSet.prod ZFSet.omega (ρ 1)) ∧ Accessible (ρ 1) (ρ 0) := by
      unfold Accessible
      uform_auto [term_fst, term_snd]
    exact hp.of_iff fun _ _ _ _ ↦ by rw [lists, ZFSet.mem_sep]
  exact h.substitute (.last ht)

private theorem valid_formula : Uniform.{u} fun _ _ ρ ↦ Valid (ρ 0) (ρ 1) (ρ 2) := by
  unfold Valid Eligible Active Hit Contains
  uform_auto [term_fst, term_snd]

/-- All three requirements on the matrix are expressed by one sentence. -/
theorem matrix_sentence : HasSentence MatrixIn.{0} :=
  HasSentence.of_uniform (by
    unfold MatrixIn Records Contains assignments patterns
    uform_auto [term_fst, term_snd, term_partial, term_lists, valid_formula])

end TopologyByExample.Forcing.FinalRows
