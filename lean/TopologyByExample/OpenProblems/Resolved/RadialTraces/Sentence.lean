/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Model
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import all TopologyByExample.Forcing.HechlerIteration.Ground

/-!
# A sentence for the two-family trace principle

Use the closure construction of MillerPrinciplesSyntax for the formula with
parameters ω and ω₁. Only the natural number sections of each relation matter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.Forcing.Dow

open PureDelta0 MillerSyntax Hechler

private def formula : Body.{0} := fun T w O _ _ _ _ ↦
  ∀ B ∈ T, ∀ A ∈ T, (∀ i ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ZFSet.pair i k ∈ B) →
    (∀ i ∈ O, ∀ j ∈ O, i ∈ j → ¬ ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧
      ZFSet.pair i k ∈ B ∧ ZFSet.pair j k ∉ A) →
    ∃ C ∈ T, C ⊆ w ∧ (∀ i ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ZFSet.pair i k ∈ B ∧ k ∈ C) ∧
      ∀ I ∈ T, I ⊆ C → (∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ k ∈ I) →
        ∃ j ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ZFSet.pair j k ∈ A ∧ k ∈ I

private theorem expressible : Expressible formula := by
  have hB := ball.{0} 6 (delta0_often 8 (pair_mem 2 0 4))
  have hA := ball.{0} 6 (ball 7 ((mem 1 0).imp
    (delta0_often 9 ((pair_mem 3 0 5).and (pair_mem 2 0 4).not)).not))
  have hC := (ball.{0} 7 (delta0_often 9 ((pair_mem 2 0 5).and (mem 0 3))))
  have hI := (subset.{0} 0 1).imp ((delta0_often 9 (mem 0 2)).imp
    (bex 8 (delta0_often 10 ((pair_mem 2 0 5).and (mem 0 3)))))
  exact PureFormula.all (PureFormula.all (hB.toPureFormula.imp (hA.toPureFormula.imp
    (PureFormula.ex ((subset 0 8).toPureFormula.and
      (hC.toPureFormula.and
        hI.toPureFormula.all))))))

/-- A closed first-order expression for the trace principle over transitive models. -/
theorem sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ PrincipleIn M :=
  MillerSyntax.closed expressible PrincipleIn (fun _ ↦ Iff.rfl)

end TopologyByExample.Forcing.Dow
