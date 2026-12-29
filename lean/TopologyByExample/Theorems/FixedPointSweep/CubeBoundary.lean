/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Compression
import Mathlib.Tactic.Linarith

/-!
# The compression preserves the boundary of the cube

If a strict convex combination attains an extremal coordinate then
both of its summands attain it. Exchanging weights therefore keeps
each boundary point on the same outer face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {x z : V m}

private theorem extreme {t a b : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1)
    (ha : a ≤ 1 / 4) (hb : b ≤ 1 / 4)
    (h : (1 - t) * a + t * b = 1 / 4) : t * a + (1 - t) * b = 1 / 4 := by
  have h₁ : a = 1 / 4 := ha.eq_or_lt.resolve_right fun hl ↦ by
    linarith [mul_pos (sub_pos.mpr ht.2) (sub_pos.mpr hl),
      mul_nonneg ht.1.le (sub_nonneg.mpr hb)]
  have h₂ : b = 1 / 4 := hb.eq_or_lt.resolve_right fun hl ↦ by
    rw [h₁] at h
    linarith [mul_pos ht.1 (sub_pos.mpr hl)]
  rw [h₁, h₂]
  ring

theorem boundary_flip {t : Weight} (hx : x ∈ cube m) (hz : z ∈ cube m)
    (h : ‖mix (1 - t.val) x z‖ = 1 / 4) :
    1 / 4 ≤ ‖mix t.val x z‖ := by
  have hn : ¬‖mix (1 - t.val) x z‖ < 1 / 4 := h.not_lt
  rw [pi_norm_lt_iff (by norm_num : (0 : ℝ) < 1 / 4)] at hn
  push Not at hn
  obtain ⟨i, hi⟩ := hn
  refine le_trans ?_ (norm_le_pi_norm _ i)
  rw [mix_flip, mix_apply, Real.norm_eq_abs, le_abs] at hi
  rw [mix_apply, Real.norm_eq_abs, le_abs]
  obtain ⟨a,b⟩ := mem_cube.mp hx i
  obtain ⟨c,d⟩ := mem_cube.mp hz i
  have ht := t.property
  rcases hi with hi | hi
  · left
    have h₁ := mul_nonneg (sub_nonneg.mpr ht.2.le) (sub_nonneg.mpr b)
    have h₂ := mul_nonneg ht.1.le (sub_nonneg.mpr d)
    exact (extreme ht b d (by linarith)).ge
  · right
    have h₁ := mul_nonneg (sub_nonneg.mpr ht.2.le) (sub_nonneg.mpr a)
    have h₂ := mul_nonneg ht.1.le (sub_nonneg.mpr c)
    have he := extreme ht (a := -x i) (b := -z i) (by linarith) (by linarith)
      (by linarith)
    linarith

theorem Tiling.compress_boundary (P : Tiling m) (t : Weight) (y : cube m)
    (hy : ‖y.val‖ = 1 / 4) : ‖(P.compress t y).val‖ = 1 / 4 := by
  apply le_antisymm (P.compress t y).property
  obtain ⟨x, z, h, he, he'⟩ := P.compress_pair t y
  obtain ⟨_, _, hf, hx, _⟩ := Tiling.incidence_core h
  rw [he] at hy
  rw [he']
  exact boundary_flip (t := t) (P.bound hf.fst hx) (P.bound hf.last hf.mem) hy

end TopologyByExample.FixedPointIndex.Sweep
