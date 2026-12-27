/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Projection
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Projection
public import TopologyByExample.Forcing.Boolean.Factorization.Relation
import TopologyByExample.Forcing.Boolean.Reading.ReadSupport

/-!
# Reading a task at a pair of cuts

Each row of the ground calendar supplies a relation. Use the preparation
generic to obtain its image, a second relation. This gives a name over
the iteration so far. When both supports lie below the cut, evaluating
that name with the projected generic gives exactly the result of the
two full readings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {wide : Bool}
  {G H : Set ZFSet.{u}} {T d i A D j R X f : ZFSet.{u}}

/-- The relation requested at stage `i` by the preparation generic `A`. -/
def requested (d i A : ZFSet.{u}) := ran (restrict (apply d i) A)

theorem requested_mem (hd : d ∈ V) (hi : i ∈ V) (ha : A ∈ V) : requested d i A ∈ V :=
  ran_mem (restrict_mem (apply_mem hd hi) ha)

/-- A name for the current request. Even an arbitrary relation yields a name. -/
def slot (P : ForcingPoset V) (T d i A : ZFSet.{u}) := P.relationName T (requested d i A)

theorem slot_mem (P : ForcingPoset V) (ht : T ∈ V) (hd : d ∈ V) (hi : i ∈ V) (ha : A ∈ V) :
    slot P T d i A ∈ V :=
  P.relationName_mem ht (requested_mem hd hi ha)

theorem slot_isName (P : ForcingPoset V) (T d i A : ZFSet.{u}) :
    IsName P.P (slot P T d i A) :=
  P.isName_relationName T _

/-- The two projected filters suffice for a relation supported on the two prefixes. -/
theorem slot_val_eq {hd : D ∈ M.carrier} (hg : IsGeneric (prep hd wide) G)
    {C : Plan (M.extend _ hg).carrier wide} (I : C.Iter f D) (hh : IsGeneric I.poset H)
    (hj : j ∈ D) (hr : R ⊆ ZFSet.prod (prep hd wide).P (ZFSet.prod X T))
    (he : apply d j = R) (hp : dom R ⊆ (prep (trans hd hj) wide).P)
    (hq : ∀ p ∈ dom (ran R), dom p ⊆ j) :
    val (C.project j H) (slot (I.stage j hj).poset T d j
      (genericSet (prep (trans hd hj) wide) (prep_project (trans hd hj) G wide))) =
      I.poset.readRelation H T ((prep hd wide).readRelation G (ZFSet.prod X T) R) := by
  have hs := I.ord.isTransitive _ hj
  have hg' := prep_project_generic hg (trans hd hj) hs
  have hh' := I.project_generic (I.stage _ hj) hs hh
  have hsR : ran R ⊆ ZFSet.prod X T := by
    intro x hx
    obtain ⟨_, h⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hr h)).2
  have e := ForcingPoset.readRelation_eq_of_agree hg'.subset hg.subset
    (R := R) (fun _ h ↦ ⟨And.right, fun ha ↦ ⟨hp h, ha⟩⟩) (ZFSet.prod X T)
  rw [slot, ForcingPoset.val_relationName hh', requested, he,
    ← ForcingPoset.readRelation_eq_range _ _ hsR, e]
  apply ForcingPoset.readRelation_eq_of_agree hh'.subset hh.subset
  intro p hp
  obtain ⟨t, ht⟩ := mem_dom.mp hp
  have hi := hq p (mem_dom.mpr ⟨t, ForcingPoset.readRelation_sub_ran _ _ _ _ ht⟩)
  exact ⟨And.right, fun h ↦ ⟨mem_pool.mpr { I.mem_iff.mp (hh.subset h) with bound := hi }, h⟩⟩

end TopologyByExample.Forcing.CaptureWide
