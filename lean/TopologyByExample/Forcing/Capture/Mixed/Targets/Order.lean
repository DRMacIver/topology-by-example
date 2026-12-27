/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Targets.Condition
public import TopologyByExample.Forcing.Capture.Mixed.Targets.Targets

/-!
# Uniform definition of the simultaneous marking forcing

Three formulas, each with arguments for the object being defined
and the three pieces of the pattern order, specify the conditions,
the order relation and the greatest condition.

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

/-- The test for a single point of the marking order. -/
def Point (V : Set ZFSet.{u}) [TransitiveModel V] (B L A p : ZFSet.{u}) :=
  ∃ a ∈ V, ∃ F ∈ V, ConditionTest V B L A a F ∧
    p = ZFSet.pair (ZFSet.pair (ZFSet.pair B L) (ZFSet.pair A (fins V))) (ZFSet.pair a F)

/-- The point test is uniform. -/
theorem uniform_point : Uniform.{u} fun V _ ρ ↦ Point V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Point
  uform [finiteTerm]
  exact uniform_condition.reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | _ => 0)

/-- A point is precisely a condition for the indicated order. -/
theorem point_iff (ha : A ∈ V) : Point V P.P P.le A p ↔ p ∈ conditions P A := by
  constructor
  · rintro ⟨a, hav, F, hf, hh, rfl⟩
    exact (pack_mem ha).mpr ((conditionTest_iff hav hf).mp hh)
  intro h
  obtain ⟨a, F, rfl⟩ := unpack h
  have hc := (pack_mem ha).mp h
  exact ⟨_, hc.marks, _, hc.family, (conditionTest_iff hc.marks hc.family).mpr hc, rfl⟩

/-- The formula for the set of conditions. -/
def rPoints : Requirement.{u} where
  test V _ X B L o := ∃ A ∈ V, Target V A B L o ∧ ∀ p ∈ V, p ∈ X ↔ Point V B L A p
  uniform := by
    uform
    · exact uniform_target.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4)
    exact uniform_point.reindex (fun | 0 => 3 | 1 => 4 | 2 => 1 | _ => 0)

/-- The formula for the order relation. -/
def rOrder : Requirement.{u} where
  test V _ X B L o := ∃ C ∈ V, rPoints.test V C B L o ∧
    ∀ z ∈ V, z ∈ X ↔ ∃ p ∈ C, ∃ q ∈ C, z = ZFSet.pair p q ∧ Further p q
  uniform := by
    have hf : Uniform.{u} fun _ _ ρ ↦ Further (ρ 0) (ρ 1) := .bounded (pure_further 0 1)
    uform [hf]
    exact rPoints.uniform.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4)

/-- The formula for the greatest condition. -/
def rOne : Requirement.{u} where
  test V _ X B L o := ∃ A ∈ V, Target V A B L o ∧ X =
    ZFSet.pair (ZFSet.pair (ZFSet.pair B L) (ZFSet.pair A (fins V))) (ZFSet.pair ∅ ∅)
  uniform := by
    uform [finiteTerm]
    exact uniform_target.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4)

/-- Correctness of the formula for the set of conditions. -/
theorem rPoints_iff (P : ForcingPoset V) (hx : X ∈ V) :
    rPoints.test V X P.P P.le P.one ↔ X = (marking P).P := by
  rw [internal_ext hx (marking P).P_mem]
  constructor
  · rintro ⟨A, ha, ht, hh⟩ p hp
    obtain rfl := (target_iff ha).mp ht
    exact (hh p hp).trans (point_iff (targets_mem P))
  intro hh
  exact ⟨_, targets_mem P, (target_iff (targets_mem P)).mpr rfl,
    fun p hp ↦ (hh p hp).trans (point_iff (targets_mem P)).symm⟩

/-- Correctness of the formula for the relation. -/
theorem rOrder_iff (P : ForcingPoset V) (hx : X ∈ V) :
    rOrder.test V X P.P P.le P.one ↔ X = (marking P).le := by
  rw [internal_ext hx (marking P).le_mem]
  constructor
  · rintro ⟨C, hc, he, hh⟩ z hz
    obtain rfl := (rPoints_iff P hc).mp he
    exact (hh z hz).trans ZFSet.mem_pairSep.symm
  intro hh
  have hc := (marking P).P_mem
  exact ⟨_, hc, (rPoints_iff P hc).mpr rfl, fun z hz ↦ (hh z hz).trans ZFSet.mem_pairSep⟩

/-- Correctness of the formula for the top. -/
theorem rOne_iff (P : ForcingPoset V) :
    rOne.test V X P.P P.le P.one ↔ X = (marking P).one := by
  refine ⟨?_, fun h ↦ ⟨_, targets_mem P, (target_iff (targets_mem P)).mpr rfl, h⟩⟩
  rintro ⟨A, ha, ht, he⟩
  obtain rfl := (target_iff ha).mp ht
  exact he

end TopologyByExample.Forcing.CaptureMarks
