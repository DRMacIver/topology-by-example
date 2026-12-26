/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Targets.Promise

/-!
# A single formula for marked conditions

The points of the order are the tagged pairs of countable sets
meeting the promise, antichain, watch and room requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel TreePoset CaptureFormula CaptureIteration
open CaptureCanonical (definable)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n o p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The variable-order form of the constraints on the marks. -/
def SuitableTest (V : Set ZFSet.{u}) [TransitiveModel V] (B L A a F : ZFSet.{u}) :=
  Within A a ∧ Apart a ∧
    (∀ c ∈ a, ∃ Z ∈ F, ∀ p ∈ B, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t →
      ∃ d ∈ t, SameTree c d) ∧
    ∃ α ∈ aleph1In V, Bound a α ∧ ∀ Z ∈ F, ∀ p ∈ B, ∃ q ∈ B,
      ZFSet.pair q p ∈ L ∧ ∃ s ∈ fins V, Gives Z q α s ∧ Free s a

/-- The variable-order and semantic tests agree. -/
theorem suitableTest_iff : SuitableTest V P.P P.le A a F ↔ Suitable P A a F :=
  ⟨fun ⟨h, ha, hw, hr⟩ ↦ ⟨h, ha, hw, hr⟩, fun h ↦ ⟨h.within, h.apart, h.watches, h.room⟩⟩

/-- The constraints on marks are uniform in all parameters. -/
theorem uniform_suitable : Uniform.{u} fun V _ ρ ↦
    SuitableTest V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have hn : Uniform.{u} fun _ _ ρ ↦ NodeLe (ρ 0) (ρ 1) := .bounded (pureDelta0_nodeLe 0 1)
  have hs : Uniform.{u} fun _ _ ρ ↦ SameTree (ρ 0) (ρ 1) := .bounded (pureDelta0_sameTree 0 1)
  have hb : Uniform.{u} fun _ _ ρ ↦ Bound (ρ 0) (ρ 1) := .bounded (pure_bound 0 1)
  have hf : Uniform.{u} fun _ _ ρ ↦ Free (ρ 0) (ρ 1) := .bounded (pureDelta0_free 0 1)
  unfold SuitableTest Apart Gives CaptureEvents.At
  uform [finiteTerm, uniform_within, hn, hs, hb, hf]

/-- All constraints on the two components of a marked condition. -/
def ConditionTest (V : Set ZFSet.{u}) [TransitiveModel V] (B L A a F : ZFSet.{u}) :=
  SuitableTest V B L A a F ∧ a ⊆ nodes V ∧ IsCountableIn V a ∧ IsCountableIn V F ∧
    ∀ Z ∈ F, PromiseTest V B L A Z

/-- The entire predicate on pairs of components is uniform. -/
theorem uniform_condition : Uniform.{u} fun V _ ρ ↦
    ConditionTest V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold ConditionTest
  refine uniform_suitable.and ?_
  uform [nodeTerm, uniform_countable]
  exact uniform_promise.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)

/-- The test recognizes precisely the two parts of a condition. -/
theorem conditionTest_iff (ha : a ∈ V) (hf : F ∈ V) :
    ConditionTest V P.P P.le A a F ↔ Condition P A a F := by
  constructor
  · rintro ⟨hs, hn, hc, hc', hp⟩
    exact ⟨suitableTest_iff.mp hs, ha, hn, hc, hf, fun _ hz ↦ mem_promises.mpr
      ((promiseTest_iff (trans hf hz)).mp (hp _ hz)), hc'⟩
  exact fun h ↦ ⟨suitableTest_iff.mpr h.toSuitable, h.nodes, h.small, h.countable,
    fun _ hz ↦ (promiseTest_iff (trans hf hz)).mpr (h.promise hz)⟩

end TopologyByExample.Forcing.CaptureMarks
