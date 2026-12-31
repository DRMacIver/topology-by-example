/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Lift
public import TopologyByExample.Spaces.Octagon.Slide

/-!
# Projecting the finite cover back to the surface

Send sheet one to the second graph and every other sheet to the first.
Each lifted core goes to a central circle of the surface. On each
collar interpolate both the height and the angular offset to reach the
corresponding lifted core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Sheets

open Bridge Surface

/-- Choose the second graph on sheet one only. -/
def poleAt (s : Sheet) : I := if s = 1 then 1 else 0

theorem poleAt_zero : poleAt 0 = 0 := rfl
theorem poleAt_one : poleAt 1 = 1 := rfl

/-- Interpolate to the central circle. -/
def towards (s : Sheet) : C(I, I) :=
  ⟨Icc.convexComb (poleAt s) center.val, Icc.continuous_convexComb _ _⟩

@[simp] theorem towards_zero (s : Sheet) : towards s 0 = poleAt s := Icc.convexComb_zero _ _
@[simp] theorem towards_one (s : Sheet) : towards s 1 = center.val := Icc.convexComb_one _ _

/-- Map the graphs to the two graph copies on the surface. -/
def graphsDown : C(Graphs, Surface) :=
  collect fun s ↦ if s = 1 then last attach attach else first attach attach

theorem graphsDown_apply (s : Sheet) (x : Theta) :
    graphsDown ⟨s, x⟩ = if s = 1 then right x else left x := by
  rw [graphsDown, collect_apply]
  split <;> rfl

variable (b : Bool)

/-- The lifted cores map to the central circles of their annuli. -/
def circlesDown : C(Circles b, Surface) :=
  collect fun i ↦ collect fun _ ↦ (ringMap i).comp
    ((ContinuousMap.const _ center.val).prodMk (.id _))

theorem circlesDown_apply (i : Fin 3) (u : Block b i) (x : Turn) :
    circlesDown b ⟨i, u, x⟩ = line attach attach center.val ⟨i, x⟩ := rfl

/-- Gradually rotate a collar to match its shifted endpoint on the core. -/
def rotate (s : Sheet) (i : Fin 3) : C(I, Turn) :=
  ⟨fun t ↦ step (mult b i) (twist i) ((label b i s).val * t.val), by fun_prop⟩

@[simp] theorem rotate_zero (s : Sheet) (i : Fin 3) : rotate b s i 0 = 0 := by simp [rotate]

@[simp] theorem rotate_one (s : Sheet) (i : Fin 3) : rotate b s i 1 = offset b i s := by
  simp [rotate, offset]

theorem rotate_first (i : Fin 3) (t : I) : rotate b 0 i t = 0 := by
  simp [rotate, label_zero]

theorem rotate_second (i : Fin 3) (t : I) :
    rotate b 1 i t = step (mult b i) (twist i) t.val := by
  simp [rotate, label_one]

/-- Project a lifted collar to the annulus with its prescribed rotation. -/
def downBand (s : Sheet) (i : Fin 3) : C(I × Turn, Surface) :=
  ⟨fun z ↦ ringMap i (towards s z.1, z.2 + rotate b s i z.1), by fun_prop⟩

/-- Project all collars. -/
def down : C(I × Collars, Surface) := bands fun s ↦ bands (downBand b s)

theorem down_apply (s : Sheet) (i : Fin 3) (t : I) (x : Turn) :
    down b (t, ⟨s, i, x⟩) =
      line attach attach (towards s t) ⟨i, x + rotate b s i t⟩ := rfl

theorem down_zero (a : Collars) : down b (0, a) = graphsDown (start a) := by
  obtain ⟨s, i, x⟩ := a
  rw [down_apply, towards_zero, rotate_zero, add_zero, poleAt]
  change _ = graphsDown ⟨s, gamma i x⟩
  rw [graphsDown_apply]
  split
  · exact line_one _ _ _
  exact line_zero _ _ _

theorem down_one (a : Collars) : down b (1, a) = circlesDown b (finish b a) := by
  obtain ⟨s, i, x⟩ := a
  rw [down_apply, towards_one, rotate_one, finish_apply, circlesDown_apply]

/-- Projection back to the surface. -/
def back : C(Cover b, Surface) :=
  desc start (finish b) graphsDown (circlesDown b) (down b) (down_zero b) (down_one b)

theorem back_bandAt (s : Sheet) (i : Fin 3) (t : I) (x : Turn) :
    back b (bandAt b s i (t, x)) =
      line attach attach (towards s t) ⟨i, x + rotate b s i t⟩ := by
  rw [bandAt_apply, back, desc_line, down_apply]

theorem back_circleAt (i : Fin 3) (x : Turn) :
    back b (circleAt b i x) = line attach attach center.val ⟨i, x⟩ := rfl

end TopologyByExample.CWOctagon.Sheets
