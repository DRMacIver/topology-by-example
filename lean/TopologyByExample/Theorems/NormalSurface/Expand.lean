/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Slit

/-!
# A larger plane containing one more ray

The new coordinates form another chart. On the old plane, the only
denominator involving the scale is positive even at its zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

/-- A horizontal coordinate at which the entire upper half-line is still missing. -/
def Fresh (f : Chart) (a : ℝ) : Prop := ∀ y : ℝ, 0 ≤ y → (⟨a, y⟩ : Point) ∉ f.domain

namespace Pin

variable {a : ℝ} (w : Pin a) {f : Chart}

theorem onto (h : Fresh f a) (x t : ℝ) (ht : t ∈ Band) :
    ∃ y, w.height f ⟨x, y⟩ = t := by
  by_cases hx : x = a
  · subst x
    rcases lt_or_ge t (1 / 2) with hl | hl
    · have hh : 2 * t ∈ Band := ⟨by linarith [ht.1], by linarith⟩
      obtain ⟨y, hy⟩ := f.onto a _ hh
      have hm : (⟨a, y⟩ : Point) ∈ f.domain := hy.trans_lt hh.2
      refine ⟨y, ?_⟩
      rw [w.old hm, hy, show (⟨a, y⟩ : Point).x = a from rfl, w.root, scale_zero]
      ring
    obtain ⟨r, hr, he⟩ := tip_onto hl ht.2
    exact ⟨r, (w.added (h r hr) rfl).trans he⟩
  obtain ⟨r, hr, he⟩ := scale_onto (w.pos x hx) ht
  obtain ⟨y, hy⟩ := f.onto x _ hr
  have hm : (⟨x, y⟩ : Point) ∈ f.domain := hy.trans_lt hr.2
  refine ⟨y, ?_⟩
  rw [w.old hm, hy]
  exact he

/-- The enlarged chart. -/
def extend (hb : base.domain ⊆ f.domain) (h : Fresh f a) : Chart where
  z := w.height f
  pos p := (w.bound hb p).1
  bound p := (w.bound hb p).2
  mono := w.mono hb
  strict := w.strict hb
  onto := w.onto h

theorem domain (hb : base.domain ⊆ f.domain) (h : Fresh f a) (p : Point) :
    p ∈ (w.extend hb h).domain ↔ p ∈ f.domain ∨ p.x = a := by
  change w.height f p < 1 ↔ _
  by_cases hp : p ∈ f.domain
  · exact iff_of_true (w.old_lt hp) (Or.inl hp)
  by_cases hx : p.x = a
  · rw [w.added hp hx]
    have h' : 0 ≤ p.y := le_of_not_gt fun hl ↦ hp (hb (base_mem.mpr hl))
    exact iff_of_true (tip_lt h') (Or.inr hx)
  rw [w.other hp hx]
  simp [hp, hx]

theorem continuous_height : Continuous (w.height f ∘ f.read) := by
  have he : w.height f ∘ f.read = fun p : Strip ↦ scale (w.w p.1) p.2 := by
    funext p
    rw [Function.comp_apply, w.old (f.mem p), f.height_read]
    rfl
  rw [he]
  have h₁ : Continuous fun p : Strip ↦ (p.2 : ℝ) := continuous_subtypeVal.comp continuous_snd
  have h₂ : Continuous fun p : Strip ↦ w.w p.1 := w.cont.comp continuous_fst
  exact h₁.mul ((continuous_const.add
    (h₂.div (h₂.add (continuous_const.sub h₁)) (fun p ↦
      (add_pos_of_nonneg_of_pos (w.nonneg p.1) (sub_pos.mpr p.2.property.2)).ne'))).div_const _)

theorem extension (hb : base.domain ⊆ f.domain) (h : Fresh f a) :
    (w.extend hb h).Extends f :=
  ⟨fun _ hp ↦ w.old_lt hp, w.continuous_height⟩

end Pin

end TopologyByExample.NormalSurface
