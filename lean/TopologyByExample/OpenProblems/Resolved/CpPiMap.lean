/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpPiBounds

/-!
# A continuous injection with countably many marker coordinates

On a segment open at the left and closed at the right, the last positive
marker determines the segment, and its value determines the exact position
there. With this parameter recovered, the coordinates of the input function
can be read separately inside intervals of strictly positive width.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpPi

/-- The positive real parameter and the remaining coordinates. -/
abbrev Source := Ioi (0 : ℝ) × (ℝ → ℝ)

/-- The countably many marker coordinates. -/
def marks (d : Data) (a : Source) (j : ℕ) : ℝ :=
  line (marker d j) a.1.val

/-- The coordinates filled in the interpolated cube. -/
def output (d : Data) (a : Source) (x : ℝ) : ℝ :=
  line (corner d x) a.1.val + line width a.1.val * Real.sigmoid (a.2 x)

/-- The full injection. -/
def code (d : Data) (a : Source) : (ℕ → ℝ) × (ℝ → ℝ) := (marks d a, output d a)

theorem continuous_code (d : Data) : Continuous (code d) := by
  have h : Continuous (fun a : Source ↦ a.1.val) := continuous_subtypeVal.comp continuous_fst
  exact (continuous_pi fun j ↦ (continuous_line (marker d j)).comp h).prodMk
    (continuous_pi fun x ↦ ((continuous_line (corner d x)).comp h).add
      (((continuous_line width).comp h).mul
        (continuous_sigmoid.comp ((continuous_apply x).comp continuous_snd))))

theorem marks_eq (d : Data) {a b : Source} (he : marks d a = marks d b) : a.1 = b.1 := by
  obtain ⟨n, r, hr, ht⟩ := segment a.1.val a.1.property
  obtain ⟨m, s, hs, hu⟩ := segment b.1.val b.1.property
  have h (j : ℕ) :
      (1 - r.val) * marker d j n + r.val * marker d j (n + 1) =
        (1 - s.val) * marker d j m + s.val * marker d j (m + 1) := by
    have e := congrFun he j
    rw [marks, marks, ht, hu, line_eq _ _ _ r.property, line_eq _ _ _ s.property] at e
    exact e
  rcases lt_trichotomy n m with hnm | rfl | hmn
  · have e := h (m + 1)
    rw [marker_before d (m + 1) n (by omega), marker_before d (m + 1) (n + 1) (by omega),
      marker_before d (m + 1) m (by omega), marker_self] at e
    linarith
  · have e := h (n + 1)
    rw [marker_before d (n + 1) n (by omega), marker_self] at e
    apply Subtype.ext
    linarith
  · have e := h (n + 1)
    rw [marker_before d (n + 1) n (by omega), marker_self, marker_before d (n + 1) m (by omega),
      marker_before d (n + 1) (m + 1) (by omega)] at e
    linarith

theorem injective_code (d : Data) : Injective (code d) := by
  intro a b h
  have ht := marks_eq d (a := a) (b := b) (congrArg Prod.fst h)
  refine Prod.ext ht ?_
  funext x
  have he : output d a x = output d b x := congrFun (congrArg Prod.snd h) x
  unfold output at he
  rw [ht] at he
  exact Real.sigmoid_injective
    (mul_left_cancel₀ (line_width_pos _ b.1.property).ne' (add_left_cancel he))

end TopologyByExample.OpenProblems.Resolved.CpPi
