/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Definability.PureNotions

/-!
# An increasing tower with a maximal trace and interval separation

State the requirements as a formula in the membership language with two
parameters, ω and ω₁. Apply the closure argument of MillerPrinciplesSyntax.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel


namespace IntervalOrder

/-- Club in the ordinal O. -/
@[expose] def Club (O C : ZFSet.{u}) : Prop :=
  C ⊆ O ∧ (∀ a ∈ O, ∃ b ∈ C, a ∈ b) ∧
    ∀ a ∈ O, ¬ a = ∅ → (∀ b ∈ a, ∃ c ∈ C, b ∈ c ∧ c ∈ a) → a ∈ C

/-- A nonempty ordinal interval missing C. -/
@[expose] def Valid (O C i : ZFSet.{u}) : Prop :=
  ∃ x ∈ O, ∃ y ∈ O, i = ZFSet.pair x y ∧ x ∈ y ∧
    ∀ z ∈ C, ¬ (x ∈ z ∧ (z ∈ y ∨ z = y))

/-- The natural labels of an ordinal interval. -/
@[expose] def Trace (O T i n : ZFSet.{u}) : Prop :=
  ∃ x ∈ O, ∃ y ∈ O, i = ZFSet.pair x y ∧ ZFSet.pair y n ∈ T ∧ ZFSet.pair x n ∉ T

/-- Ordered, strictly increasing sections of T modulo finite sets. -/
@[expose] def Strict (w O T : ZFSet.{u}) : Prop :=
  (∀ i ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ZFSet.pair i k ∈ T) ∧
    ∀ i ∈ O, ∀ j ∈ O, i ∈ j →
      (∃ m ∈ w, ∀ k ∈ w, m ∈ k → ZFSet.pair i k ∈ T → ZFSet.pair j k ∈ T) ∧
      ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ZFSet.pair j k ∈ T ∧ ZFSet.pair i k ∉ T

/-- The complements restricted to C have no infinite pseudointersection. -/
@[expose] def Escape (M : Set ZFSet.{u}) (w O T : ZFSet.{u}) : Prop :=
  ∃ C ∈ M, C ⊆ w ∧ (∀ i ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ k ∈ C ∧ ZFSet.pair i k ∉ T) ∧
    ∀ x ∈ M, x ⊆ C → (∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ k ∈ x) →
      ∃ i ∈ O, ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ k ∈ x ∧ ZFSet.pair i k ∈ T

/-- Separation of two families of intervals with almost disjoint opposite traces. -/
@[expose] def Split (M : Set ZFSet.{u}) (w O T : ZFSet.{u}) : Prop :=
  ∀ C ∈ M, Club O C → ∀ X ∈ M, ∀ Y ∈ M, (∀ i ∈ X, Valid O C i) →
    (∀ i ∈ Y, Valid O C i) →
    (∀ i ∈ X, ∀ j ∈ Y, ∃ b ∈ w, ∀ n ∈ w, Trace O T i n → Trace O T j n → n ∈ b) →
    ∃ U ∈ M, (∀ i ∈ X, ∃ b ∈ w, ∀ n ∈ w, b ∈ n → Trace O T i n → n ∈ U) ∧
      (∀ i ∈ Y, ∃ b ∈ w, ∀ n ∈ w, b ∈ n → Trace O T i n → n ∉ U)

/-- The joint hypothesis in a transitive model. -/
@[expose] def Joint (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ T ∈ M, Strict ZFSet.omega (aleph1In M) T ∧ Escape M ZFSet.omega (aleph1In M) T ∧
    Split M ZFSet.omega (aleph1In M) T

open MillerSyntax CanjarIteration

private def formula : Body.{0} := fun M w O _ _ _ _ ↦
  ∃ T ∈ M, Strict w O T ∧ Escape M w O T ∧ Split M w O T

private theorem expressible : Expressible formula := by
  unfold Expressible formula Strict Escape Split Valid Trace Club
  repeat' first
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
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
    | with_reducible refine PureFormula.imp ?_ ?_

/-- A closed ZF sentence for the tower, its maximal trace and separation. -/
theorem sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], Satisfies M φ ↔ Joint M :=
  MillerSyntax.closed expressible Joint (fun _ ↦ Iff.rfl)

end IntervalOrder

end TopologyByExample.Forcing.Dow
