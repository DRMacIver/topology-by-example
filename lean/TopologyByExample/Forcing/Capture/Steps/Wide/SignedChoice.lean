/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Signed
public import TopologyByExample.Forcing.Capture.Steps.Wide.SignedCone
public import TopologyByExample.Forcing.Capture.Steps.Wide.TreeChoice
public import TopologyByExample.Forcing.FormulaMeta.Parameters
public import TopologyByExample.Forcing.Internal.Choose

/-!
# Assigning signed panels to branch requests

A panel entry with index η receives the schedule at (i,w(η)). The
same assignment works whether the order uses a branch or a positive
cone. The underlying choice and its effect on the tree are unchanged
when the sign certificates are forgotten.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureTraces CaptureFrame CaptureBranch
open TreePoset (Uniform)
open CaptureSmall.Program (Device)

/-- The schedules needed at this stage, indexed by panel entries. -/
def Schedules (Ω w H i J : ZFSet.{u}) :=
  ∀ η ∈ Ω, apply J η = apply H (ZFSet.pair i (apply w η))

theorem schedules_exist {V : Set ZFSet.{u}} [TransitiveModel V] {Ω w H i : ZFSet.{u}}
    (ho : Ω ∈ V) (hw : w ∈ V) (hh : H ∈ V) (hi : i ∈ V) : ∃ J ∈ V, Schedules Ω w H i J := by
  have hd : Definable2 V fun η y ↦ y = apply H (ZFSet.pair i (apply w η)) := by
    zfparams [hw, hh, hi]
  obtain ⟨J, hj, _, _, _, h⟩ := exists_selector_in_model ho hd
    (fun _ hη ↦ ⟨_, apply_mem hh (pair_mem hi (apply_mem hw (trans ho hη))), rfl⟩)
  exact ⟨J, hj, h⟩

/-- The branch and cone alternatives with a certificate for each guide. -/
def SignedChoice (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (X S B C K T w q H i W : ZFSet.{u}) : Prop :=
  ∃ J ∈ V, Schedules (aleph1In V) w H i J ∧
  ∃ π ∈ V, π = effective V (aleph1In V) T ∧
    ((Keeps V (regions V (aleph1In V) π) (nodes (aleph1In V)) X ∧
      Formula.SignedPresents V N (aleph1In V) π S B C K w q J W) ∨
      SignedConeTest V N X S B C K (regions V (aleph1In V) π) w q J W)

theorem uniform_signedChoice (N : Device.{u}) : Uniform.{u} fun V _ ρ ↦
    SignedChoice V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) := by
  unfold SignedChoice Schedules nodes
  uform_auto [Formula.system, uniform_keeps, Formula.conditions, Formula.signedPresents N,
    uniform_signedConeTest N]

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X S B C K T w q H i W : ZFSet.{u}} {N : Device.{u}}

theorem SignedChoice.ordinary {L : Set ZFSet.{u}} [TransitiveModel L]
    (h : SignedChoice L N X S B C K T w q H i W) : TreeChoice L X S B C K T W := by
  obtain ⟨J, -, -, π, hp, he, ha⟩ := h
  exact ⟨π, hp, he, ha.imp (fun h ↦ ⟨h.1, h.2.presents⟩) SignedConeTest.coneTest⟩

theorem signedChoice_exists (hv : M ⊆ V.carrier) (hb : Base V.carrier X S)
    (hf : Full V.carrier X) (hc : CHIn V.carrier) (hl : Localizes M V.carrier X)
    (hs : CaptureFormula.Scales M C K) (hw : w ∈ V.carrier)
    (hi : IsInjection (aleph1In V.carrier) X w) (hn : N.Correct q)
    (hq : q ∈ V.carrier) (hh : H ∈ V.carrier) (ha : i ∈ V.carrier) (T : ZFSet.{u}) :
    ∃ W ∈ V.carrier, SignedChoice V.carrier N X S (tests V.carrier X S) C K T w q H i W := by
  obtain ⟨J, hj, hJ⟩ := schedules_exist aleph1In_mem hw hh ha
  let L := effective_tall (V := V.carrier) (X := T) rfl
  rcases alternative L.ccc hb.mem_X hf.ccc (fun _ hg ↦ L.fixed hg) with h | ⟨n, D, h⟩
  · obtain ⟨W, hW, hp⟩ := L.exists_signed_presentation hv hs hb hf.sections hf.ccc hc hl
      hw hi hn hq hj
    exact ⟨W, hW, J, hj, hJ, _, L.levels.mem, rfl, .inl ⟨(keeps_iff L.sets hb.mem_X).mpr h, hp⟩⟩
  obtain ⟨W, hW, hp⟩ := signedConeTest_exists hv hb hf hc hl hs L.sets hw hi hn hq hj D h
  exact ⟨W, hW, J, hj, hJ, _, L.levels.mem, rfl, .inr hp⟩


end TopologyByExample.Forcing.CaptureWide
