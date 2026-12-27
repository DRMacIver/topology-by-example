/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FaceLast
import Mathlib.Tactic.Linarith

/-!
# Mesh decay under one barycentric subdivision

For nested faces the barycentres have a common vertex
with weight at least the reciprocal of the rank bound.
This gives a uniform contraction factor for the mesh.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- A mesh contraction factor valid for every complex
of the given rank. -/
def rate (n : ℕ) : ℝ := 1 - 1 / (n : ℝ) * (1 / n)

theorem rate_nonneg {n : ℕ} (h : 0 < n) : 0 ≤ rate n := by
  have hn : (1 : ℝ) ≤ n := by exact_mod_cast h
  have hp : 0 < (n : ℝ) := lt_of_lt_of_le zero_lt_one hn
  have hl := (one_div_le_one_div_of_le zero_lt_one hn)
  rw [div_one] at hl
  apply sub_nonneg.mpr
  exact (mul_le_mul_of_nonneg_left hl (one_div_nonneg.mpr hp.le)).trans
    (by rwa [mul_one])

theorem rate_lt {n : ℕ} (h : 0 < n) : rate n < 1 := by
  have hp : 0 < (n : ℝ) := by exact_mod_cast h
  exact sub_lt_self _ (mul_pos (one_div_pos.mpr hp) (one_div_pos.mpr hp))

theorem Mesh.subdivide {f : Poly P → Poly Q} {d : ℝ} (h : Mesh f d) (hf : Bary f)
    (hd : 0 ≤ d) {n : ℕ} (hn : Rank P n) :
    Mesh (f ∘ Realization.subdivision P) (rate n * d) := by
  intro A B e
  obtain ⟨i, hi⟩ := vset_nonempty A
  refine (h.improve hf (common_center e) i (center_pos.mpr hi)).trans ?_
  refine mul_le_mul_of_nonneg_right (sub_le_sub_left ?_ 1) hd
  exact mul_le_mul (center_lower hn hi) (center_lower hn (vset_le.mpr e hi))
    (by positivity) ((center A).weight_nonneg i)

end Poly

end TopologyByExample.CellLike
