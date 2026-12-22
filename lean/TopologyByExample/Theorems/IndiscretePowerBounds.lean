/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Theorems.BelowMeasurable

/-!
# Cardinal bounds for indiscrete replacements

For a countably complete ultrafilter on a product of two sets below every
measurable cardinal, there is a large fibre of each projection. Their
intersection is a singleton. This also treats sums, and one more power
set above the power set of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample

namespace BelowMeasurable

variable {X Y : Type*}

/-- A product of two sets below every measurable cardinal is still small. -/
theorem prod (h : BelowMeasurable X) (k : BelowMeasurable Y) : BelowMeasurable (X × Y) := by
  constructor
  intro u hu
  obtain ⟨x, hx⟩ := fiber u hu h Prod.fst
  obtain ⟨y, hy⟩ := fiber u hu k Prod.snd
  exact ⟨(x, y), mem_of_superset (inter_mem hx hy) fun _ hz ↦ Prod.ext hz.1 hz.2⟩

/-- A disjoint sum of two sets below every measurable cardinal is still small. -/
theorem sum (h : BelowMeasurable X) (k : BelowMeasurable Y) : BelowMeasurable (X ⊕ Y) := by
  cases isEmpty_or_nonempty X with
  | inl hx =>
    refine of_injective (f := Sum.elim (fun x ↦ isEmptyElim x) id) ?_ k
    rintro (a | a) (b | b) he
    · exact isEmptyElim a
    · exact isEmptyElim a
    · exact isEmptyElim b
    · exact congrArg Sum.inr he
  | inr hx =>
    obtain ⟨x⟩ := hx
    cases isEmpty_or_nonempty Y with
    | inl hy =>
      refine of_injective (f := Sum.elim id (fun y ↦ isEmptyElim y)) ?_ h
      rintro (a | a) (b | b) he
      · exact congrArg Sum.inl he
      · exact isEmptyElim b
      · exact isEmptyElim a
      · exact isEmptyElim a
    | inr hy =>
      obtain ⟨y⟩ := hy
      let f : X ⊕ Y → Bool × X × Y := Sum.elim (fun a ↦ (false, a, y)) (fun b ↦ (true, x, b))
      refine of_injective (f := f) ?_ (prod of_countable (prod h k))
      rintro (a | a) (b | b) <;> simp [f]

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
