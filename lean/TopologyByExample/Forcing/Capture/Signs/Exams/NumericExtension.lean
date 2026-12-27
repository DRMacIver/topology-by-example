/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Material
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Arithmetic

/-!
# Extending the arithmetic language

Enlarging the algebra of tests leaves the finite objects and the
arithmetic operations on them unchanged. The size of the new algebra
is unrestricted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Language

open Capture.Trace

variable {m : Language.{u}} {B : ZFSet.{u}}

/-- The language with the same parameter space and objects but more tests. -/
def enlarge (m : Language.{u}) (a : Algebra m.space B) (h : m.tests ⊆ B) : Language.{u} :=
  ⟨m.space, B, a, h m.naturals, m.objects, h m.known, m.domain, m.finite⟩

/-- All required arithmetic operations still have tests. -/
theorem numerical_enlarge [Numerical m] (a : Algebra m.space B) (h : m.tests ⊆ B) :
    Numerical (m.enlarge a h) := by
  constructor
  · intro f hf
    obtain ⟨R, hr, he⟩ := Arith.eval (Numerical.prim (m := m) f hf) m.visible_zero
    have hr' : Binary m.space B R := fun e he ↦ h (hr e he)
    exact Arith.start (m := m.enlarge a h) hr' he
  exact fun e he ↦ h (Numerical.size (m := m) e he)

end TopologyByExample.Forcing.CaptureSmall.Language
