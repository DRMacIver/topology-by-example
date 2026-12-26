/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Filters
public import TopologyByExample.Forcing.Capture.Steps.Cone.GuideRows
public import TopologyByExample.Forcing.Capture.Steps.Wide.SignedCone
public import TopologyByExample.Forcing.FormulaMeta.Parameters
public import TopologyByExample.Forcing.Internal.Choose

/-!
# Choosing the certificates on a cone

Only a covering by guides and the sign requirements are needed for projection.
Select the certificates inside the prefix model and record exactly those facts
by a formula uniform in the order, the guide table and the certificate table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureTraces CaptureStart CaptureFrame CaptureIteration TreePoset
open CaptureSmall.Program (Device)
open CaptureSmall.JointCheck (Stamped Signed stamped_formula)
open CaptureFormula (Guiding testFilter limits)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X n S B Ω w q H i W A R : ZFSet.{u}} {N : Device.{u}}

/-- A cone, a cover by guides and a table of station certificates. -/
def ConeRows (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (X S B Ω w q H i W A R : ZFSet.{u}) :=
  ∃ n ∈ ZFSet.omega, ∃ b ∈ borel V X n, Positive V X n b ∧ ConeOrder V X n b A ∧
    (∀ p ∈ A, ∃ η ∈ Ω, p ∈ apply W η) ∧
    ∀ η ∈ Ω, Guiding S B b A (apply W η) ∧
      Stamped V N S B b Ω w q (apply H (ZFSet.pair i (apply w η))) (apply W η) (apply R η)

theorem uniform_coneRows (N : Device.{u}) : Uniform.{u} fun V _ ρ ↦
    ConeRows V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) := by
  unfold ConeRows Guiding
  uform_auto [uniform_coneOrder, testFilter, limits, stamped_formula N 0 1 2 3 4 5 6 7 8]

theorem coneRows_exists (h : Base V X S) (hs : Sections V X) (ho : Ω ∈ V)
    (hw : w ∈ V) (hq : q ∈ V) (hh : H ∈ V) (hi : i ∈ V)
    (D : PositiveCone V X n) (p : D.Panel M Ω W)
    (a : ∀ η ∈ Ω, Signed V N S (tests V X S) D.base Ω w q
      (apply H (ZFSet.pair i (apply w η))) (apply W η)) :
    ∃ R ∈ V, ConeRows V N X S (tests V X S) Ω w q H i W D.poset.P R := by
  have hd : Definable2 V fun η σ ↦ Stamped V N S (tests V X S) D.base Ω w q
      (apply H (ZFSet.pair i (apply w η))) (apply W η) σ := by
    zfparams [h.mem_S, tests_mem h.mem_X h.mem_S, D.base_mem, ho, hw, hq, hh, hi, p.mem]
      using [stamped_formula N 0 1 2 3 4 5 6 7 8]
  obtain ⟨R, hr, _, _, _, he⟩ := exists_selector_in_model ho hd a
  exact ⟨R, hr, n, D.arity, D.base, D.base_borel, (mem_positives.mp D.positive).2,
    fun _ _ ↦ D.mem_iff, p.covers, fun η hη ↦
      ⟨(PositiveCone.guiding_iff h hs (p.guide η hη).mem).mpr (p.guide η hη), he _ hη⟩⟩

/-- Recover the forcing and the signed guides used by the table. -/
theorem ConeRows.read (h : Base V X S) (hs : Sections V X)
    (ho : Ω ∈ V) (hw : W ∈ V) (ha : A ∈ V)
    (a : ConeRows V N X S (tests V X S) Ω w q H i W A R) :
    ∃ n, ∃ D : PositiveCone V X n, A = D.poset.P ∧ GuideCover D.poset Ω W ∧
      ∀ η ∈ Ω, D.Guide (apply W η) ∧ Stamped V N S (tests V X S) D.base Ω w q
        (apply H (ZFSet.pair i (apply w η))) (apply W η) (apply R η) := by
  obtain ⟨n, hn, b, hb, hp, he, hc, hr⟩ := a
  let D : PositiveCone V X n := ⟨h.mem_X, hn, b, mem_positives.mpr ⟨hb, hp⟩⟩
  have ea := (internal_ext ha D.poset.P_mem).mpr fun p hm ↦ (he p hm).trans D.mem_iff.symm
  subst A
  have hg (η) (hη : η ∈ Ω) : D.Guide (apply W η) :=
    (PositiveCone.guiding_iff h hs (apply_mem hw (trans ho hη))).mp (hr η hη).1
  exact ⟨n, D, rfl, ⟨D.sets, fun _ hd _ hp ↦ (hg _ hd).filter.subset hp,
    fun _ _ _ hd ↦ (hg _ hd).inter, fun p ↦ hc p⟩, fun _ hη ↦ ⟨hg _ hη, (hr _ hη).2⟩⟩

end TopologyByExample.Forcing.CaptureWide
