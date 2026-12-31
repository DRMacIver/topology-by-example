/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Quadrants

/-!
# Ray degree of a closed wall

Each of the two increasing paths across an occupied and empty
square of octants crosses the boundary exactly once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

/-- Quadrants of a piece containing the given direction. -/
def sector (f g : Mask) (d e : Dir) : Prop := IsQuad e ∧ Part d e ∧ f.piece g e

theorem sector.part (h : f.sector g d e) : f.piece g d := h.2.2.part h.2.1

theorem sector.smaller (h : f.sector g d e) {u : Dir} (hu : Part u d) : f.sector g u e :=
  ⟨h.1, hu.trans h.2.1, h.2.2⟩

theorem sector_top {t : Bool} (h : i ≠ j) (p : Bits)
    (hw : f.wall (quad j (fill (ray i t) p))) (hm : g (fill (ray i t) p)) :
    f.sector g (ray i t) (quad j (fill (ray i t) p)) :=
  ⟨⟨_, _, rfl⟩, quad_top h _ _, hw, ⟨_, quad_part.mpr (fun _ _ ↦ rfl), hm⟩⟩

theorem upper_ne_lower {t : Bool} (h : Tri i j k) (p : Bits) :
    quad j (fill (ray i t) p) ≠ quad j (fill (ray i t) (neg p)) := by
  intro he
  have hk := (quad_ext he).2 k h.jk.symm
  rw [fill_none _ (ray_other h.ik.symm _), fill_none _ (ray_other h.ik.symm _), neg_apply] at hk
  exact (Bool.not_eq_self _).mp hk.symm

private theorem selection {t : Bool} (hf : f.Inc p)
    (hw : f.wall (ray i t)) (h : Tri i j k) :
    let a := quad j (fill (ray i t) (neg p))
    let b := quad k (fill (ray i t) p)
    ∃ r, f.sector Mask.all (ray i t) r ∧ (r = a ∨ r = b) ∧
      ∀ e, f.wall e → e = a ∨ e = b → e = r := by
  dsimp only
  by_cases ha : f.wall (quad j (fill (ray i t) (neg p)))
  · refine ⟨_, sector_top h.ij _ ha trivial, .inl rfl, fun e he he' ↦ ?_⟩
    rcases he' with h' | rfl
    · exact h'
    exact ((hf.opposite hw h).mp ha he).elim
  have hb := not_not.mp (mt (hf.opposite hw h).mpr ha)
  refine ⟨_, sector_top h.ik _ hb trivial, .inr rfl, fun e he he' ↦ ?_⟩
  rcases he' with rfl | h'
  · exact (ha he).elim
  exact h'

theorem Inc.two (hf : f.Inc p) (hd : IsRay d) (hw : f.wall d) :
    ∃ a b, a ≠ b ∧ ∀ e, f.sector Mask.all d e ↔ e = a ∨ e = b := by
  obtain ⟨i, t, rfl⟩ := hd
  have h := cyclic i
  obtain ⟨a, ha, ha', h₁⟩ := selection hf hw h
  obtain ⟨b, hb, hb', h₂⟩ := selection hf hw h.flip
  refine ⟨a, b, ?_, fun e ↦ ⟨fun he ↦ ?_, ?_⟩⟩
  · intro he
    subst b
    rcases ha' with rfl | rfl <;> rcases hb' with he | he
    · exact h.jk (quad_ext he).1
    · exact upper_ne_lower h _ he.symm
    · exact upper_ne_lower h.flip _ he
    exact h.jk.symm (quad_ext he).1
  · rcases h.quad_options t p he.1 he.2.1 with h' | h' | h' | h'
    · exact .inl (h₁ _ he.2.2.1 (.inl h'))
    · exact .inl (h₁ _ he.2.2.1 (.inr h'))
    · exact .inr (h₂ _ he.2.2.1 (.inl h'))
    exact .inr (h₂ _ he.2.2.1 (.inr h'))
  rintro (rfl | rfl)
  · exact ha
  exact hb

end TopologyByExample.FixedPointIndex.Cubical.Mask
