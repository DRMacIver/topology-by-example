/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Taper
public import TopologyByExample.Theorems.OpenApproximation.Saturation
import Mathlib.Tactic.Linarith

/-!
# Vertical motions in a rectangular chart

Near the origin the domain is cut out by two lower bounds, either of which can
be vacuous. Tapered displacements preserving one coordinate and staying in the
domain form a compact lower semicontinuous relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

/-- A local description as the part of an axis-aligned quadrant inside a square. -/
structure Patch (B : Set P) where
  /-- Radius of the square in chart coordinates. -/
  r : ℝ
  /-- Lower bound on the horizontal coordinate. -/
  a : ℝ
  /-- Lower bound on the vertical coordinate. -/
  b : ℝ
  positive : 0 < r
  local_iff : ∀ z ∈ ball (0 : P) r, z ∈ B ↔ a ≤ z.1 ∧ b ≤ z.2

namespace Patch

variable {B : Set P} (C : Patch B) {x y : P}

theorem in_ball (z : P) : z ∈ ball (0 : P) C.r ↔ |z.1| < C.r ∧ |z.2| < C.r := by
  simp only [mem_ball, dist_eq_max, Prod.fst_zero, Prod.snd_zero, sub_zero, max_lt_iff]

theorem inside (hx : x ∈ ball (0 : P) C.r) (hx' : C.a < x.1) (hx'' : C.b < x.2) :
    x ∈ interior B := by
  let U : Set P := ball 0 C.r ∩ {z | C.a < z.1} ∩ {z | C.b < z.2}
  have hu : IsOpen U := (isOpen_ball.inter (isOpen_lt continuous_const continuous_fst)).inter
    (isOpen_lt continuous_const continuous_snd)
  exact mem_interior.mpr ⟨U, fun z hz ↦ (C.local_iff z hz.1.1).mpr
    ⟨le_of_lt hz.1.2, le_of_lt hz.2⟩, hu, ⟨⟨hx, hx'⟩, hx''⟩⟩

/-- The allowed vertical moves. -/
def rel (x y : P) : Prop :=
  y ∈ B ∧ y.1 = x.1 ∧ dist x y ≤ taper 0 C.r x

theorem refl (hx : x ∈ B) : C.rel x x :=
  ⟨hx, rfl, by rw [dist_self]; exact taper_nonneg _ _ _⟩

theorem active (h : C.rel x y) (hne : x ≠ y) :
    x ∈ ball (0 : P) C.r ∧ y ∈ ball (0 : P) C.r :=
  taper_inside h.2.2 hne

private def chooseY (s : ℝ) (z : P) : P :=
  (z.1, min (z.2 + taper 0 C.r z)
    (max s (max (z.2 - taper 0 C.r z) (min z.2 C.b))))

private theorem continuous_chooseY (s : ℝ) : Continuous (C.chooseY s) :=
  continuous_fst.prodMk ((continuous_snd.add (continuous_taper _ _)).min
    (continuous_const.max ((continuous_snd.sub (continuous_taper _ _)).max
      (continuous_snd.min continuous_const))))

private theorem interval (s : ℝ) (z : P) : z.2 - taper 0 C.r z ≤ (C.chooseY s z).2 ∧
    min z.2 C.b ≤ (C.chooseY s z).2 ∧ (C.chooseY s z).2 ≤ z.2 + taper 0 C.r z := by
  have h := taper_nonneg (0 : P) C.r z
  exact ⟨le_min (by linarith) ((le_max_left _ _).trans (le_max_right _ _)),
    le_min ((min_le_left _ _).trans (le_add_of_nonneg_right h))
      ((le_max_right _ _).trans (le_max_right _ _)), min_le_left _ _⟩

private theorem choice (s : ℝ) (hx : x ∈ B) : C.rel x (C.chooseY s x) := by
  have h : dist x (C.chooseY s x) ≤ taper 0 C.r x := by
    change dist ((x.1, x.2) : P) (x.1, (C.chooseY s x).2) ≤ _
    rw [dist_vertical, abs_le]
    have hs := C.interval s x
    constructor <;> linarith
  refine ⟨?_, rfl, h⟩
  by_cases he : x = C.chooseY s x
  · exact he ▸ hx
  obtain ⟨ha, hb⟩ := taper_inside h he
  obtain ⟨hl, hm⟩ := (C.local_iff _ ha).mp hx
  exact (C.local_iff _ hb).mpr ⟨hl, (le_min hm le_rfl).trans (C.interval s x).2.1⟩

private theorem choice_eq (h : C.rel x y) : C.chooseY y.2 x = y := by
  have h₁ := abs_le.mp ((snd_bound x y).trans h.2.2)
  have h₂ : min x.2 C.b ≤ y.2 := by
    by_cases he : x = y
    · rw [he]
      exact min_le_left _ _
    exact (min_le_right _ _).trans ((C.local_iff _ (C.active h he).2).mp h.1).2
  refine Prod.ext ?_ ?_
  · exact h.2.1.symm
  simp only [chooseY, max_eq_left (max_le (by linarith : x.2 - taper 0 C.r x ≤ y.2) h₂),
    min_eq_right (by linarith : y.2 ≤ x.2 + taper 0 C.r x)]

/-- The vertical slide as a continuous family of compact sets. -/
def family (hb : IsCompact B) : Family B B where
  value x := {y | C.rel x y}
  closed := (hb.isClosed.preimage continuous_fst).inter
    ((hb.isClosed.preimage continuous_snd).inter
      ((isClosed_eq continuous_snd.fst continuous_fst.fst).inter
        (isClosed_le (continuous_fst.dist continuous_snd)
          ((continuous_taper 0 C.r).comp continuous_fst))))
  lower := by
    rintro x _ U hu ⟨y, hy, hyu⟩
    exact ⟨_, hu.preimage (C.continuous_chooseY y.2), show C.chooseY y.2 x ∈ U from
      (C.choice_eq hy).symm ▸ hyu, fun _ hz hx ↦ ⟨_, C.choice y.2 hx, hz⟩⟩
  subset := fun _ _ _ h ↦ h.1
  nonempty := fun _ hx ↦ ⟨_, C.refl hx⟩

end Patch

end TopologyByExample.CarpetMotions
