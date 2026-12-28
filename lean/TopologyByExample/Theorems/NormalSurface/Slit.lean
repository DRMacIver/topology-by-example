/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Scale

/-!
# Adjoining a single ray

At a horizontal coordinate where only the lower half-line was present,
adjoin the missing ray. All old points retain their vertical ordering.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

/-- A continuous scale positive everywhere except at a prescribed point. -/
structure Pin (a : ℝ) where
  /-- Width controlling the rescaling. -/
  w : ℝ → ℝ
  cont : Continuous w
  root : w a = 0
  pos : ∀ x, x ≠ a → 0 < w x

namespace Pin

variable {a : ℝ} (w : Pin a) {f : Chart}

theorem nonneg (x : ℝ) : 0 ≤ w.w x := by
  by_cases hx : x = a
  · rw [hx, w.root]
  exact (w.pos x hx).le

/-- The new height agrees with the rescaling on the old domain. -/
def height (f : Chart) (p : Point) :=
  if f.z p < 1 then scale (w.w p.x) (f.z p) else if p.x = a then tip p.y else 1

theorem old {p : Point} (hp : p ∈ f.domain) :
    w.height f p = scale (w.w p.x) (f.z p) := ite_eq_left hp

theorem old_lt {p : Point} (hp : p ∈ f.domain) : w.height f p < 1 := by
  rw [w.old hp]
  exact scale_lt (w.nonneg _) ⟨f.pos p, hp⟩

theorem other {p : Point} (h : p ∉ f.domain) (hx : p.x ≠ a) : w.height f p = 1 := by
  rw [height, ite_eq_right (show ¬f.z p < 1 from h), ite_eq_right hx]

theorem added {p : Point} (h : p ∉ f.domain) (hx : p.x = a) : w.height f p = tip p.y := by
  rw [height, ite_eq_right (show ¬f.z p < 1 from h), ite_eq_left hx]

theorem bound (hb : base.domain ⊆ f.domain) (p : Point) : w.height f p ∈ Ioc 0 1 := by
  by_cases h : p ∈ f.domain
  · exact ⟨(w.old h).symm ▸ scale_pos (w.nonneg _) ⟨f.pos p, h⟩, (w.old_lt h).le⟩
  by_cases hx : p.x = a
  · have hp := le_of_not_gt fun he ↦ h (hb (base_mem.mpr he))
    rw [w.added h hx]
    exact ⟨lt_of_lt_of_le (by norm_num) (tip_lower hp), (tip_lt hp).le⟩
  rw [w.other h hx]
  exact ⟨zero_lt_one, le_rfl⟩

theorem strict (hb : base.domain ⊆ f.domain) (x y z : ℝ) (h : y < z)
    (hy : w.height f ⟨x, y⟩ < 1) : w.height f ⟨x, y⟩ < w.height f ⟨x, z⟩ := by
  by_cases hz : (⟨x, z⟩ : Point) ∈ f.domain
  · have h' : (⟨x, y⟩ : Point) ∈ f.domain := lt_of_le_of_lt (f.mono x h.le) hz
    rw [w.old hz, w.old h']
    exact scale_strict (w.nonneg x) (f.pos _) (f.strict x _ _ h h') hz
  by_cases hx : x = a
  · subst x
    rw [w.added hz rfl]
    by_cases he : (⟨a, y⟩ : Point) ∈ f.domain
    · have hn : 0 ≤ z := le_of_not_gt fun he' ↦ hz (hb (base_mem.mpr he'))
      rw [w.old he, show (⟨a, y⟩ : Point).x = a from rfl, w.root, scale_zero]
      exact lt_of_lt_of_le (div_lt_div_of_pos_right he zero_lt_two) (tip_lower hn)
    rw [w.added he rfl]
    exact tip_strict (le_of_not_gt fun hl ↦ he (hb (base_mem.mpr hl))) h
  rw [w.other hz hx]
  exact hy

theorem mono (hb : base.domain ⊆ f.domain) (x : ℝ) :
    Monotone (fun y ↦ w.height f ⟨x, y⟩) := by
  intro y z h
  rcases h.eq_or_lt with rfl | hl
  · exact le_rfl
  by_cases hy : w.height f ⟨x, y⟩ < 1
  · exact (w.strict hb x y z hl hy).le
  have h' : (⟨x, y⟩ : Point) ∉ f.domain := fun h ↦ hy (w.old_lt h)
  have hz : (⟨x, z⟩ : Point) ∉ f.domain := fun h ↦ h' (lt_of_le_of_lt (f.mono x hl.le) h)
  have hx : x ≠ a := by
    intro he
    have hn : 0 ≤ y := le_of_not_gt fun h ↦ h' (hb (base_mem.mpr h))
    exact hy ((w.added h' he).trans_lt (tip_lt hn))
  exact (w.bound hb _).2.trans_eq (w.other hz hx).symm

end Pin

end TopologyByExample.NormalSurface
