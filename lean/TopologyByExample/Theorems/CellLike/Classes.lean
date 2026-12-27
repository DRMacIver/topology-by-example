/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.AcyclicModels

/-!
# Exactness of inhomogeneous cochains

Representatives of completed cohomology determine cochains up to an
ordinary coboundary. We prove the assertion degree by degree and assemble
the primitives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {a b : Co X}

/-- Projection to a single degree preserves cocycles. -/
theorem cycle_part (ha : d a = 0) (n : ℕ) : d (part n a) = 0 := by
  rw [← part_d, ha, map_zero]

theorem rep_exact (ha : d a = 0) : ∃ c, rep a = a + d c := by
  choose t ht using fun n ↦ rep_pure_cycle (cycle_part ha n) (pure_part n a)
  refine ⟨fun x ↦ t (x.dim + 1) x, ?_⟩
  funext x
  rw [← part_here (rep a) x, part_rep, ht, Pi.add_apply, part_here, Pi.add_apply]
  apply congrArg (_ + ·)
  exact d_eq_on x fun y hy ↦ by rw [hy]

theorem cl_exact (ha : d a = 0) : ∃ c, (cl a).val = a + d c := by
  rw [cl_val ha]
  exact rep_exact ha

theorem cl_eq_zero_iff (ha : d a = 0) : cl a = 0 ↔ ∃ c, a = d c := by
  refine ⟨fun h ↦ ?_, cl_zero_of_exact⟩
  obtain ⟨c, hc⟩ := cl_exact ha
  rw [h, Submodule.coe_zero] at hc
  exact ⟨c, eq_of_sum_zero hc.symm⟩

theorem cl_eq_iff (ha : d a = 0) (hb : d b = 0) :
    cl a = cl b ↔ ∃ c, a = b + d c := by
  constructor
  · intro h
    obtain ⟨c, hc⟩ := (cl_eq_zero_iff (a := a + b) (by rw [map_add, ha, hb, add_zero])).mp
      (by rw [map_add, h, twice_zero])
    exact ⟨c, by rw [← hc, add_comm a, cancel_left]⟩
  · rintro ⟨c, rfl⟩
    rw [map_add, cl_d, add_zero]

theorem part_cl_val (a : Co X) (n : ℕ) : part n (cl a).val = (cl (part n a)).val := by
  change part n (rep (rep a)) = rep (rep (part n a))
  rw [part_rep, part_rep]

/-- Projection of a cohomology class to a single degree. -/
def grade (n : ℕ) : H X →ₗ[F] H X :=
  cl.comp ((part n).comp (fixed X).subtype)

theorem grade_def (n : ℕ) (x : H X) : grade n x = cl (part n x.val) := rfl

theorem grade_val (n : ℕ) (x : H X) : (grade n x).val = part n x.val := by
  rw [grade_def, ← part_cl_val, x.cl_val_eq]

theorem grade_cl (n : ℕ) (a : Co X) : grade n (cl a) = cl (part n a) := by
  apply Subtype.ext
  rw [grade_val, part_cl_val]

theorem grade_act {Y : SSet.{0}} (n : ℕ) (f : X ⟶ Y) (x : H Y) :
    grade n (act f x) = act f (grade n x) := by
  rw [act_def, grade_cl, part_pull, act_def, grade_val]

theorem grade_ext {x y : H X} (h : ∀ n, grade n x = grade n y) : x = y := by
  apply Subtype.ext
  funext t
  rw [← part_here x.val t, ← part_here y.val t, ← grade_val, ← grade_val, h]

end TopologyByExample.CellLike
