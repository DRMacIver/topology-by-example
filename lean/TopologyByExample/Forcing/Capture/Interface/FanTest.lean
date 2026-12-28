/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.GuideRows
public import TopologyByExample.Forcing.Capture.Frame.Formula.Stage
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
public import TopologyByExample.Forcing.Capture.Iteration.Wide.StepChoice

/-!
# Recognizing fan guides at a scheduled stage

One ultrafilter meets the joint localization, prediction and auxiliary
requirements. The guides are the sets of trees with the specified
stem, using the same numbering at all stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CaptureIteration TreePoset CaptureFormula

/-- In each guide use all and only the trees with that stem. -/
def FanRows (V : Set ZFSet.{u}) [TransitiveModel V] (m U W : ZFSet.{u}) : Prop :=
  ∀ d ∈ aleph1In V, ∀ p ∈ V,
    p ∈ apply W d ↔ treeTest.test V p (apply m d) U (finSeqs ZFSet.omega)

theorem uniform_fanRows : Uniform.{u} fun V _ ρ ↦ FanRows V (ρ 0) (ρ 1) (ρ 2) := by
  unfold FanRows
  uform_auto [treeTest.uniform, words_term]

/-- A constant fan with an additional stage requirement. -/
def FanTest (L : Auxiliary.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (m Z i Y W : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, Narrow.IsUltra V U ∧ Stage L V U Z i Y ∧ FanRows V m U W

theorem uniform_fanTest (L : Auxiliary.{u}) : Uniform.{u} fun V _ ρ ↦
    FanTest L V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold FanTest
  uform_auto [ultra, stage L, uniform_fanRows]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m U W Z i Y : ZFSet.{u}}
  {L : Auxiliary.{u}}

theorem familyRows_iff (hu : U ∈ V) (hh : IsFamily V U) (hw : W ∈ V) :
    FanRows V m U W ↔ GuideRows (aleph1In V) W fun d p ↦
      p ∈ (familySystem hu hh).poset.P ∧ (familySystem hu hh).Stem p (apply m d) := by
  apply guideRows_iff aleph1In_mem hw
  · exact fun _ _ _ h ↦ trans (familySystem hu hh).poset.P_mem h.1
  exact fun _ _ _ hp ↦ tree_iff hu hh hp

theorem fanRows_iff (hu : U ∈ V) (hh : Narrow.IsUltra V U) (hw : W ∈ V) :
    FanRows V m U W ↔ GuideRows (aleph1In V) W fun d p ↦
      p ∈ (CaptureFan.const hu hh).poset.P ∧ (CaptureFan.const hu hh).Stem p (apply m d) := by
  rw [familyRows_iff hu (IsFamily.const hh) hw, family_const _ _ hh]

theorem fanTest_exists (hm : Numbering V m)
    (h : ∃ U ∈ V, Narrow.IsUltra V U ∧ Stage L V U Z i Y) :
    ∃ W ∈ V, FanTest L V m Z i Y W := by
  obtain ⟨U, hu, hh, hs⟩ := h
  obtain ⟨W, hw, hW⟩ := (CaptureFan.const hu hh).rows hm.mem aleph1In_mem
  exact ⟨W, hw, U, hu, hh, hs, (fanRows_iff hu hh hw).mpr hW⟩

theorem FanTest.read (h : FanTest L V m Z i Y W) (hm : Numbering V m) (hw : W ∈ V) :
    ∃ U, ∃ hu : U ∈ V, ∃ hh : Narrow.IsUltra V U,
      GuideCover (CaptureFan.poset hu hh) (aleph1In V) W ∧ Stage L V U Z i Y := by
  obtain ⟨U, hu, hh, hs, hW⟩ := h
  exact ⟨U, hu, hh, CaptureFan.System.cover hm omega_subset_aleph1In
    ((fanRows_iff hu hh hw).mp hW), hs⟩

theorem FanTest.small (h : FanTest L V m Z i Y W) (hm : Numbering V m) (hw : W ∈ V) :
    SmallCover V (aleph1In V) W := by
  obtain ⟨U, hu, hh, -, hW⟩ := h
  have r := (fanRows_iff hu hh hw).mp hW
  exact .of_order aleph1In_mem hw (CaptureFan.System.cover hm omega_subset_aleph1In r)
    (fun _ hd ↦ CaptureFan.System.nonempty hm r hd) (CaptureFan.const hu hh).size_reals

end TopologyByExample.Forcing.CaptureWide
