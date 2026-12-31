/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.SpineCover

/-!
# Lifting the attaching map

Use the graph copies on sheets zero and one. The middle band connects
the two ends over each core because the offset on sheet one is exactly
a signed p-th of a turn.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Sheets

open Bridge Thirds Spine

variable (b : Bool)

/-- Graph inclusion on a fixed sheet. -/
def graphAt (s : Sheet) : C(Theta, Cover b) :=
  (first start (finish b)).comp (summand (fun _ ↦ Theta) s)

/-- The lifted core on the distinguished block. -/
def circleAt (i : Fin 3) : C(Turn, Cover b) :=
  (last start (finish b)).comp ((summand (fun j ↦ Σ _ : Block b j, Turn) i).comp
    (summand (fun _ ↦ Turn) (block b i 0)))

/-- A radial collar at a prescribed sheet and cuff. -/
def bandAt (s : Sheet) (i : Fin 3) : C(I × Turn, Cover b) :=
  (tube start (finish b)).comp ((ContinuousMap.id I).prodMap
    ((summand (fun _ ↦ Cuffs) s).comp (summand (fun _ ↦ Turn) i)))

theorem bandAt_apply (s : Sheet) (i : Fin 3) (t : I) (x : Turn) :
    bandAt b s i (t, x) = line start (finish b) t ⟨s, i, x⟩ := rfl

theorem bandAt_zero (s : Sheet) (i : Fin 3) (x : Turn) :
    bandAt b s i (0, x) = graphAt b s (gamma i x) := line_zero _ _ _

/-- Lifting the twist on the middle band. -/
def twistAt (i : Fin 3) : C(I × Turn, Cover b) :=
  ⟨fun z ↦ circleAt b i (z.2 + step (mult b i) (twist i) z.1.val), by fun_prop⟩

theorem match_zero (i : Fin 3) (x : Turn) : bandAt b 0 i (1, x) = twistAt b i (0, x) := by
  rw [bandAt_apply, line_one, finish_apply, offset_zero]
  change _ = circleAt b i (x + step (mult b i) (twist i) 0)
  rw [step_zero]
  rfl

theorem match_one (i : Fin 3) (x : Turn) : bandAt b 1 i (1, x) = twistAt b i (1, x) := by
  rw [bandAt_apply, line_one, finish_apply, offset_one, block_one]
  rfl

/-- Use sheet zero on the first collar and sheet one on the second. -/
def annulusAt (i : Fin 3) : C(I × Turn, Cover b) :=
  paste (bandAt b 0 i) (twistAt b i) (bandAt b 1 i) (match_zero b i) (match_one b i)

/-- Lift the attaching map to the finite covering. -/
def raised : C(Surface, Cover b) :=
  Surface.assemble (graphAt b 0) (graphAt b 1) (annulusAt b)
    (fun i x ↦ by rw [← lower_zero, annulusAt, paste_lower, bandAt_zero])
    (fun i x ↦ by rw [← upper_zero, annulusAt, paste_upper, bandAt_zero])

theorem raised_lower (i : Fin 3) (t : I) (x : Turn) :
    raised b (line attach attach (lower t) ⟨i, x⟩) = bandAt b 0 i (t, x) := by
  rw [raised, Surface.assemble_line, annulusAt, paste_lower]

theorem raised_upper (i : Fin 3) (t : I) (x : Turn) :
    raised b (line attach attach (upper t) ⟨i, x⟩) = bandAt b 1 i (t, x) := by
  rw [raised, Surface.assemble_line, annulusAt, paste_upper]

theorem raised_central (i : Fin 3) (t : I) (x : Turn) :
    raised b (line attach attach (central t) ⟨i, x⟩) =
      circleAt b i (x + step (mult b i) (twist i) t.val) := by
  rw [raised, Surface.assemble_line, annulusAt, paste_central]
  rfl

theorem project_bandAt (s : Sheet) (i : Fin 3) (t : I) (x : Turn) :
    project b (bandAt b s i (t, x)) = spoke (mult b) i (t, x) := by
  rw [bandAt_apply, project, map_line]
  rfl

theorem project_circleAt (i : Fin 3) (x : Turn) :
    project b (circleAt b i x) = core (mult b) i (wind (mult b i) x) := rfl

theorem projection : (project b).comp (raised b) = attaching b := by
  apply ContinuousMap.ext
  rintro (x | y | ⟨t, i, x⟩)
  · rfl
  · rfl
  rw [ContinuousMap.comp_apply, attaching, ← line_mid]
  rcases cases_time t.val with ⟨s, hs⟩ | ⟨s, hs⟩ | ⟨s, hs⟩
  · rw [hs, raised_lower, boundary_lower, project_bandAt]
  · rw [hs, raised_central, boundary_central, project_circleAt, wind_add,
      wind_step (mult_pos _ _), turnPath_apply]
  rw [hs, raised_upper, boundary_upper, project_bandAt]

end TopologyByExample.CWOctagon.Sheets
