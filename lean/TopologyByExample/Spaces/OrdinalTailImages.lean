/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailDetectors
public import TopologyByExample.Spaces.OrdinalTailDegree

/-!
# Small images of arbitrary continuous maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I] [Nonempty I] [WellFoundedLT I] {κ : Cardinal.{0}}

/-- Sufficient parameters for the small-image property. -/
def Testable (I : Type) [LinearOrder I] (κ : Cardinal.{0}) : Prop :=
  Short I ∨ Long I ∨ ℵ₁ ≤ κ

theorem controls_le (hk : ℵ₀ ≤ κ) (ht : Testable I κ)
    {f : Space I → unitInterval} (hf : Continuous f) :
    ∃ K : Set (WithTop I), #K ≤ κ ∧ ∀ x y, Agree x.val y.val K → f x = f y := by
  by_cases h : Short I ∨ Long I
  · obtain ⟨K, hc, he⟩ := tested h hf
    exact ⟨K, hc.le_aleph0.trans hk, he⟩
  obtain ⟨hs, hl⟩ := not_or.mp h
  obtain ⟨S, hc, hd⟩ := not_long hl
  choose K hK he using fun a : S ↦ controls_on hf (level_lindelof a.val)
  have hb : #S ≤ κ := hc.trans ((ht.resolve_left hs).resolve_left hl)
  refine ⟨⋃ a, K a, (mk_iUnion_le K).trans (mul_le_of_le hk hb
    (ciSup_le' fun a ↦ (hK a).le_aleph0.trans hk)), fun x y hxy ↦ ?_⟩
  obtain ⟨b, h⟩ := settled y
  obtain ⟨a, ha, hb⟩ := hd b
  exact he ⟨a, ha⟩ y (h.mono hb).bounded x (hxy.mono (subset_iUnion K ⟨a, ha⟩))

theorem image_bound {Z : Type} [TopologicalSpace Z] [T35Space Z] (ht : Testable I κ)
    {f : Space I → Z} (hf : Continuous f) (hw : weight Z ≤ κ) : #(range f) ≤ κ := by
  have hk := (aleph0_le_weight Z).trans hw
  obtain ⟨J, g, hm, hg, he⟩ := detectors hw
  choose K hK hs using fun j ↦ controls_le hk ht ((hg j).comp hf)
  have hu : #(⋃ j, K j) ≤ κ :=
    (mk_iUnion_le K).trans (mul_le_of_le hk hm (ciSup_le' hK))
  exact test_bound hk hu fun x y hxy ↦
    he _ _ fun j ↦ hs j x y (hxy.mono (subset_iUnion _ j))

end TopologyByExample.OrdinalTail
