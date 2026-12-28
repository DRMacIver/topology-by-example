/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsRange
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax

/-!
# A single maximal trace on codes of finite paths

The cut condition on the selected walks may fail for finitely many walks
at each fixed ordinal. All labels in a walk may already be below that cut.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Walk

open IntervalOrder

/-- The finite walks on the countable trace, specified without reference to forcing. -/
@[expose] def Routes (V : Set ZFSet.{u}) (w O T : ZFSet.{u}) : Prop :=
  ∃ W ∈ V, ∃ C ∈ V, C ⊆ w ∧
    (∀ k ∈ w, ∃ m ∈ w, ∀ n ∈ w, ZFSet.pair k n ∈ W → n ∈ m) ∧
    (∀ m ∈ w, ∃ b ∈ w, ∀ k ∈ C, b ∈ k → High w W k m) ∧
    (∀ x ∈ O, ∀ y ∈ O, y = insert x x → ∃ b ∈ w, ∀ k ∈ C, b ∈ k → Good w T W k x y) ∧
    (∀ i ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ k ∈ C ∧ ¬ Low w T W k i) ∧
    ∀ X ∈ V, X ⊆ C → (∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ k ∈ X) →
      ∃ i ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ k ∈ X ∧ Low w T W k i

/-- The statement about paths in a transitive model. -/
@[expose] def Routed (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, Strict ZFSet.omega (aleph1In M) T ∧ Split M ZFSet.omega (aleph1In M) T ∧
    Routes M ZFSet.omega (aleph1In M) T

open MillerSyntax CanjarIteration

private def formula : Body.{0} := fun M w O _ _ _ _ ↦
  ∃ T ∈ M, Strict w O T ∧ Split M w O T ∧ Routes M w O T

private theorem expressible : Expressible formula := by
  unfold Expressible formula Strict Split Valid Trace Club Routes Good High Low Pass
  repeat' first
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isSucc _ _).toPureFormula
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_

/-- A closed sentence for the increasing tower, separation and finite walks. -/
theorem sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ Routed M :=
  MillerSyntax.closed expressible Routed (fun _ ↦ Iff.rfl)

end Walk

end TopologyByExample.Forcing.Dow
