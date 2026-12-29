/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Axis
public import TopologyByExample.Theorems.PL.Directions
import Mathlib.Tactic.Linarith

/-!
# Displacing the extended edge with fixed transverse coordinates

Within each fibre, slide to the right through a fraction of the excess
depth. On the boundary of the band the excess vanishes. At full depth the
speed is one eighth of an edge per unit time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL.Edge

open scoped unitInterval

/-- The closed tube is cut out by requiring at least this much mass on the edge. -/
def threshold : ℝ := 3 / 4

theorem threshold_pos : 0 < threshold := by norm_num [threshold]

/-- Taper the displacement to zero at the boundary of each fibre. -/
def push (t : I) (b u : ℝ) : ℝ :=
  slide (threshold - b) (2 * b - threshold) (b - threshold) (t.val / 2) u

theorem push_strictMono (t : I) (b : ℝ) : StrictMono (push t b) :=
  slide_strictMono _ _ _ (abs_lt.mpr
    ⟨by linarith [t.property.1], by linarith [t.property.2]⟩)

theorem push_formula (t : I) {b u : ℝ} (h : threshold ≤ depth b u) :
    push t b u = u + t.val / 2 * (depth b u - threshold) := by
  have he : ramp (threshold - b) (2 * b - threshold) (b - threshold) u =
      depth b u - threshold := by
    rw [ramp, show u - (threshold - b) = b + u - threshold by ring,
      show 2 * b - threshold - u = 2 * b - u - threshold by ring,
      min_sub_sub_right, min_sub_sub_right]
    exact max_eq_right (sub_nonneg.mpr h)
  rw [push, slide, he]

theorem push_mem_iff (t : I) (b u : ℝ) :
    threshold ≤ depth b (push t b u) ↔ threshold ≤ depth b u := by
  have h := push_strictMono t b
  have ha : push t b (threshold - b) = threshold - b := slide_eq _ (.inr (.inl le_rfl))
  have hb : push t b (2 * b - threshold) = 2 * b - threshold := slide_eq _ (.inr (.inr le_rfl))
  rw [le_depth, le_depth, ← ha, ← hb, h.le_iff_le, h.le_iff_le, ha, hb]

variable {P : Type*} [PartialOrder P] [Fintype P] {p q : P}

/-- Transverse coordinates on the edge from p to q. -/
abbrev CrossSection (p q : P) := Directions (Iio p) × Directions (Ioi q)

/-- Mass left for the two signed endpoint coordinates. -/
def length (z : CrossSection p q) : ℝ := 1 - z.1.mass - z.2.mass

@[fun_prop]
theorem continuous_length : Continuous (length (p := p) (q := q)) :=
  (continuous_const.sub (Directions.continuous_mass.comp continuous_fst)).sub
    (Directions.continuous_mass.comp continuous_snd)

/-- The closed band of transverse weights and positions. -/
def band (p q : P) : Set (CrossSection p q × ℝ) :=
  {x | threshold ≤ depth (length x.1) x.2}

/-- A slide within the band, keeping each transverse weight constant. -/
def slideBand (t : I) (x : band p q) : band p q :=
  ⟨(x.val.1, push t (length x.val.1) x.val.2), (push_mem_iff ..).mpr x.property⟩

theorem continuous_slideBand :
    Continuous fun x : I × band p q ↦ slideBand x.1 x.2 := by
  have hc : Continuous (fun x : I × band p q ↦ x.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  have hl := continuous_length.comp hc.fst
  have ht : Continuous (fun x : I × band p q ↦ x.1.val) :=
    continuous_subtypeVal.comp continuous_fst
  exact Continuous.subtype_mk (hc.fst.prodMk (continuous_slide (continuous_const.sub hl)
    ((continuous_const.mul hl).sub continuous_const) (hl.sub continuous_const)
    (ht.div_const 2) hc.snd)) _

theorem slideBand_start (x : band p q) : slideBand 0 x = x := by
  apply Subtype.ext
  simp [slideBand, push, slide]

theorem slideBand_bijective (t : I) : Bijective (slideBand (p := p) (q := q) t) := by
  constructor
  · rintro ⟨⟨v, x⟩, _⟩ ⟨⟨w, y⟩, _⟩ h
    replace h : (v, push t (length v) x) = (w, push t (length w) y) := congrArg Subtype.val h
    obtain rfl : v = w := congrArg Prod.fst h
    exact Subtype.ext (Prod.ext rfl ((push_strictMono t _).injective (congrArg Prod.snd h)))
  · rintro ⟨⟨v, y⟩, hy⟩
    obtain ⟨x, hx⟩ := (show Surjective (push t (length v)) from slide_surjective _ _ _ _) y
    refine ⟨⟨(v, x), (push_mem_iff t _ x).mp ?_⟩, Subtype.ext (Prod.ext rfl hx)⟩
    rw [hx]
    exact hy

theorem slideBand_snd (t : I) (x : band p q) :
    (slideBand t x).val.2 = x.val.2 + t.val / 2 * (depth (length x.val.1) x.val.2 - threshold) :=
  push_formula t x.property

end TopologyByExample.PL.Edge
