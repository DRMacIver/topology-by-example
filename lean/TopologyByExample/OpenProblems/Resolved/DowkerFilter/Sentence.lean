/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Statement
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.PointChains.Formula.Terms
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for the directed matrix principle

Countable partial maps are uniform terms. This allows the test for
fresh coordinates and its conclusion to be expressed by a sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open TransitiveModel

open TreePoset CaptureFormula
open PointProduct.Single.Formula (term_fst term_snd)

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

private theorem term_partial (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ cntPartialFunsIn V (t V ρ) (s V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ cntPartialFunsIn V (ρ 0) (ρ 1) := by
    refine Term.of_mem (fun _ _ _ h ↦ cntPartialFunsIn_mem (h 0) (h 1)) ?_
    have hp : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ ZFSet.prod (ρ 1) (ρ 2) ∧
        IsFunction (ρ 0) ∧ IsCountableIn V (dom (ρ 0)) := by uform_auto
    exact hp.of_iff fun _ _ _ h ↦
      (and_iff_right (h 0)).symm.trans (mem_cntPartialFunsIn (h 1) (h 2)).symm
  exact h.substitute (.cons ht (.last hs))

private theorem ready_formula : Uniform.{u} fun _ _ ρ ↦ Ready (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Ready Fires
  uform_auto [term_fst, term_snd]

/-- The hypothesis on the matrix holds uniformly in transitive models. -/
theorem matrix_sentence : HasSentence MatrixIn.{0} :=
  HasSentence.of_uniform (by
    unfold MatrixIn Many SmallIn records keys Allow Avoids
    uform_auto [term_partial, ready_formula])

end TopologyByExample.Forcing.DowkerFilter.Internal
