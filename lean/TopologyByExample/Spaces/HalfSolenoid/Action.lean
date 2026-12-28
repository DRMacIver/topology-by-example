/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Motion

/-!
# Motions give homeomorphisms of the collapsed space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

namespace Motion

variable (m : Motion)

theorem exists_map : ∃ f : C(Space, Space), ∀ p, f (collapse p) = collapse (m.act p) := by
  apply descend (collapse ∘ m.act) (continuous_collapse.comp m.continuous_act)
  intro p q he hp
  have h := m.seam_act hp
  have h' := m.seam_act (p := q) (by rwa [← he])
  exact identify (h.2.trans (by rw [he, h'.2])) h.1

theorem realizes : ∃ e : Space ≃ₜ Space, ∀ p, e (collapse p) = collapse (m.act p) := by
  obtain ⟨f, hf⟩ := m.exists_map
  obtain ⟨g, hg⟩ := m.reverse.exists_map
  have h : LeftInverse g f := by
    intro x
    obtain ⟨p, rfl⟩ := collapse_onto x
    rw [hf, hg, undo]
  have h' : RightInverse g f := by
    intro x
    obtain ⟨p, rfl⟩ := collapse_onto x
    rw [hg, hf]
    have he : m.reverse.reverse = m := by
      cases m
      simp [reverse]
    have hu := m.reverse.undo p
    rw [he] at hu
    rw [hu]
  exact ⟨⟨⟨f, g, h, h'⟩, f.continuous, g.continuous⟩, hf⟩

end Motion

theorem on_seam {x y} (hx : charAt 0 (proj x) = 1) (hy : charAt 0 (proj y) = 1) :
    ∃ e : Space ≃ₜ Space, e x = y := by
  obtain ⟨p, rfl⟩ := collapse_onto x
  obtain ⟨q, rfl⟩ := collapse_onto y
  rw [proj_collapse] at hx hy
  let m : Motion := ⟨Homeomorph.refl _, fun _ ↦ Iff.rfl, fun _ ↦ Iff.rfl, base q / base p,
    by rw [char_div, hx, hy, div_one]⟩
  obtain ⟨e, he⟩ := m.realizes
  have hm := m.seam_act hx
  refine ⟨e, (he p).trans (identify (hm.2.trans ?_) hm.1)⟩
  exact div_mul_cancel _ _

end TopologyByExample.HalfSolenoid
