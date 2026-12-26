/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Basic
public import TopologyByExample.Forcing.Boolean.Joint.Transport

/-!
# Questions on marked objects

A question refers to labels. The same question can be asked after
translating its labels along an arrow, even when the new names are
different codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open CategoryTheory

/-- A test is independent of any particular codes for the marks.
An unused position is filled by the canonical name for the empty set. -/
structure Question (L : Type) where
  /-- Which answer to ask for. -/
  sign : Bool
  /-- The unsigned formula. -/
  formula : ZFFormula
  /-- The label supplying each parameter, if any. -/
  env : ℕ → Option L

/-- Substitute labels in a test. -/
def Question.map {L K : Type} (k : L → K) (q : Question L) : Question K :=
  ⟨q.sign, q.formula, Option.map k ∘ q.env⟩

variable {M : CTM.{u}} (X : Marked M) {Y : Marked M}

/-- Supply a ground name for a parameter. -/
def resolve : Option X.Label → ZFSet.{u}
  | none => check X.poset.one ∅
  | some a => X.name a

theorem resolve_mem : ∀ a, X.resolve a ∈ M.carrier
  | none => check_mem X.poset.one_mem (TransitiveModel.empty_mem _)
  | some a => X.mem a

theorem resolve_valid : ∀ a, IsName X.poset.P (X.resolve a)
  | none => isName_check X.poset.one_mem_P ∅
  | some a => X.valid a

/-- Instantiate a test with the selected names. -/
def request (q : Question X.Label) : Joint.Request X.poset :=
  ⟨q.sign, q.formula, X.resolve ∘ q.env, fun n => X.resolve_mem (q.env n),
    fun n => X.resolve_valid (q.env n)⟩

/-- One Boolean value for all the tests together. -/
def certificate (qs : List (Question X.Label)) : X.poset.completion :=
  Joint.value (qs.map X.request)

variable {X} (f : X ⟶ Y)

theorem Hom.eval_resolve {H} (hh : IsGeneric Y.poset H) (a : Option X.Label) :
    val (f.base.preimage H) (X.resolve a) = val H (Y.resolve (a.map f.labels)) := by
  cases a with
  | none =>
    simp only [Option.map_none, resolve, val_check (f.base.preimage_isGeneric hh).one_mem,
      val_check hh.one_mem]
  | some a => exact f.eval hh a

end TopologyByExample.Forcing.Marked
