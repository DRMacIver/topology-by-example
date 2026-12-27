/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.SignedPanel
public import TopologyByExample.Forcing.Capture.Interface.ConeTest
public import TopologyByExample.Forcing.Model.Elements

/-!
# A cone presentation with signed guides

Use the ordinary presentation of the chosen cone, requiring in addition
the sign certificate for every guide. Forgetting the certificates
preserves the forcing order, the selected guides and the failure of the
chain condition for the designated tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CaptureStart CaptureFrame TreePoset
open CaptureSmall.Program (Device)
open CaptureSmall.JointCheck (SignedPanel signed_panel)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X S B C K F w q J W : ZFSet.{u}} {N : Device.{u}}

/-- A successful cone test with a signed panel for the assigned schedules. -/
def SignedConeTest (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (X S B C K F w q J W : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ b ∈ borel V X n, Positive V X n b ∧ ∃ A ∈ V, ConeOrder V X n b A ∧
    Breaks V A b F ∧ SignedPanel V N S B b A C K (aleph1In V) w q J W

theorem uniform_signedConeTest (N : Device.{u}) : Uniform.{u} fun V _ ρ ↦
    SignedConeTest V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) := by
  unfold SignedConeTest
  have hp : Uniform.{u} fun V _ ρ ↦ SignedPanel V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)
      (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) :=
    ((signed_panel N).reindex fun i ↦ if i = 0 then 10 else i - 1).of_iff fun _ _ _ _ ↦ Iff.rfl
  uform_auto [uniform_coneOrder, uniform_breaks, hp]

theorem SignedConeTest.coneTest (h : SignedConeTest V N X S B C K F w q J W) :
    ConeTest V X S B C K F W := by
  obtain ⟨n, hn, b, hb, hp, A, ha, he, hk, hw⟩ := h
  exact ⟨n, hn, b, hb, hp, A, ha, he, hk, hw.1⟩

variable {L : CTM.{u}} {Q : ForcingPoset L.carrier} {n : ZFSet.{u}}

theorem signedConeTest_exists (hv : M ⊆ L.carrier) (hb : Base L.carrier X S)
    (hf : Full L.carrier X) (hc : CHIn L.carrier) (hl : Localizes M L.carrier X)
    (hs : CaptureFormula.Scales M C K) (hq : Q.SetOrder)
    (hw : w ∈ L.carrier) (hi : IsInjection (aleph1In L.carrier) X w)
    (hn : N.Correct q) (ht : q ∈ L.carrier) (hj : J ∈ L.carrier)
    (D : PositiveCone L.carrier X n)
    (h : ∀ G, ∀ hg : IsGeneric D.poset G, Q.FailsCCCIn (L.extend _ hg).carrier) :
    ∃ W ∈ L.carrier, SignedConeTest L.carrier N X S (tests L.carrier X S) C K Q.P w q J W := by
  obtain ⟨W, hW, hp⟩ := D.signed_panel_formula hv hb hf.sections hf.fresh hf.ccc hc hl hs
    hw hi hn ht hj
  exact ⟨W, hW, n, D.arity, D.base, D.base_borel, (mem_positives.mp D.positive).2,
    D.poset.P, D.poset.P_mem, fun _ _ ↦ D.mem_iff, (breaks_iff D.sets hq).mpr h, hp⟩

/-- Read the signed guides and the failure of the chain condition on the same cone. -/
theorem SignedConeTest.read (hv : M ⊆ L.carrier) (hb : Base L.carrier X S)
    (hf : Full L.carrier X) (hc : CHIn L.carrier) (hl : Localizes M L.carrier X)
    (hs : CaptureFormula.Scales M C K) (hq : Q.SetOrder) (hw : W ∈ L.carrier)
    (h : SignedConeTest L.carrier N X S (tests L.carrier X S) C K Q.P w q J W) :
    ∃ n, ∃ D : PositiveCone L.carrier X n, D.SignedFamily M N S w q J W ∧
      ∀ G, ∀ hg : IsGeneric D.poset G, Q.FailsCCCIn (L.extend _ hg).carrier := by
  obtain ⟨n, hn, b, hb', hp, A, ha, he, hk, hw'⟩ := h
  let D : PositiveCone L.carrier X n := ⟨hb.mem_X, hn, b, mem_positives.mpr ⟨hb', hp⟩⟩
  have ea := (eq_iff_forall_mem ha D.poset.P_mem).mpr
    fun p h ↦ (he p h).trans D.mem_iff.symm
  rw [ea] at hk hw'
  exact ⟨n, D, D.signed_panel_of hv hb hf.sections hf.fresh hc hl hs hw hw',
    (breaks_iff D.sets hq).mp hk⟩

end TopologyByExample.Forcing.CaptureWide
