/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Presented
import all TopologyByExample.Forcing.CaptureBranch.ChoosePanel
import TopologyByExample.Forcing.CreatureQSet.Thin
import TopologyByExample.Forcing.Internal.Choose

/-!
# Choosing a tree panel with an additional requirement

Impose a definable condition on the index and its level family during
the choice of the panel. This permits a different sign schedule at
each index without changing the ordinary presentation of the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel CaptureGuides Capture.Trace CaptureTraces
open Formula (familyTest_iff)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {Ω π X S B : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A numbering by the levels suffices to choose a panel satisfying an
additional condition on each entry. The last entry stores the projections. -/
theorem exists_panel_with (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (L : Levels V Ω π) (hn : HasInjectionIn V (nodes Ω) Ω) (hp : Definable2 V P)
    (h : ∀ e, IsInjection (nodes Ω) Ω e → ∀ η ∈ Ω, ∃ D, Family V S B Ω π inhabited D ∧
      HasLists M V S B Ω D ∧ Selects Ω e η D ∧ P η D) :
    ∃ U ∈ V, apply U Ω = π ∧ Panel V Ω π S B U ∧ AllLists M V Ω S B U ∧
      ∀ η ∈ Ω, P η (apply U η) := by
  obtain ⟨e, he, hinj⟩ := hn
  obtain ⟨C, K, hc⟩ := CaptureFormula.scales M
  have hd : Definable2 V fun η D ↦
      (Formula.FamilyTest V Ω π S B C K D ∧ Selects Ω e η D) ∧ P η D :=
    (choice_def hmv hc hs L he).and hp
  obtain ⟨f, hf, R, -, hfun, hh⟩ := exists_selector_in_model L.indices hd <| by
    intro η hη
    obtain ⟨D, A, hw, ht, hp⟩ := h e hinj η hη
    exact ⟨D, A.mem, ⟨(familyTest_iff hmv hc F.alg A.mem).mpr ⟨A, hw⟩, ht⟩, hp⟩
  have hfun' := CreatureQSet.isFunc_mono hfun (fun _ h ↦ ZFSet.mem_insert_of_mem π h)
  have hp := ZFSet.mem_insert π R
  let U := append Ω f π
  have hu : U ∈ V := insert_mem (pair_mem L.indices L.mem) hf
  have hall (η) (hη : η ∈ Ω) :
      Family V S B Ω π inhabited (guideAt Ω U η) ∧ HasLists M V S B Ω (guideAt Ω U η) ∧
      Selects Ω e η (guideAt Ω U η) := by
    obtain ⟨h, ht⟩ := (hh η hη).1
    obtain ⟨A, hw⟩ := (familyTest_iff hmv hc F.alg (apply_mem hf (trans L.indices hη))).mp h
    rw [show guideAt Ω U η = apply f η from guideAt_append hfun' hp hη A]
    exact ⟨A, hw, ht⟩
  refine ⟨U, hu, last_append hfun' hp,
    panel_of hinj hu (fun _ h ↦ (hall _ h).1) (fun _ h ↦ (hall _ h).2.2),
    fun _ h ↦ (hall _ h).2.1, fun η hη ↦ ?_⟩
  rw [show apply U η = apply f η from old_append hfun' hp hη]
  exact (hh η hη).2

/-- The ordinary panel has no further requirement. -/
theorem exists_plain_panel (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (L : Levels V Ω π) (hl : AddsLists M V S B inhabited)
    (hn : HasInjectionIn V (nodes Ω) Ω) :
    ∃ U ∈ V, apply U Ω = π ∧ Panel V Ω π S B U ∧ AllLists M V Ω S B U := by
  have choose (e) (he : IsInjection (nodes Ω) Ω e) (η) (hη : η ∈ Ω) :=
    exists_guide hmv F hs L hl he hη
  obtain ⟨U, hu, he, A, hw, _⟩ := exists_panel_with hmv F hs L hn
    (P := fun _ _ ↦ True) (by zfdef) fun e he η hη ↦ by
      obtain ⟨D, A, hw, ht⟩ := choose e he η hη
      exact ⟨D, A, hw, ht, trivial⟩
  exact ⟨U, hu, he, A, hw⟩

end TopologyByExample.Forcing.CaptureBranch
