/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Value
public import TopologyByExample.Forcing.Capture.Frame.Events.Boolean
public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Joint

/-!
# Reading a family of events over a positive cone

One Borel relation reads all the columns simultaneously. The semantic
condition on generics is equivalent to a first-order condition on the
two ground relations. This allows choice of readings *inside* the ground
model, even when the readings are used in a new extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents

variable {M : CTM.{u}} {X m n E A : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {C : PositiveCone M.carrier X n}

/-- A joint reading by a Borel predicate on two blocks of old tuples. -/
structure Reading (C : PositiveCone M.carrier X n) (m E : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Both the parameter and the cone coordinates can vary. -/
  joint : BorelPair M.carrier X m n R
  /-- The predicate on the second block reads the event at the first. -/
  reads : ∀ x ∈ tuples M.carrier X m, ∀ G, ∀ hg : IsGeneric C.poset G,
    Happens E G x ↔ ∀ᶠ z in C.filter hg, R x z

theorem Reading.eval (h : C.Reading m E R) (he : Code C.poset (tuples M.carrier X m) E)
    (hg : IsGeneric C.poset G) {x : ZFSet.{u}} (hx : x ∈ tuples M.carrier X m) :
    x ∈ CaptureEvents.eval (tuples M.carrier X m) E G ↔ ∀ᶠ z in C.filter hg, R x z :=
  he.eval_iff.trans (h.reads x hx G hg)

theorem reading_iff_value (hm : m ∈ ZFSet.omega)
    (he : Code C.poset (tuples M.carrier X m) E)
    (h : BorelPair M.carrier X m n R) :
    C.Reading m E R ↔ ∀ x, ∀ hx : x ∈ tuples M.carrier X m,
      he.value (trans (tuples_mem _ C.ground _ (trans omega_mem hm)) hx) =
        C.value (h.fibre C.ground hm C.arity hx) := by
  simp only [ForcingPoset.eq_iff_point, Code.point_value, point_value]
  exact ⟨Reading.reads, fun hr ↦ ⟨h, hr⟩⟩

/-- Comparing the two values on all principal conditions avoids quantifying
over generics in the definition used for collection. -/
def Represents (C : PositiveCone M.carrier X n) (m E A : ZFSet.{u}) : Prop :=
  BorelPair M.carrier X m n (fun x z ↦ ZFSet.pair x z ∈ A) ∧
    ∀ x ∈ tuples M.carrier X m, ∀ p ∈ C.poset.P,
      CaptureEvents.Forces C.poset E p x ↔ ∀ q ∈ C.poset.P, C.poset.Le q p →
        ∃ r ∈ C.poset.P, C.poset.Le r q ∧ ∀ z ∈ r, ZFSet.pair x z ∈ A

theorem def_represents (C : PositiveCone M.carrier X n) (hm : m ∈ ZFSet.omega) :
    Definable2 M.carrier (C.Represents m) := by
  have ht := tuples_mem _ C.ground _ (trans omega_mem hm)
  have hp := C.poset.P_mem
  unfold Represents
  zfdef [def_borelPair C.ground hm C.arity, def_forces C.poset, definable_le C.poset]

theorem represents_iff (hm : m ∈ ZFSet.omega)
    (he : Code C.poset (tuples M.carrier X m) E) :
    C.Represents m E A ↔ C.Reading m E (fun x z ↦ ZFSet.pair x z ∈ A) := by
  have iff_value (h : BorelPair M.carrier X m n fun x z ↦ ZFSet.pair x z ∈ A) :=
    reading_iff_value hm he h
  simp only [ForcingPoset.eq_iff_atCondition, Code.le_value_iff, le_value_iff] at iff_value
  exact ⟨fun ⟨h, hv⟩ ↦ (iff_value h).mpr hv, fun h ↦ ⟨h.joint, (iff_value h.joint).mp h⟩⟩

theorem Reading.relation (h : C.Reading m E R) :
    C.Reading m E fun x z ↦
      ZFSet.pair x z ∈ ZFSet.pairSep R (tuples M.carrier X m) (tuples M.carrier X n) := by
  refine ⟨h.joint.relation, fun x hx G hg ↦
    (h.reads x hx G hg).trans (C.eventually_congr hg fun z hz ↦ ?_)⟩
  rw [Filling.pair_mem_pairSep, and_iff_right hx, and_iff_right hz]

/-- The internal relation can always be taken from a fixed ground power set. -/
theorem Reading.exists_code (h : C.Reading m E R) (hm : m ∈ ZFSet.omega)
    (he : Code C.poset (tuples M.carrier X m) E) :
    ∃ A ∈ powersetIn M.carrier (ZFSet.prod (tuples M.carrier X m) (tuples M.carrier X n)),
      C.Represents m E A := by
  have ht := tuples_mem _ C.ground _ (trans omega_mem hm)
  exact ⟨_, (mem_powersetIn (prod_mem ht C.domain_mem)).mpr
    ⟨h.joint.relation_mem C.ground hm C.arity, Filling.pairSep_subset⟩,
    (represents_iff hm he).mpr h.relation⟩

end TopologyByExample.Forcing.PositiveCone
