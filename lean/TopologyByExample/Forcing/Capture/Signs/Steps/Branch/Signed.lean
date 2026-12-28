/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Stored
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.SignedStages
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.SignedStation
public import TopologyByExample.Forcing.Capture.Steps.Branch.Presented
import TopologyByExample.Forcing.FormulaMeta.Parameters

/-!
# Signed presentations of a tree

Each ordinary entry of the panel is the restriction of a signed
graph for its assigned schedule. Select the graph at a node that
ensures both principality at the index and coverage of the numbered
node. The existing table of marked regions remains a presentation of
the tree forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel Capture.Trace CaptureTraces CaptureFrame CaptureIteration
open CaptureFormula (Scales)
open CaptureSmall.Rule (Signed fill)
open CaptureSmall.Program (Device)
open TreePoset (Uniform)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {Ω π S X B C K w q J W U η : ZFSet.{u}} {N : Device.{u}}

namespace Formula

/-- The level family at this index comes from a signed graph. -/
def SignedEntry (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (Ω π S B w q J η D : ZFSet.{u}) :=
  ∃ R ∈ V, Signed N S B (aleph1In V) Ω π w q (apply J η) R ∧ restrict R Ω = D

theorem signedEntry (N : Device.{u}) : Uniform.{u} fun V _ ρ ↦
    SignedEntry V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) := by
  unfold SignedEntry
  uform_auto [CaptureSmall.Rule.signed N 0 1 2 3 4 5 6 7 8]

theorem signedEntry_def (N : Device.{u}) (ho : Ω ∈ V) (hp : π ∈ V) (hs : S ∈ V) (hb : B ∈ V)
    (hw : w ∈ V) (hq : q ∈ V) (hj : J ∈ V) :
    Definable2 V (SignedEntry V N Ω π S B w q J) := by
  zfparams [ho, hp, hs, hb, hw, hq, hj] using [signedEntry N]

/-- The underlying family of level guides is unchanged by reading the record. -/
theorem SignedEntry.read (h : SignedEntry V N Ω π S B w q J η (apply U η)) :
    ∃ R ∈ V, Signed N S B (aleph1In V) Ω π w q (apply J η) R ∧
      restrict R Ω = guideAt Ω U η := by
  obtain ⟨R, hr, hs, he⟩ := h
  refine ⟨R, hr, hs, ?_⟩
  rw [guideAt, ← he]
  ext p
  exact (mem_restrict.trans
    (and_iff_left_of_imp fun hp ↦ (mem_restrict.mp hp).2)).symm

/-- The recorded graph supplies stations at all levels of this very guide. -/
theorem SignedEntry.stations (h : SignedEntry V N Ω π S B w q J η (apply U η))
    (A : Panel V Ω π S B U) (hη : η ∈ Ω) (hn : N.Correct q)
    (hw : w ∈ V) (hi : IsInjection (aleph1In V) X w)
    (F : Frame V S X B) (hs : Stored V S B) (L : CaptureGuides.Levels V Ω π) :
    ∃ R ∈ V, restrict R Ω = guideAt Ω U η ∧
      Nonempty (CaptureSmall.Rule.Stations V N S X B Ω π w q (apply J η) R) := by
  obtain ⟨R, hr, hh, he⟩ := h.read
  exact ⟨R, hr, he, hh.stations hr hn hw hi F hs L (he.symm ▸ A.family η hη)⟩

/-- One presentation with a signed graph for every panel entry. -/
def SignedPresents (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (Ω π S B C K w q J W : ZFSet.{u}) :=
  ∃ U ∈ V, apply U Ω = π ∧ PanelTest V Ω π S B C K U ∧ MarkedRows V Ω W U ∧
    ∀ η ∈ Ω, SignedEntry V N Ω π S B w q J η (apply U η)

theorem signedPresents (N : Device.{u}) : Uniform.{u} fun V _ ρ ↦
    SignedPresents V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) := by
  unfold SignedPresents
  uform_auto [panelTest, markedRows, signedEntry N]

theorem SignedPresents.presents (h : SignedPresents V N Ω π S B C K w q J W) :
    Presents V Ω π S B C K W := by
  obtain ⟨_, hu, he, ht, hm, _⟩ := h
  exact ⟨_, hu, he, ht, hm⟩

/-- Read the ordinary data and the signed witnesses for these very guides. -/
theorem SignedPresents.read (h : SignedPresents V N Ω π S B C K w q J W)
    (hmv : M ⊆ V) (hk : Scales M C K) (ha : Algebra S B) (ho : Ω ∈ V) :
    ∃ U ∈ V, apply U Ω = π ∧ Panel V Ω π S B U ∧ AllLists M V Ω S B U ∧
      GuideRows Ω W (Valid V Ω U) ∧ ∀ η ∈ Ω, SignedEntry V N Ω π S B w q J η (apply U η) := by
  obtain ⟨_, hu, he, ht, hm, hh⟩ := h
  obtain ⟨hp, hl⟩ := (panelTest_iff hmv hk ha ho hu).mp ht
  exact ⟨_, hu, he, hp, hl, hm, hh⟩

end Formula

/-- Meet the coverage and sign requirements simultaneously on a tall system. -/
theorem Tall.exists_signed_presentation (H : Tall V Ω π) (hmv : M ⊆ V) (hc : Scales M C K)
    (h : Base V X S) (hs : Sections V X) (hcc : TraceCCC V X) (hch : CHIn V)
    (hl : Localizes M V X) (hw : w ∈ V) (hi : IsInjection (aleph1In V) X w)
    (hn : N.Correct q) (hq : q ∈ V) (hj : J ∈ V) :
    ∃ W ∈ V, Formula.SignedPresents V N Ω π S (tests V X S) C K w q J W := by
  have ht := h.stored hch
  have hd := Formula.signedEntry_def N H.levels.indices H.levels.mem ht.domain ht.tests hw hq hj
  obtain ⟨U, hu, he, A, ha, hh⟩ := exists_panel_with hmv (h.frame hs) ht H.levels
    (exists_numbering H.height) hd fun e hinj η hη ↦ by
      obtain ⟨β, hβ, l, hl', ha⟩ := select_node (S := S) (B := tests V X S) H.levels hinj hη
      obtain ⟨R, hr, D, hd, hp, hz⟩ := CaptureSmall.Levels.tree_at h (h.frame hs) ht hcc hmv
        (h.localizes hmv hl) hq hn (apply_mem hj (trans H.levels.indices hη)) hw hi H.levels hβ hl'
      rw [← CaptureSmall.Levels.signed_level hz hβ] at hp
      exact ⟨_, D, hd, ha _ D hp, R, hr, hz, rfl⟩
  obtain ⟨W, hw, hr⟩ := (A.data H he).rows
  exact ⟨_, hw, _, hu, he, (Formula.panelTest_iff hmv hc (h.algebra hs) H.levels.indices hu).mpr
    ⟨A, ha⟩, hr, hh⟩

end TopologyByExample.Forcing.CaptureBranch
