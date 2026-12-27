/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.CountableSamples
public import TopologyByExample.Forcing.Capture.Localize.Lists.Lists
public import TopologyByExample.Forcing.Capture.Steps.Cone.Guide

/-!
# Uniform discrepancy lists on a positive cone

Every internal countable cover of a positive piece has a positive
member. The countable-cover construction supplies a list guide
starting from any given scheme. In particular one guide answers a
given joint test positively on a positive set of parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel PartitionForcing CaptureVertices CaptureTraces CaptureStart CaptureFrame
open Capture.Trace (Large TestGuide Scheme row code row_code Alphabet Budget CountableCover Read)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X S m n U p : ZFSet.{u}} {R Γ : ZFSet.{u} → ZFSet.{u} → Prop}
variable (C : PositiveCone V X n)

/-- In each joint array the guide has one list for all tuples. At every
tuple all departures from the guide limits are listed on a filter member. -/
def Captures (C : PositiveCone V X n) (M : Set ZFSet.{u}) [TransitiveModel M] (U : ZFSet.{u}) :
    Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ c, Budget M c → ∀ Y H, Alphabet M Y H →
    ∀ T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V T →
      (∀ a ∈ H, BorelPair V X m n fun x z ↦ T z a x) →
      (∀ z ∈ C.base, ∀ x ∈ tuples V X m, ∀ j ∈ ZFSet.omega, ∀ y y',
        ZFSet.pair j y ∈ H → ZFSet.pair j y' ∈ H →
        T z (ZFSet.pair j y) x → T z (ZFSet.pair j y') x → y = y') →
      ∃ L, Slim V Y c L ∧ ∀ t ∈ tuples V X m, Large U fun z ↦
        ∀ a ∈ H, T z a t → a ∈ L ∨ Large U (fun w ↦ T w a t)

/-- The thin ideal on the cone satisfies the countable-cover requirement. -/
theorem countableCover (h : Base V X S) (hs : Sections V X) :
    CountableCover S (tests V X S) C.base C.accepts := by
  intro R hr hp T ht hc
  have ha := h.test_mem ((h.algebra hs).sep (h.tuple_borel hs C.arity C.base_borel) hr)
  have hd : Definable2 V (row (code S T)) := by
    have ht' := h.test_mem (A := code S T) ht.test
    unfold row
    zfdef
  have hx {i z} (hi : i ∈ ZFSet.omega) (hz : z ∈ C.base) :
      row (code S T) i z ↔ T i z :=
    row_code h.domain (h.domain.nat hi) (h.tuples_sub C.arity (C.base_subset hz))
  obtain ⟨i, hi, hh⟩ := Positive.cover hp C.ground C.arity_mem ha omega_mem
    isCountableIn_omega hd (by
      intro z hz
      obtain ⟨hz, hr⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨i, hi, ht⟩ := hc z hz hr
      exact ⟨_, hi, (hx hi hz).mpr ht⟩)
  refine ⟨i, hi, positive_mono hh fun z hz ↦ ?_⟩
  obtain ⟨hz, ht⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨hz, hr⟩ := ZFSet.mem_sep.mp hz
  exact ZFSet.mem_sep.mpr ⟨hz, hr, (hx hi hz).mp ht⟩

/-- On the cone the rows of a jointly Borel array are indexed by tuples. -/
theorem captures_of_lists (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hu : C.Guide U) (hl : Capture.Trace.Lists M V S (tests V X S) U C.base) :
    C.Captures M U := by
  intro m hm c hc Y H ha T hd hr he
  have hj : CaptureLists.JointRows V X S m C.base H T := by
    refine ⟨C.base_mem, fun _ hz ↦ h.tuples_sub C.arity (C.base_subset hz), hd, ?_, he⟩
    intro a ha
    have hb := (BorelPair.right C.ground C.arity C.base_borel).and (hr a ha) C.ground
    have eq : ZFSet.pairSep (fun t z ↦ T z a t) (tuples V X m) C.base =
        ZFSet.pairSep (fun t z ↦ z ∈ C.base ∧ T z a t) (tuples V X m) (tuples V X n) := by
      ext w
      rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
      exact ⟨fun ⟨x, hx, z, hz, hw, hr⟩ ↦ ⟨x, hx, z, C.base_subset hz, hw, hz, hr⟩,
        fun ⟨x, hx, z, _, hw, hz, hr⟩ ↦ ⟨x, hx, z, hz, hw, hr⟩⟩
    exact eq.symm ▸ h.joint_test hs hm C.arity hb
  exact hj.lists hmv h hs hm (fun _ h ↦ C.sub (hu.filter.subset h)) hl hc ha

end TopologyByExample.Forcing.PositiveCone
