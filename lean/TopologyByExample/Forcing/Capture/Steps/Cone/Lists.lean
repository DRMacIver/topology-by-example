/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Guide
public import TopologyByExample.Forcing.Capture.Frame.Base.CountableLists
public import TopologyByExample.Forcing.Capture.Localize.Lists.Lists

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

/-- Complete an initial scheme to a measurable guide with discrepancy lists. -/
theorem complete (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
    (hc : CHIn V) (hl : Localizes M V X) (hΓ : Scheme S (tests V X S) C.accepts Γ) :
    ∃ U, C.Guide U ∧ C.Captures M U ∧ ∀ u ∈ S, Large U (Γ u) := by
  obtain ⟨I, hi⟩ := C.presents
  obtain ⟨U, hu, ht⟩ := (C.countableCover h hs).guide hmv (h.frame hs) (h.stored hc)
    (C.positivity h hs hf) hi (h.localizes hmv hl) hΓ
  have hg := C.guide_of_testGuide h hs hu
  exact ⟨U, hg, C.captures_of_lists hmv h hs hg ht, hu.initial⟩

/-- One guide makes a given jointly positive test positive on the parameters. -/
theorem guide_for (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
    (hc : CHIn V) (hl : Localizes M V X) (hm : m ∈ ZFSet.omega) (hr : BorelPair V X m n R)
    (hp : JointPositive V X m n fun x z ↦ z ∈ C.base ∧ R x z) :
    ∃ U, C.Guide U ∧ C.Captures M U ∧
      Positive V X m (ZFSet.sep (fun x ↦ Large U (R x)) (tuples V X m)) := by
  obtain ⟨A, ha, hpos, Γ, hΓ, hh⟩ := C.request_scheme h hs hf hm hr hp
  obtain ⟨U, hu, hcap, hlarge⟩ := C.complete hmv h hs hf hc hl hΓ
  refine ⟨U, hu, hcap, positive_mono hpos fun x hx ↦ ?_⟩
  have ht := borel_sub C.ground (trans omega_mem hm) ha hx
  obtain ⟨D, hd, hd'⟩ := hlarge x (h.tuples_sub hm ht)
  exact ZFSet.mem_sep.mpr ⟨ht, D, hd, fun z hz ↦
    hh x hx z (C.sub (hu.filter.subset hd) hz) (hd' z hz)⟩

/-- Every condition belongs to a guide with the list property. -/
theorem guide_containing (hmv : M ⊆ V) (h : Base V X S) (hs : Sections V X)
    (hf : FreshSections V X) (hc : CHIn V) (hl : Localizes M V X) (hp : p ∈ C.poset.P) :
    ∃ U, C.Guide U ∧ C.Captures M U ∧ p ∈ U := by
  have hΓ : Scheme S (tests V X S) C.accepts (fun _ z ↦ z ∈ p) :=
    ⟨Read.pred (h.algebra hs) (h.tuple_borel hs C.arity (C.borel_of_mem hp)) (.var 1),
      fun _ _ ↦ positive_mono (C.pos hp) fun _ hz ↦
        ZFSet.mem_sep.mpr ⟨C.sub hp hz, fun _ _ ↦ hz⟩⟩
  obtain ⟨U, hu, hcap, hlarge⟩ := C.complete hmv h hs hf hc hl hΓ
  obtain ⟨A, ha, ha'⟩ := hlarge _ h.domain.empty
  exact ⟨U, hu, hcap, hu.filter.upward ha hp ((C.le_iff (hu.filter.subset ha) hp).mpr
    fun _ hh ↦ ha' _ hh)⟩

end TopologyByExample.Forcing.PositiveCone
