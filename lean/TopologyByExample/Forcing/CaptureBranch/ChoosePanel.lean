/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.PanelTest
public import TopologyByExample.Forcing.CaptureGuides.Initial
import TopologyByExample.Forcing.CaptureBranch.Effective
import TopologyByExample.Forcing.CaptureTraces.Compression
import TopologyByExample.Forcing.CreatureQSet.Thin
import TopologyByExample.Forcing.FormulaMeta.Substitution
import TopologyByExample.Forcing.Internal.Choose

/-!
# Choosing a panel of tree guides

Inject the nodes into the height of the tree. For each index it suffices
to choose a guide selecting a single prescribed node. The defining test
then allows the model itself to select a family of such guides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel CaptureGuides Capture.Trace CaptureTraces
open FormulaMeta
open Formula (FamilyTest familyTest familyTest_iff)
open CaptureFormula (Scales)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {Ω π X S B C K e D R f η : ZFSet.{u}}

private theorem choice_def (hmv : M ⊆ V) (hc : Scales M C K) (hs : Stored V S B)
    (L : Levels V Ω π) (he : e ∈ V) : Definable2 V fun η D ↦
    FamilyTest V Ω π S B C K D ∧ Selects Ω e η D := by
  have h := ((((((uniform_toDefinablePred familyTest V).spec L.indices).spec L.mem).spec
    hs.domain).spec hs.tests).spec (hmv hc.widths.mem)).spec (hmv hc.sizes.mem)
  have hr : TreePoset.Uniform.{u} fun _ _ ρ ↦ Selects (ρ 0) (ρ 1) (ρ 2) (ρ 3) :=
    Formula.selects (.var 0) (.var 1) (.var 2) (.var 3)
  exact (h.substitute (.last (.var 1))).and
    (((uniform_toDefinablePred hr V).spec L.indices).spec he)

/-- A guide at any prescribed index, with the requests of the numbering. -/
theorem exists_guide (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (L : Levels V Ω π) (hl : AddsLists M V S B inhabited)
    (he : IsInjection (nodes Ω) Ω e) (hη : η ∈ Ω) :
    ∃ D, Family V S B Ω π inhabited D ∧ HasLists M V S B Ω D ∧ Selects Ω e η D := by
  obtain ⟨I, hi⟩ := presents_inhabited V
  let T := tree F hs L hi
  obtain ⟨β, hβ, l, hl', h⟩ := select_node (S := S) (B := B) L he hη
  obtain ⟨D, A, hw, hd⟩ := T.exists_family hmv hl (T.node_mem hβ hl')
  exact ⟨D, A, hw, h D A (A.selects F.alg.toDomain hβ hl' hd)⟩

private theorem guideAt_append (hf : ZFSet.IsFunc Ω R f) (hp : π ∈ R)
    (hη : η ∈ Ω) (A : Family V S B Ω π inhabited (apply f η)) :
    guideAt Ω (append Ω f π) η = apply f η := by
  unfold guideAt
  rw [old_append hf hp hη]
  exact func_ext (restrict_func A.func (fun _ h ↦ h)) A.func fun _ h ↦
    read_restrict A.func (fun _ h ↦ h) h

/-- A numbering by the levels suffices to choose a panel with lists.
The entry at the height itself stores the projection system. -/
theorem exists_panel (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (L : Levels V Ω π) (hl : AddsLists M V S B inhabited)
    (hn : HasInjectionIn V (nodes Ω) Ω) :
    ∃ U ∈ V, apply U Ω = π ∧ Panel V Ω π S B U ∧ AllLists M V Ω S B U := by
  obtain ⟨e, he, hinj⟩ := hn
  obtain ⟨C, K, hc⟩ := CaptureFormula.scales M
  have hd := choice_def hmv hc hs L he
  obtain ⟨f, hf, R, -, hfun, hh⟩ := exists_selector_in_model L.indices hd <| by
    intro η hη
    obtain ⟨D, A, hw, ht⟩ := exists_guide hmv F hs L hl hinj hη
    exact ⟨D, A.mem, (familyTest_iff hmv hc F.alg A.mem).mpr ⟨A, hw⟩, ht⟩
  have hfun' := CreatureQSet.isFunc_mono hfun (fun _ h ↦ ZFSet.mem_insert_of_mem π h)
  have hp := ZFSet.mem_insert π R
  let U := append Ω f π
  have hu : U ∈ V := insert_mem (pair_mem L.indices L.mem) hf
  have hall (η) (hη : η ∈ Ω) :
      Family V S B Ω π inhabited (guideAt Ω U η) ∧ HasLists M V S B Ω (guideAt Ω U η) ∧
      Selects Ω e η (guideAt Ω U η) := by
    obtain ⟨h, ht⟩ := hh η hη
    obtain ⟨A, hw⟩ := (familyTest_iff hmv hc F.alg (apply_mem hf (trans L.indices hη))).mp h
    rw [show guideAt Ω U η = apply f η from guideAt_append hfun' hp hη A]
    exact ⟨A, hw, ht⟩
  exact ⟨U, hu, last_append hfun' hp,
    panel_of hinj hu (fun _ h ↦ (hall _ h).1) (fun _ h ↦ (hall _ h).2.2),
    fun _ h ↦ (hall _ h).2.1⟩

end TopologyByExample.Forcing.CaptureBranch
