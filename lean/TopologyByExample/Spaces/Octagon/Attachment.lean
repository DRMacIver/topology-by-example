/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Retraction

/-!
# Incompressibility of the common surface

The projection back to the surface after lifting the boundary map changes
only the height and the angle on the annuli. It is homotopic to the
identity. The lift is therefore injective on fundamental groups, and the
same follows downstairs by the covering property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

namespace Thirds

variable {Y : Type} [TopologicalSpace Y]
  (l m r : C(I, Y)) (hl : l 1 = m 0) (hr : r 1 = m 1)

/-- The concatenation of three parametrized intervals, reversing the third. -/
def join (hl : l 1 = m 0) (hr : r 1 = m 1) : C(I, Y) :=
  (paste (l.comp .fst) (m.comp .fst) (r.comp .fst) (fun _ ↦ hl) (fun _ ↦ hr)).comp
    ((ContinuousMap.id I).prodMk (.const _ ()))

@[simp] theorem join_lower (t : I) : join l m r hl hr (lower t) = l t :=
  paste_lower (l.comp .fst) (m.comp .fst) (r.comp .fst) (fun _ ↦ hl) (fun _ ↦ hr) t ()

@[simp] theorem join_upper (t : I) : join l m r hl hr (upper t) = r t :=
  paste_upper (l.comp .fst) (m.comp .fst) (r.comp .fst) (fun _ ↦ hl) (fun _ ↦ hr) t ()

@[simp] theorem join_central (t : I) : join l m r hl hr (central t) = m t :=
  paste_central (l.comp .fst) (m.comp .fst) (r.comp .fst) (fun _ ↦ hl) (fun _ ↦ hr) t ()

end Thirds

namespace Sheets

open Bridge Thirds

/-- Height on the surface after lifting and projecting. -/
def schedule : C(I, I) :=
  Thirds.join (towards 0) (.const _ center.val) (towards 1) (towards_one _) (towards_one _)

theorem schedule_zero : schedule 0 = 0 := by
  erw [← lower_zero, schedule, join_lower, towards_zero, poleAt_zero, lower_zero]

theorem schedule_one : schedule 1 = 1 := by
  erw [← upper_zero, schedule, join_upper, towards_zero, poleAt_one, upper_zero]

/-- Angular displacement increases on the middle third, then decreases to zero. -/
def excursion : C(I, I) :=
  Thirds.join (.const _ 0) (.id _) (.id _) rfl rfl

theorem excursion_zero : excursion 0 = 0 := by
  erw [← lower_zero, excursion, join_lower, lower_zero]
  rfl

theorem excursion_one : excursion 1 = 0 := by
  erw [← upper_zero, excursion, join_upper]
  rfl

variable (b : Bool)

/-- A real lift of the displacement of angle. -/
def drift (i : Fin 3) : C(I, ℝ) :=
  ⟨fun t ↦ twist i * (excursion t).val / mult b i, by fun_prop⟩

theorem drift_zero (i : Fin 3) : drift b i 0 = 0 := by simp [drift, excursion_zero]
theorem drift_one (i : Fin 3) : drift b i 1 = 0 := by simp [drift, excursion_one]

theorem drift_wrap (i : Fin 3) (t : I) :
    wrap (drift b i t) = step (mult b i) (twist i) (excursion t).val := rfl

theorem back_raised_line (i : Fin 3) (t : I) (x : Turn) :
    (back b).comp (raised b) (line attach attach t ⟨i, x⟩) =
      line attach attach (schedule t) ⟨i, x + wrap (drift b i t)⟩ := by
  rw [ContinuousMap.comp_apply, drift_wrap, schedule, excursion]
  rcases cases_time t with ⟨s, rfl⟩ | ⟨s, rfl⟩ | ⟨s, rfl⟩
  · erw [raised_lower, back_bandAt, rotate_first, join_lower, join_lower]
    simp only [ContinuousMap.const_apply, Set.Icc.coe_zero, step_zero]
  · erw [raised_central, back_circleAt, join_central, join_central]
    rfl
  erw [raised_upper, back_bandAt, rotate_second, join_upper, join_upper]
  rfl

theorem back_raised : (ContinuousMap.id Surface).Homotopic ((back b).comp (raised b)) :=
  Surface.slide schedule (drift b) schedule_zero schedule_one (drift_zero b) (drift_one b)
    (fun _ ↦ rfl) (fun _ ↦ rfl) (back_raised_line b)

theorem raised_incompressible : Incompressible (raised b) :=
  Incompressible.of_comp (Incompressible.id.homotopic (back_raised b))

end Sheets

theorem attaching_incompressible (b : Bool) : Incompressible (attaching b) := by
  erw [← Sheets.projection]
  exact (Incompressible.covering (Sheets.covering b)).comp (Sheets.raised_incompressible b)

end TopologyByExample.CWOctagon
