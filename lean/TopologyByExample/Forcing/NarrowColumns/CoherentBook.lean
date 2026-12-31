/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.Tall.Test
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Bookkeeping for an iteration preserving a fixed Souslin tree

Test the proposed relation in the intermediate extension. Use it if it
is a ccc preorder with top zero and its product with the fixed tree is ccc.
Otherwise take the full relation. The product test is the indexed-family
criterion of `HechlerSouslin.Admissible`.

The formula for linkedness is adapted from Claude (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel HechlerSouslin

/-- The relations accepted when preserving the tree `S`. -/
@[expose] def TreeAccept (S W : ZFSet.{u}) (N : Set ZFSet.{u}) (R : ZFSet.{u}) : Prop :=
  Accept N W W R ∧ Linked N S W R

variable {M : CTM.{u}} {I : FSFrame M.carrier} {raw S : ZFSet.{u}}

/-- The iteration checks products against a fixed tree. -/
abbrev TreeBook (I : FSFrame M.carrier) (S : ZFSet.{u}) {book : ZFSet.{u}}
    (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book) (raw : ZFSet.{u}) : Prop :=
  TestBook I (fun N R ↦ Linked N S I.W R) hb hbf raw

/-- Build the iteration by testing for a ccc product. -/
theorem exists_treeBook (hW : I.W = aleph1In M.carrier)
    (hS : S ∈ M.carrier) (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc I.L I.names raw) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      TreeBook I S hb hbf raw :=
  exists_testBook (fun S W N R ↦ Linked N S W R) pureFormula_linked hW hS hr hrf

end TopologyByExample.Forcing.Tall

assert_standard_axioms TopologyByExample.Forcing.Tall.exists_treeBook
