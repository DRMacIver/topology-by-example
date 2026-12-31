/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Uniform
public import TopologyByExample.Forcing.Certificates.Sentence

/-!
# Forcing a statement with no parameters

A statement already expressed by a sentence can be used in a larger uniform
predicate. Conversely, a uniform predicate with unused environment can be forced
over a varying poset without introducing any free names. In particular one can
choose a poset by specifying the theory of its generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TreePoset.Uniform

open TransitiveModel CaptureFormula

variable {Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], Prop}

/-- Interpret a sentence at any assignment of the free variables. -/
theorem of_sentence {φ : ZFFormula} (hs : φ.IsSentence)
    (h : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], Satisfies V φ ↔ Φ V) :
    Uniform fun V _ _ ↦ Φ V :=
  ⟨φ, fun V _ ρ _ ↦ (realize_of_isSentence hs ρ).trans (h V)⟩

theorem of_hasSentence (h : HasSentence Φ) : Uniform fun V _ _ ↦ Φ V :=
  of_sentence h.choose_spec.1 h.choose_spec.2

variable (h : Uniform fun V _ _ ↦ Φ V)

/-- In the order on `A` coded by `L`, the condition `p` forces the statement `Φ`. -/
@[expose] def ForcesStatement (V : Set ZFSet.{u}) (A L p : ZFSet.{u}) : Prop :=
  h.Forced V A L p (fun _ ↦ ∅)

/-- Inside a forcing assertion the inner poset and its condition may be terms. -/
theorem forcesStatement {A L p : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : Term A) (hl : Term L) (hp : Term p) :
    Uniform fun V _ ρ ↦ h.ForcesStatement V (A V ρ) (L V ρ) (p V ρ) :=
  h.forced_terms ha hl hp (.last .empty)

/-- The top condition forces a statement just when it holds in every generic extension. -/
theorem forcesStatement_iff {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    h.ForcesStatement M.carrier P.P P.le P.one ↔
      ∀ G (hg : IsGeneric P G), Φ (M.extend P hg).carrier :=
  h.forced_top_iff (fun _ ↦ empty_mem _) (fun _ ↦ isName_empty _)

end TopologyByExample.Forcing.TreePoset.Uniform
