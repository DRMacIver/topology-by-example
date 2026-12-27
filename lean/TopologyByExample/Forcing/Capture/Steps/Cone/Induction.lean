/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Steps.Cone.Reading

/-!
# Joint Borel reading of names on a positive cone

The mask in an event code is an arbitrary ground region. First represent
its Boolean value by a Borel set of the cone coordinates. Countable joins
use a ground choice of simultaneous readings.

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
variable {I : ZFSet.{u}}

/-- The ground can choose readings for a whole family of event codes. -/
theorem select (C : PositiveCone M.carrier X n) (hm : m ∈ ZFSet.omega)
    (hi : I ∈ M.carrier) (he : ∀ E ∈ I, Code C.poset (tuples M.carrier X m) E)
    (hr : ∀ E ∈ I, ∃ R, C.Reading m E R) :
    ∃ f ∈ M.carrier, ∀ E ∈ I, C.Reading m E (fun x z ↦ ZFSet.pair x z ∈ apply f E) := by
  have ht := tuples_mem _ C.ground _ (trans omega_mem hm)
  obtain ⟨f, hf, -, hs⟩ := exists_selector_of_definable hi
    (powersetIn_mem (prod_mem ht C.domain_mem)) (C.def_represents hm) fun E hE ↦ by
      obtain ⟨_, h⟩ := hr _ hE
      exact h.exists_code hm (he _ hE)
  exact ⟨_, hf, fun E hE ↦ (represents_iff hm (he E hE)).mp (hs E hE)⟩

/-- Countable unions can be read using a single joint Borel predicate. -/
theorem read_union (C : PositiveCone M.carrier X n) (hm : m ∈ ZFSet.omega)
    (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (he : ∀ E ∈ I, Code C.poset (tuples M.carrier X m) E)
    (hr : ∀ E ∈ I, ∃ R, C.Reading m E R) :
    ∃ R, C.Reading m (ZFSet.sUnion I) R := by
  obtain ⟨f, hf, hs⟩ := C.select hm hi he hr
  let S E x z := ZFSet.pair x z ∈ apply f E
  have hd : Definable3 M.carrier S := by unfold S; zfdef [def_app, app_mem]
  refine ⟨_, BorelPair.ex C.ground hi hc hd (fun E hE ↦ (hs E hE).joint), fun x hx G hg ↦ ?_⟩
  have hx' := trans (tuples_mem _ C.ground _ (trans omega_mem hm)) hx
  have hd' : Definable2 M.carrier fun E z ↦ S E x z := by zfdef [hd]
  rw [happens_union, C.eventually_ex hg hi hc hd'
    (fun E hE ↦ (hs E hE).joint.fibre C.ground hm C.arity hx)]
  exact exists_congr fun E ↦ and_congr_right fun hE ↦ (hs E hE).reads x hx G hg

/-- A name for a Borel test on the old tuples has a joint Borel reading
valid in every generic extension. -/
theorem read (C : PositiveCone M.carrier X n) (hc : TraceCCC M.carrier X)
    (hm : m ∈ ZFSet.omega) (he : Borel C.poset X m E) : ∃ R, C.Reading m E R := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ C.ground _ hv
  refine he.induction (Q := fun E ↦ ∃ R, C.Reading m E R) (C.ccc hc)
    (cylinders_basis C.ground hv) ?_ ?_ ?_ ?_ ?_
  · intro A ha
    refine ⟨_, BorelPair.left C.ground hm (cylinder_borel C.ground hv ha), fun x _ G hg ↦ ?_⟩
    exact (happens_const hg.toIsFilter).trans eventually_const.symm
  · rintro D hd F hf ⟨R, hr⟩
    obtain ⟨A, ha, heq⟩ := C.represent hc (C.poset.event hd.mem)
    refine ⟨_, (BorelPair.right C.ground C.arity ha).and hr.joint C.ground, fun x hx G hg ↦ ?_⟩
    rw [happens_mask hg.toIsFilter hd hf.toCode, eventually_and, ← heq G hg,
      IsGeneric.point_event, hr.reads x hx G hg]
  · rintro F hf ⟨R, hr⟩
    refine ⟨_, hr.joint.not C.ground, fun x hx G hg ↦ ?_⟩
    rw [happens_opposite ht hf.toCode hg hx, hr.reads x hx G hg,
      C.eventually_not hg (hr.joint.fibre C.ground hm C.arity hx)]
  · exact fun _ hi hcnt h ↦ C.read_union hm hi hcnt fun _ he ↦ (h _ he).toCode
  · rintro F hf hs ⟨R, hr⟩
    refine ⟨R, hr.joint, fun x hx G hg ↦ ?_⟩
    rw [← he.toCode.eval_iff, hs.eq ht he.toCode hf.toCode hg hg.one_mem,
      hf.toCode.eval_iff, hr.reads x hx G hg]

/-- In one extension the ground relation can be used directly, without
choosing a name or a point of the generic intersection. -/
theorem read_borel (C : PositiveCone M.carrier X n) (hc : TraceCCC M.carrier X)
    (hg : IsGeneric C.poset G) (hm : m ∈ ZFSet.omega)
    (ha : A ∈ borel (M.extend _ hg).carrier X m) :
    ∃ R, BorelPair M.carrier X m n R ∧
      ∀ x ∈ tuples M.carrier X m, x ∈ A ↔ ∀ᶠ z in C.filter hg, R x z := by
  obtain ⟨_, he, rfl⟩ := borel_name (C.ccc hc) hg C.ground hm ha
  obtain ⟨R, hr⟩ := C.read hc hm he
  exact ⟨R, hr.joint, fun x hx ↦ hr.eval he.toCode hg hx⟩

end TopologyByExample.Forcing.PositiveCone
