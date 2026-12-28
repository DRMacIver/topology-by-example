/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Uniform
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.VariableCode

/-!
# Arithmetic of the selected variables in an exam

Index a list by the original variables and the variables supporting
the large monomials. The positions on this list are arithmetic in
the exam. Two formulas will select variables and their coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Language Walsh

namespace Language

variable {m : Language.{u}} [Numerical m]
  {A : ZFSet.{u} → Oracle.{u} → Exam ℕ}

/-- Selected positions, including the given basis. -/
theorem Scalar.positions (ha : m.Scalar A) :
    m.Fn fun t f (p : ℕ × ℕ) ↦ selectVar id (Language.matrix (A t f) p.1) p.2 :=
  Expansion.selectVar (F := fun t f i ↦ Language.matrix (A t f) i) (u := fun _ _ _ ↦ id)
    (ha.matrix Simple.id.fst.fn Simple.id.snd.fn) Simple.id.snd.fn

end Language

namespace Program

/-- Formulas for a variable position and a rational comparison respectively. -/
structure Selection where
  /-- The graph of the selected position. -/
  graph : Op.{u}
  /-- A comparison with a coefficient read at a selected set. -/
  cut : Op.{u}
  /-- The first formula works in every model. -/
  position : Routine graph
  /-- The second formula works in every model. -/
  coefficient : Routine cut

namespace Selection

variable (a : Selection.{u})

/-- The n-th entry of the selected list for row i is j. -/
def atIndex (k e t i n j : ZFSet.{u}) :=
  a.graph (unpack k).1 (input e t ∅ t ∅) (ZFSet.pair (ZFSet.pair i n) j)

end Selection

end Program

end TopologyByExample.Forcing.CaptureSmall
