/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.GuideRows
public import TopologyByExample.Forcing.Capture.Steps.Cone.Panel
public import TopologyByExample.Forcing.Capture.Steps.Cone.Size
public import TopologyByExample.Forcing.Capture.Iteration.Wide.FinitePowers
public import TopologyByExample.Forcing.Capture.Steps.Transfer.Alternative
public import TopologyByExample.Forcing.Capture.Iteration.Wide.StepChoice
public import TopologyByExample.Forcing.Model.Elements

/-!
# Recognizing the positive cone chosen for a tree request

The test on a proposed family of guides names a positive base and
specifies the whole order below it. A successful family covers that
order, and forcing with it destroys the chain condition for the
specified tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureTraces CaptureStart CaptureFrame TreePoset

/-- The carrier is exactly the family of positive Borel subsets of the base. -/
def ConeOrder (V : Set ZFSet.{u}) [TransitiveModel V] (X n b A : ZFSet.{u}) : Prop :=
  ∀ p ∈ V, p ∈ A ↔ p ∈ borel V X n ∧ Positive V X n p ∧ p ⊆ b

theorem uniform_coneOrder : Uniform.{u} fun V _ ρ ↦
    ConeOrder V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold ConeOrder
  uform_auto

/-- A presentation of a cone and guides which serve a request to destroy `F`. -/
def ConeTest (V : Set ZFSet.{u}) [TransitiveModel V] (X S B C K F W : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ b ∈ borel V X n, Positive V X n b ∧ ∃ A ∈ V, ConeOrder V X n b A ∧
    Breaks V A b F ∧ CaptureFormula.Panel V S B b A C K (aleph1In V) W

theorem uniform_coneTest : Uniform.{u} fun V _ ρ ↦
    ConeTest V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold ConeTest
  uform_auto [uniform_coneOrder, uniform_breaks, CaptureFormula.panel]

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X S C K n W : ZFSet.{u}} {Q : ForcingPoset V.carrier}

theorem coneTest_exists (hv : M ⊆ V.carrier) (hb : Base V.carrier X S)
    (hf : Full V.carrier X) (hc : CHIn V.carrier) (hl : Localizes M V.carrier X)
    (hs : CaptureFormula.Scales M C K) (hq : Q.SetOrder)
    (D : PositiveCone V.carrier X n)
    (h : ∀ G, ∀ hg : IsGeneric D.poset G, Q.FailsCCCIn (V.extend _ hg).carrier) :
    ∃ W ∈ V.carrier, ConeTest V.carrier X S (tests V.carrier X S) C K Q.P W := by
  obtain ⟨W, hw, hp⟩ := D.panel_formula hv hb hf.sections hf.fresh hc hl hs
  exact ⟨W, hw, n, D.arity, D.base, D.base_borel, (mem_positives.mp D.positive).2,
    D.poset.P, D.poset.P_mem, fun _ _ ↦ D.mem_iff, (breaks_iff D.sets hq).mpr h, hp⟩

theorem ConeTest.read (hv : M ⊆ V.carrier) (hb : Base V.carrier X S)
    (hf : Full V.carrier X) (hc : CHIn V.carrier) (hl : Localizes M V.carrier X)
    (hs : CaptureFormula.Scales M C K) (hq : Q.SetOrder) (hw : W ∈ V.carrier)
    (h : ConeTest V.carrier X S (tests V.carrier X S) C K Q.P W) :
    ∃ n, ∃ D : PositiveCone V.carrier X n, D.Panel M (aleph1In V.carrier) W ∧
      ∀ G, ∀ hg : IsGeneric D.poset G, Q.FailsCCCIn (V.extend _ hg).carrier := by
  obtain ⟨n, hn, b, hb', hp, A, ha, he, hk, hw'⟩ := h
  let D : PositiveCone V.carrier X n := ⟨hb.mem_X, hn, b, mem_positives.mpr ⟨hb', hp⟩⟩
  have ea := (eq_iff_forall_mem ha D.poset.P_mem).mpr
    fun p h ↦ (he p h).trans D.mem_iff.symm
  rw [ea] at hk hw'
  exact ⟨n, D, D.panel_of hv hb hf.sections hf.fresh hc hl hs hw aleph1In_mem hw',
    (breaks_iff D.sets hq).mp hk⟩

theorem SmallCover.cone {D : PositiveCone V.carrier X n} (hc : CHIn V.carrier)
    (hp : D.Panel M (aleph1In V.carrier) W) :
    SmallCover V.carrier (aleph1In V.carrier) W :=
  .of_order aleph1In_mem hp.mem hp.cover
    (fun d hd ↦ ⟨_, (hp.guide d hd).filter.one_mem⟩) (D.size_reals hc)

end TopologyByExample.Forcing.CaptureWide
