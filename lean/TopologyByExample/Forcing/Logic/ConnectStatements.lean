/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Logic.Statement

/-!
# Building statements with a fixed interpretation

These operations retain the actual first-order connectives in the
sentence, including when another equivalent reading is supplied.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Statement

variable {Q R : ZFProperty.{u}} (p : Statement Q) (q : Statement R)

/-- Change the reading, retaining the very same sentence. -/
def congr (h : ∀ M [TransitiveZF M], Q M ↔ R M) : Statement R :=
  ⟨p.sentence, p.closed, fun M _ ↦ (p.iff_satisfies M).trans (h M)⟩

/-- Disjoin the sentences and their interpretations. -/
protected def or : Statement (fun M _ ↦ Q M ∨ R M) where
  sentence := .or p.sentence q.sentence
  closed := by
    change max p.sentence.freeBound q.sentence.freeBound = 0
    rw [p.closed, q.closed]
    rfl
  iff_satisfies M _ := (realize_or _ _ _ _).trans
    (or_congr (p.iff_satisfies M) (q.iff_satisfies M))

/-- Form the implication between the two interpreted sentences. -/
protected def imp : Statement (fun M _ ↦ Q M → R M) where
  sentence := .imp p.sentence q.sentence
  closed := by
    change max p.sentence.freeBound q.sentence.freeBound = 0
    rw [p.closed, q.closed]
    rfl
  iff_satisfies M _ := (realize_imp _ _ _ _).trans
    (imp_congr (p.iff_satisfies M) (q.iff_satisfies M))

/-- Form the equivalence of the two interpreted sentences. -/
protected def iff : Statement (fun M _ ↦ Q M ↔ R M) :=
  ((p.imp q).and (q.imp p)).congr fun _ _ ↦ iff_iff_implies_and_implies.symm

/-- A closed tautology for empty lists of statements. -/
protected def trivial : Statement.{u} (fun _ _ ↦ True) where
  sentence := .all (.eq 0 0)
  closed := rfl
  iff_satisfies _ _ := (realize_all _ _ _).trans (iff_true_intro fun _ _ ↦ rfl)

/-- Combine an arbitrary list of model assertions into a single sentence. -/
def all {ι : Type*} {P : ι → ZFProperty.{u}} (s : ∀ i, Statement (P i)) :
    ∀ l : List ι, Statement (fun M _ ↦ ∀ i ∈ l, P i M)
  | [] => Statement.trivial.congr fun _ _ ↦ by simp
  | i :: l => ((s i).and (all s l)).congr fun _ _ ↦ by simp

end TopologyByExample.Forcing.Statement
