/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.CubeBoundary
public import TopologyByExample.Theorems.FixedPointSweep.Scale
public import TopologyByExample.Theorems.FixedPointSweep.Blend
import Mathlib.Tactic.Linarith

/-!
# Extension of a compression to the ambient coordinate space

On the working cube use the compression itself. Beyond the boundary
use concentric copies of it, taking the weight back to the midpoint
so that the outer half of the unit cube is undisturbed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

variable {t : Weight}

/-- Radially extended compression. -/
def extend (P : Tiling m) (t : Weight) (x : V m) : V m :=
  scale x • (P.compress (blend t (2 - scale x)) (project x)).val

@[fun_prop] theorem continuous_extend {X : Type*} [TopologicalSpace X]
    {t : X → Weight} {f : X → V m} (ht : Continuous t) (hf : Continuous f) :
    Continuous fun y ↦ P.extend (t y) (f y) := by
  unfold extend
  fun_prop

theorem extend_cube (P : Tiling m) (t : Weight) (hx : x ∈ cube m) :
    P.extend t x = (P.compress t ⟨x, hx⟩).val := by
  have e : project x = ⟨x, hx⟩ := Subtype.ext (project_of_mem hx)
  rw [extend, scale_eq hx, e, blend_end _ (by norm_num), one_smul]

theorem extend_out (P : Tiling m) (t : Weight) (hx : 1 / 2 ≤ ‖x‖) : P.extend t x = x := by
  have h : 2 - scale x ≤ 0 := by linarith [show 4 * ‖x‖ ≤ scale x from le_max_right _ _]
  rw [extend, blend_start _ h, compress_half, project_scale]

theorem scale_extend (P : Tiling m) (t : Weight) (x : V m) :
    scale (P.extend t x) = scale x := by
  by_cases hx : x ∈ cube m
  · rw [extend_cube P t hx, scale_eq (P.compress t ⟨x, hx⟩).property, scale_eq hx]
  suffices 4 * ‖P.extend t x‖ = scale x by
    change max 1 _ = _
    rw [this, max_eq_right (scale_ge _)]
  rw [extend, norm_smul, Real.norm_eq_abs, abs_of_pos (scale_pos x),
    P.compress_boundary _ _ (project_out hx)]
  ring

theorem project_extend (P : Tiling m) (t : Weight) (x : V m) :
    project (P.extend t x) = P.compress (blend t (2 - scale x)) (project x) := by
  apply Subtype.ext
  apply smul_right_injective _ (scale_pos (P.extend t x)).ne'
  dsimp only
  rw [project_scale, scale_extend]
  rfl

theorem extend_inverse (P : Tiling m) (t : Weight) (x : V m) :
    P.extend (flipWeight t) (P.extend t x) = x := by
  rw [extend, scale_extend, project_extend, blend_flip, ← compress_symm,
    Homeomorph.symm_apply_apply, project_scale]

/-- Angular compression on the whole space. -/
def extended (P : Tiling m) (t : Weight) : V m ≃ₜ V m where
  toFun := P.extend t
  invFun := P.extend (flipWeight t)
  left_inv := P.extend_inverse t
  right_inv x := by simpa using P.extend_inverse (flipWeight t) x
  continuous_toFun := continuous_extend continuous_const continuous_id
  continuous_invFun := continuous_extend continuous_const continuous_id

@[simp] theorem extend_half (P : Tiling m) (x : V m) : P.extend half x = x := by
  have he (s : ℝ) : blend half s = half := by
    ext
    simp only [blend, half]
    ring
  rw [extend, he, compress_half, project_scale]

theorem extend_dist {δ : ℝ} (hδ : 0 < δ) (hp : P.Fine δ) (t : Weight) (x : V m) :
    dist (P.extend t x) x < 2 * δ := by
  rcases le_or_gt (1 / 2 : ℝ) ‖x‖ with h | h
  · rw [extend_out _ _ h, dist_self]
    positivity
  have hs : scale x ≤ 2 := max_le (by norm_num) (by linarith)
  let s := blend t (2 - scale x)
  calc
    _ = dist (scale x • (P.compress s (project x)).val) (scale x • (project x).val) := by
      rw [project_scale]; rfl
    _ = scale x * dist (P.compress s (project x)).val (project x).val := by
      rw [dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos (scale_pos x),
        dist_eq_norm]
    _ < _ := mul_lt_mul' hs (compress_distance hp s _) (dist_nonneg) (by norm_num)

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
