/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Decode

/-!
# Absoluteness of the tree forcing and of the slot tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

open CaptureWide CaptureStart

variable (h : FixedCounts V W)
include h

/-- The algebraic projection laws are absolute for old tables. -/
theorem levels_iff (hp : π ∈ V) : Levels W Ω π ↔ Levels V Ω π := by
  constructor
  · intro H
    have he := H.height
    rw [h.aleph1] at he
    exact ⟨he, hp, H.func, H.onto, H.refl, H.comp⟩
  intro H
  exact ⟨by rw [h.aleph1]; exact H.height, h.sub hp, H.func, H.onto, H.refl, H.comp⟩

/-- Every region in the larger model is specified by an old section. -/
theorem old_region (L : Levels V Ω π) (hr : R ∈ regions W Ω π) : R ∈ V := by
  have L' := (levels_iff h L.mem).mpr L
  obtain ⟨hR, -, α, ha, -, hf⟩ := (mem_regions L'.indices).mp hr
  have haV := trans L.indices ha
  have hs : sectionAt R α ∈ powersetIn W ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr
      ⟨section_mem hR (h.sub haV), fun _ he ↦ (mem_section.mp he).1⟩
  rw [h.reals] at hs
  rw [← expand L' hr ha hf]
  exact above_mem L.indices L.mem haV ((mem_powersetIn omega_mem).mp hs).1

/-- The conditions of an old system do not change. -/
theorem regions_eq (L : Levels V Ω π) : regions W Ω π = regions V Ω π := by
  apply ZFSet.ext
  intro R
  rw [mem_regions L.indices]
  constructor
  · intro hr
    exact ⟨old_region h L hr, ((mem_regions (h.sub L.indices)).mp hr).2⟩
  exact fun hr ↦ (mem_regions (h.sub L.indices)).mpr ⟨h.sub hr.1, hr.2⟩

/-- The larger model sees the original forcing. -/
theorem order_eq (L : Levels V Ω π) (L' : Levels W Ω π) : order L' = (order L).lift h.sub := by
  unfold order ForcingPoset.lift
  congr 1
  · exact regions_eq h L
  exact congrArg inclusion (regions_eq h L)

omit h

/-- The chain condition of a decoded tree is absolute in an accurate
extension. -/
theorem tall_iff (a : Accurate V W) (hp : π ∈ V) : Tall W Ω π ↔ Tall V Ω π := by
  constructor
  · intro H
    have L := (levels_iff a.toFixedCounts hp).mp H.levels
    have hc := H.ccc
    rw [order_eq a.toFixedCounts L H.levels] at hc
    exact ⟨L, H.height.trans a.aleph1, down_ccc a.toFixedCounts hc⟩
  intro H
  have L := (levels_iff a.toFixedCounts hp).mpr H.levels
  refine ⟨L, H.height.trans a.aleph1.symm, ?_⟩
  rw [order_eq a.toFixedCounts H.levels L]
  exact fun _ ha hA ↦ a.thin _ H.ccc _ ha hA.1 hA.2

/-- The same effective system is used in both models. -/
theorem effective_eq (a : Accurate V W) (ho : Ω ∈ V) (hx : X ∈ V) :
    effective W Ω X = effective V Ω X := by
  unfold effective
  have he : Tall W Ω (decode W Ω X) ↔ Tall V Ω (decode V Ω X) := by
    rw [decode_eq ho hx a.sub, tall_iff a (decode_mem ho hx)]
  by_cases hh : Tall V Ω (decode V Ω X)
  · rw [ite_eq_left (he.mpr hh), ite_eq_left hh, decode_eq ho hx a.sub]
  rw [ite_eq_right (mt he.mp hh), ite_eq_right hh]


end TopologyByExample.Forcing.CaptureBranch
