/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Order.Filter.Finite
public import TopologyByExample.Forcing.Capture.Steps.Cone.Chain
public import TopologyByExample.Forcing.Capture.Frame.Fibres.ProductTest
public import TopologyByExample.Forcing.Capture.Localize.Lists.Names
public import TopologyByExample.Forcing.Capture.Frame.Traces.Letters
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Joint reading of names for Borel words

Choose the readings of the letter events in the ground, then repair
columns which fail to select exactly one letter. At each parameter and
position all the finitely many readings agree with the generic answers
on a common condition, so the repair leaves every Boolean value unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents

variable {M : CTM.{u}} {X m n E : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {C : PositiveCone M.carrier X n}

open CaptureLists PartitionForcing
open Capture.Trace (Alphabet)

variable {U : Set ZFSet.{u}} [TransitiveModel U] {H Y x j : ZFSet.{u}} {k l : ℕ}

/-- The reading agrees with the truth of the event on a generic condition. -/
theorem Reading.eventually_iff (h : C.Reading m E R) (hm : m ∈ ZFSet.omega)
    (hx : x ∈ tuples M.carrier X m) (hg : IsGeneric C.poset G) :
    ∀ᶠ z in C.filter hg, R x z ↔ Happens E G x := by
  rw [h.reads _ hx G hg]
  by_cases hp : ∀ᶠ z in C.filter hg, R x z
  · exact hp.mono fun _ hz ↦ iff_of_true hz hp
  exact ((C.eventually_not hg (h.joint.fibre C.ground hm C.arity hx)).mpr hp).mono
    fun _ hz ↦ iff_of_false hz hp

/-- A name for a Borel word is read by a single ordinary Borel word on
the joint power. Its letter readings are valid for all generics. -/
theorem read_word (C : PositiveCone M.carrier X (zfNat l))
    (s : TupleSplit M.carrier X k l) (hu : U ⊆ M.carrier) (hc : TraceCCC M.carrier X)
    (ha : Alphabet U Y H) (he : Names C.poset X (zfNat k) H E) :
    ∃ W, Words M.carrier X (zfNat (k + l)) Y H W ∧
      ∀ a ∈ H, C.Reading (zfNat k) (apply E a) (s.onProduct fun v ↦ a ∈ apply W v) := by
  have hm := zfNat_mem_omega.{u} k
  have hi := zfNat_mem_omega.{u} (k + l)
  obtain ⟨f, hf, hr⟩ := C.read_family hc hm (hu ha.mem) he.mem he.borel
  let P v j y := ZFSet.pair (apply s.fst v) (apply s.snd v) ∈ apply f (ZFSet.pair j y)
  have hd : Definable3 M.carrier P := by
    have h₁ := s.left.mem
    have h₂ := s.right.mem
    unfold P
    zfdef
  obtain ⟨G, hg, -⟩ := exists_generic M C.poset C.poset.one_mem_P
  obtain ⟨W, hw, hh⟩ := Words.complete C.ground hi hu ha hd (fun _ _ _ hy ↦
    s.borel (hr _ hy).joint) fun v hv j hj ↦ by
      obtain ⟨y, hy, -⟩ := he.reads G hg _ (apply_mem_codomain s.left.func hv) _ hj
      exact ⟨y, hy.1⟩
  refine ⟨_, hw, fun a ha' ↦ ?_⟩
  obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ha.sub ha')
  constructor
  · refine s.borel_onProduct C.ground ((hw.fibres j hj y hy).of_iff fun v hv ↦ ?_)
    have hfunc := hw.value (hu ha.values) hv
    exact ⟨fun h ↦ h ▸ pair_apply_mem_of_isFunc hfunc hj,
      apply_eq_of_mem (isFunction_of_isFunc hfunc)⟩
  intro x hx K hK
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp hj
  let T y z := ZFSet.pair x z ∈ apply f (ZFSet.pair (zfNat r) y)
  have heq : ∀ᶠ z in C.filter hK, ∀ b ∈ slice H r,
      T b z ↔ Happens (apply E (ZFSet.pair (zfNat r) b)) K x :=
    (eventually_all_finite (ha.finite r)).mpr fun _ hb ↦ (hr _ hb).eventually_iff hm hx hK
  obtain ⟨b, ⟨hb, hbx⟩, hb'⟩ := he.reads K hK x hx _ hj
  have agree : ∀ᶠ z in C.filter hK, T y z ↔
      s.onProduct (fun v ↦ ZFSet.pair (zfNat r) y ∈ apply W v) x z := by
    refine ((C.eventually_tuple hK).and heq).mono ?_
    rintro z ⟨hz, hz'⟩
    obtain ⟨v, hv, rfl, rfl⟩ := s.join _ hx _ hz
    have hval := hh _ hv _ hj b hb ((hz' _ hb).mpr hbx) fun d hd h ↦
      hb' d ⟨hd, (hz' d hd).mp h⟩
    rw [s.onProduct_iff C.ground hv, hz' _ ha']
    have hfunc := hw.value (hu ha.values) hv
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [hb' _ ⟨ha', h⟩, ← hval]
      exact pair_apply_mem_of_isFunc hfunc hj
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfunc) h, hval]
    exact hbx
  exact ((hr _ ha').reads _ hx K hK).trans (Filter.eventually_congr agree)

end TopologyByExample.Forcing.PositiveCone
