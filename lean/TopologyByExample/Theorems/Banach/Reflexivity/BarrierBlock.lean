/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Algebra.Group.TypeTags.Hom

/-!
# Finite supremum blocks in a branching sum

Splitting off the last coordinate of a finite sup product allows one
to pass to any child of a node in an ℓ² sum. The earlier initial-segment
vectors are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Banach.SequenceTest

/-- The finite-dimensional space with the supremum norm. -/
abbrev Block (n : ℕ) := Fin n → ℝ

/-- An initial segment of height c. -/
def stepVector (c : ℝ) (n i : ℕ) : Block n := fun j ↦ if j.val ≤ i then c else 0

variable {n : ℕ}

/-- Splitting off the last coordinate preserves the sup norm. -/
theorem norm_block_succ (x : Block (n + 1)) :
    ‖x‖ = max ‖fun i : Fin n ↦ x i.castSucc‖ ‖x (Fin.last n)‖ := by
  refine le_antisymm ((pi_norm_le_iff_of_nonneg (by positivity)).mpr ?_)
    (max_le ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
      fun i ↦ norm_le_pi_norm x i.castSucc) (norm_le_pi_norm x _))
  intro i
  refine Fin.lastCases ?_ (fun j ↦ ?_) i
  · exact le_max_right _ _
  · exact (norm_le_pi_norm (fun j : Fin n ↦ x j.castSucc) j).trans (le_max_left _ _)

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]

/-- Insert a new coordinate at the end of the prefix. -/
def advance (n : ℕ) (F : Type*) [NormedAddCommGroup F] :
    Block (n + 1) →+ Block n × (ℝ × F) where
  toFun x := (fun i ↦ x i.castSucc, x (Fin.last n), 0)
  map_zero' := rfl
  map_add' _ _ := Prod.ext rfl (Prod.ext rfl (zero_add _).symm)

/-- The new prefix embeds isometrically. -/
theorem norm_advance {F : Type*} [NormedAddCommGroup F] (x : Block (n + 1)) :
    ‖advance n F x‖ = ‖x‖ := by
  rw [norm_block_succ x]
  change max _ (max _ ‖(0 : F)‖) = _
  rw [norm_zero, max_eq_left (norm_nonneg _)]
  rfl

/-- Previously chosen vectors keep all their coordinates and have zero new entry. -/
theorem advance_stepVector {F : Type*} [NormedAddCommGroup F] (c : ℝ) {i : ℕ} (hi : i < n) :
    advance n F (stepVector c (n + 1) i) = (stepVector c n i, 0) := by
  exact Prod.ext rfl (Prod.ext (ite_eq_right hi.not_ge) rfl)

/-- Use the single-coordinate embedding of a chosen child in the sum. -/
def branch [DecidableEq ι] (n : ℕ) (E : ι → Type*) [∀ i, NormedAddCommGroup (E i)] (i : ι) :
    Block (n + 1) × E i →+ Block n × (ℝ × lp E 2) where
  toFun p := (fun j ↦ p.1 j.castSucc, p.1 (Fin.last n), lp.single 2 i p.2)
  map_zero' := Prod.ext rfl (Prod.ext rfl (map_zero (lp.singleAddMonoidHom 2 i)))
  map_add' _ _ := Prod.ext rfl (Prod.ext rfl (map_add (lp.singleAddMonoidHom 2 i) _ _))

variable [DecidableEq ι]

/-- The whole next block and the chosen child fit isometrically. -/
theorem norm_branch {i : ι} (p : Block (n + 1) × E i) : ‖branch n E i p‖ = ‖p‖ := by
  change max ‖fun j : Fin n ↦ p.1 j.castSucc‖
    (max ‖p.1 (Fin.last n)‖ ‖lp.single (E := E) 2 i p.2‖) = max ‖p.1‖ ‖p.2‖
  rw [lp.norm_single (by norm_num), norm_block_succ p.1, max_assoc]

/-- At zero in the child, the branch embedding is the prefix embedding. -/
theorem branch_zero (i : ι) (x : Block (n + 1)) :
    branch n E i (x, 0) = advance n _ x :=
  Prod.ext rfl (Prod.ext rfl (map_zero (lp.singleAddMonoidHom 2 i)))

end TopologyByExample.Banach.SequenceTest
