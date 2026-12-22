/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Theorems.CardinalBoundTransfers

/-!
# Cardinal bounds for indiscrete replacements

Taking one further power set above the power set of the reals
still gives a set below every measurable cardinal. Apply this bound
to products and replacements of a point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

namespace BelowMeasurable

universe u

/-- The set of subsets of the power set of the reals is small. -/
theorem indiscreteSuper : BelowMeasurable IndiscreteSuperReal.{u} := by
  refine of_injective (f := IndiscreteSuperReal.val) ?_ (powerset (two_continuum ?_))
  · rintro ⟨a⟩ ⟨b⟩ he
    exact congrArg IndiscreteSuperReal.mk he
  · rw [mk_set, mk_real]

end BelowMeasurable

universe u

variable {X : Type u}

/-- The whole power-continuum factor embeds above any chosen point. -/
theorem IndiscretePowerProd.lower_bound [Nonempty X] :
    ¬ #(IndiscretePowerProd X) < 2 ^ continuum := by
  rw [not_lt, ← mk_indiscretePowerReal]
  exact mk_le_of_injective (f := fun i ↦ (Classical.arbitrary X, i))
    fun _ _ h ↦ congrArg Prod.snd h

/-- The copies of a point provide the power-continuum lower bound. -/
theorem SinglePointPowerBlowUp.lower_bound [Nonempty X] :
    ¬ #(SinglePointPowerBlowUp X) < 2 ^ continuum := by
  rw [not_lt, SinglePointBlowUpBy.mk_eq_add, mk_indiscretePowerReal]
  exact le_add_self

/-- Multiplication by an indiscrete double power set of the reals preserves smallness. -/
theorem IndiscreteSuperProd.below_iff :
    BelowMeasurable (IndiscreteSuperProd X) ↔ BelowMeasurable X :=
  ⟨fun h ↦ BelowMeasurable.of_injective
    (f := fun x ↦ (x, Classical.arbitrary IndiscreteSuperReal))
    (fun _ _ he ↦ congrArg Prod.fst he) h,
    fun h ↦ h.prod BelowMeasurable.indiscreteSuper⟩

/-- The same bound holds for the single-point replacement. -/
theorem SinglePointSuperBlowUp.below_iff :
    BelowMeasurable (SinglePointSuperBlowUp X) ↔ BelowMeasurable X := by
  refine ⟨BelowMeasurable.of_injective SinglePointBlowUpBy.of_injective, fun h ↦ ?_⟩
  let f : SinglePointSuperBlowUp X → X ⊕ IndiscreteSuperReal.{u}
    | .of x => Sum.inl x
    | .dup _ i => Sum.inr i
  refine BelowMeasurable.of_injective (f := f) ?_ (h.sum BelowMeasurable.indiscreteSuper)
  intro a b
  cases a <;> cases b <;> simp [f]

end TopologyByExample
