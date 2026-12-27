/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Refinement
import Mathlib.Tactic.Linarith

/-!
# Arbitrarily small closed stars after subdivision

The common rank bound allows iteration with a fixed contraction
factor. The resulting triangulation retains a last-vertex
approximation preserving the obstruction to a small-dimensional
cover.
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

namespace Refinement

theorem iterate {n : ℕ} (hn : 0 < n) (h : Rank P n) (k : ℕ) :
    ∃ (Q : Type) (_ : PartialOrder Q) (_ : Fintype Q) (D : Refinement Q P),
      Rank Q n ∧ Mesh D.homeo (rate n ^ k * 2) := by
  induction k with
  | zero =>
    refine ⟨P, inferInstance, inferInstance, same P, h, ?_⟩
    rw [pow_zero, one_mul]
    exact Mesh.two _
  | succ k ih =>
    obtain ⟨Q, _, _, D, hr, hd⟩ := ih
    refine ⟨Faces Q, inferInstance, inferInstance, (once Q).trans D, hr.faces, ?_⟩
    rw [pow_succ', mul_assoc]
    exact hd.subdivide D.bary (mul_nonneg (pow_nonneg (rate_nonneg hn) _) (by norm_num)) hr

theorem fine (P : Type) [PartialOrder P] [Fintype P] [Nonempty P]
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (Q : Type) (_ : PartialOrder Q) (_ : Fintype Q) (D : Refinement Q P),
      ∀ p : Q, ∀ x ∈ star p, ∀ y ∈ star p, gap (D.homeo x) (D.homeo y) < ε := by
  have hn : 0 < Fintype.card P := Fintype.card_pos
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 4 by linarith) (rate_lt hn)
  obtain ⟨Q, _, _, D, _, hd⟩ := iterate hn (rank_card P) k
  refine ⟨Q, inferInstance, inferInstance, D, ?_⟩
  intro p x hx y hy
  exact (hd.same_star D.bary hx hy).trans_lt (by linarith)

end Refinement

end Poly

end TopologyByExample.CellLike
