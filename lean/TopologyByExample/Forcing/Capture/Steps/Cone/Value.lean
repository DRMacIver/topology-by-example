/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Filter

/-!
# Boolean values of Borel tests

A test on the tuples determines a Boolean value on the cone. Equality can
be checked either on all generics or by comparing the dense sets of
refinements at each condition. Countable joins and meets are taken only
for families available in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n p I : ZFSet.{u}}
  {G : Set ZFSet.{u}} {R Q : ZFSet.{u} → Prop} {S : ZFSet.{u} → ZFSet.{u} → Prop}
  (C : PositiveCone V X n)

/-- The Boolean value of a test, restricted to the cone. -/
def value (hr : Test V X n R) : C.poset.completion :=
  C.poset.setValue (R := fun z ↦ z ∈ ZFSet.sep R (tuples V X n))
    (Delta0Pred.mem_const (hr.mem C.ground C.arity_mem) 0).toDefinable

@[forcing_simps]
theorem point_value (hr : Test V X n R) (hg : IsGeneric C.poset G) :
    hg.point (C.value hr) ↔ ∀ᶠ z in C.filter hg, R z := by
  refine (C.sets.point_setValue hg (R := fun z ↦ z ∈ ZFSet.sep R (tuples V X n))
    (Delta0Pred.mem_const (hr.mem C.ground C.arity_mem) 0).toDefinable).trans ?_
  exact C.eventually_congr hg fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)

theorem le_value_iff (hp : p ∈ C.poset.P) (hr : Test V X n R) :
    C.poset.atCondition hp ≤ C.value hr ↔ ∀ q ∈ C.poset.P, C.poset.Le q p →
      ∃ r ∈ C.poset.P, C.poset.Le r q ∧ ∀ z ∈ r, R z := by
  refine (ForcingPoset.atCondition_le_test_iff hp
    (R := fun p ↦ ∀ z ∈ p, z ∈ ZFSet.sep R (tuples V X n))
    (by have ht := hr.mem C.ground C.arity_mem; zfdef)
    (fun h ha _ hz ↦ ha _ (C.sets.subset h hz))).trans ?_
  refine forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
    exists_congr fun _ ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦
      forall_congr' fun _ ↦ forall_congr' fun hz ↦ ?_
  exact ZFSet.mem_sep.trans (and_iff_right (C.tuple hr hz))

section CTM

variable {M : CTM.{u}} (C : PositiveCone M.carrier X n)

theorem value_not (hr : Test M.carrier X n R) :
    C.value (hr.not C.ground C.arity_mem) = (C.value hr)ᶜ := by
  apply ForcingPoset.eq_of_point
  intro G hg
  rw [IsGeneric.point_compl, point_value, point_value, C.eventually_not hg hr]

theorem value_and (hr : Test M.carrier X n R) (hq : Test M.carrier X n Q) :
    C.value (hr.and hq C.ground C.arity_mem) = C.value hr ⊓ C.value hq := by
  apply ForcingPoset.eq_of_point
  intro G hg
  rw [IsGeneric.point_inf, point_value, point_value, point_value, eventually_and]

theorem value_ex (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (hd : Definable2 M.carrier S) (hs : ∀ i ∈ I, Test M.carrier X n (S i)) :
    IsLUB (Set.range fun i : {i // i ∈ I} ↦ C.value (hs i i.property))
      (C.value (Test.ex C.ground C.arity_mem hi hc hd hs)) := by
  apply ForcingPoset.isLUB_of_point
  intro G hg
  simp only [point_value, C.eventually_ex hg hi hc hd hs, Subtype.exists, exists_prop]

theorem value_all (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (hd : Definable2 M.carrier S) (hs : ∀ i ∈ I, Test M.carrier X n (S i)) :
    IsGLB (Set.range fun i : {i // i ∈ I} ↦ C.value (hs i i.property))
      (C.value (Test.all C.ground C.arity_mem hi hc hd hs)) := by
  apply ForcingPoset.isGLB_of_point
  intro G hg
  simp only [point_value, C.eventually_all hg hi hc hd hs, Subtype.forall]

theorem value_ne_bot (hr : Test M.carrier X n R) :
    C.value hr ≠ ⊥ ↔ Positive M.carrier X n (ZFSet.sep R C.base) := by
  have hb : C.base ∈ C.poset.P := C.poset.one_mem_P
  rw [ForcingPoset.ne_bot_iff_point, ← C.possible hb hr]
  exact exists_congr fun G ↦ exists_congr fun hg ↦
    (C.point_value hr hg).trans (and_iff_right hg.one_mem).symm

theorem value_surjective (hc : TraceCCC M.carrier X) (a : C.poset.completion) :
    ∃ A ∈ borel M.carrier X n, ∃ ha : Test M.carrier X n (fun z ↦ z ∈ A), C.value ha = a := by
  obtain ⟨A, ha, he⟩ := C.represent hc a
  exact ⟨A, ha, Test.of_borel C.ground C.arity_mem ha, ForcingPoset.eq_of_point fun G hg ↦
    (C.point_value _ hg).trans (he G hg).symm⟩

end CTM

end TopologyByExample.Forcing.PositiveCone
