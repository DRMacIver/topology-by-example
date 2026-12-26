/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Grading
public import TopologyByExample.Forcing.Capture.Signs.Small.SampleArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.HasValue
import TopologyByExample.Forcing.Boolean.Language
import TopologyByExample.Forcing.Boolean.Expressions

/-!
# Boolean tests on a named exam

The numerical language represents every arithmetic test on the decoded
exam, in particular the error bound for a finite rational approximation.
Compile the test once and evaluate it in the Boolean completion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language Walsh ForcingPoset TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : Language.{u}} {t : ZFSet.{u}}

/-- Reading an arithmetic assertion on the exam decoded at one parameter. -/
theorem exam_value (hs : Stored M.carrier m.space m.tests) (ht : t ∈ M.carrier)
    (e : P.Name) {R : Exam ℕ → Prop}
    (hr : m.Arith fun _ f (_ : ℕ) ↦ R (m.realAt f 0)) :
    HasValue fun x : P.Generics ↦ R (exam (e.eval x.property) t) := by
  obtain ⟨A, ha, k, hk, he⟩ := uniform_arith hs lookup hr
  let ρ := Name.env [P.checkName hk, e, P.checkName ht]
  have h : Uniform.{u} fun _ _ r ↦ A (r 0) (input (r 1) (r 2) ∅ (r 2) ∅) ∅ := by
    unfold input
    uform [ha.use]
  refine ⟨P.boolean ρ _ h, fun x ↦ ?_⟩
  rw [point_boolean]
  simp only [ρ, Name.env_zero, Name.env_succ, Name.eval_checkName]
  have hh := he _ (total m (input (e.eval x.property) t ∅ t ∅)) 0
  rw [exam_read] at hh
  exact hh

/-- Boolean comparison with the coefficients of a fixed finite rational series. -/
theorem trim_value [Numerical m] (hs : Stored M.carrier m.space m.tests) (ht : t ∈ M.carrier)
    (e : P.Name) (r n : ℕ) (p : RationalCode ℕ) (q : Fraction) :
    HasValue fun x : P.Generics ↦
      Trims (matrix (exam (e.eval x.property) t) r n) (coefficients p) (fraction q) :=
  exam_value hs ht e (R := fun A ↦ Trims (matrix A r n) (coefficients p) (fraction q))
    (((Scalar.realAt m 0).matrix (Fn.const r) (Fn.const n)).trims
      (Fn.const p).coefficients (Scalar.of_fraction (Fn.const q)))

end TopologyByExample.Forcing.CaptureSmall.Program
