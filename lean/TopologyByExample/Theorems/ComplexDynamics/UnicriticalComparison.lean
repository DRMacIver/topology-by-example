/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.UnicriticalRigidity

/-!
# Comparison of dynamical and parameter planes

Constant parameters and constant starting points give two families
to which polynomial rigidity applies. In the second case remove the
initial point of the orbit to get a monic linear mark.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Polynomial

namespace TopologyByExample.Unicritical

/-- The parameter set for a fixed starting point in degree `d`. -/
def markedLocus (d : ℕ) (z : ℂ) : Set ℂ :=
  {c | z ∈ boundedOrbitSet (fun w ↦ w ^ d + c)}

/-- The filled Julia set of a unicritical polynomial. -/
noncomputable def filledSet (d : ℕ) (c : ℂ) : Set ℂ := boundedOrbitSet (fun w ↦ w ^ d + c)

variable {d : ℕ} {c b z w : ℂ}

/-- After one step the marked orbit begins at a monic linear polynomial. -/
theorem markedLocus_eq (d : ℕ) (z : ℂ) :
    markedLocus d z = polynomialLocus d X (X + C (z ^ d)) := by
  ext c
  simp only [markedLocus, polynomialLocus, mem_ofPred_eq, eval_X, eval_add, eval_C]
  rw [add_comm c]
  exact map_mem_boundedOrbitSet_iff.symm

/-- The dynamical locus has constant parameter and identity mark. -/
theorem filledSet_eq (d : ℕ) (c : ℂ) :
    filledSet d c = polynomialLocus d (C c) (X + C 0) := by
  ext z
  simp only [filledSet, polynomialLocus, mem_ofPred_eq, eval_C, eval_add, eval_X, add_zero]

/-- The fixed mark gives monic growth, irrespective of its size. -/
theorem growth_marked (hd : 1 < d) (z : ℂ) : HasMonicGrowth d X (X + C (z ^ d)) :=
  HasMonicGrowth.affine hd natDegree_X.le _

/-- Monic growth in the dynamical plane. -/
theorem growth_filled (hd : 1 < d) (c : ℂ) : HasMonicGrowth d (C c) (X + C 0) :=
  HasMonicGrowth.affine hd (by simp) _

/-- Inclusion of marked parameter sets determines the d-th power of the mark. -/
theorem markedLocus_subset_iff (hd : 1 < d) :
    markedLocus d z ⊆ markedLocus d w ↔ z ^ d = w ^ d := by
  rw [markedLocus_eq, markedLocus_eq,
    (growth_marked hd z).subset_iff (growth_marked hd w) (by simp only [natDegree_add_C])]
  simp only [true_and, add_right_inj, C_inj]

/-- Testing only boundary parameters gives the same criterion. -/
theorem frontier_markedLocus_subset_iff (hd : 1 < d) :
    frontier (markedLocus d z) ⊆ markedLocus d w ↔ z ^ d = w ^ d := by
  rw [markedLocus_eq, markedLocus_eq,
    (growth_marked hd z).frontier_subset_iff (growth_marked hd w) (by simp only [natDegree_add_C])]
  simp only [true_and, add_right_inj, C_inj]

/-- Inclusion of filled Julia sets forces equality of the parameters. -/
theorem filledSet_subset_iff (hd : 1 < d) :
    filledSet d c ⊆ filledSet d b ↔ c = b := by
  rw [filledSet_eq, filledSet_eq,
    (growth_filled hd c).subset_iff (growth_filled hd b) (by simp)]
  simp

/-- If one Julia set lies in another filled set, the parameters coincide. -/
theorem frontier_filledSet_subset_iff (hd : 1 < d) :
    frontier (filledSet d c) ⊆ filledSet d b ↔ c = b := by
  rw [filledSet_eq, filledSet_eq,
    (growth_filled hd c).frontier_subset_iff (growth_filled hd b) (by simp)]
  simp

/-- Every marked parameter boundary escapes any fixed filled Julia set. -/
theorem frontier_markedLocus_not_subset_filledSet (hd : 1 < d) (z c : ℂ) :
    ¬frontier (markedLocus d z) ⊆ filledSet d c := by
  rw [filledSet_eq, markedLocus_eq,
    (growth_marked hd z).frontier_subset_iff (growth_filled hd c) (by simp only [natDegree_add_C])]
  exact fun h ↦ X_ne_C c h.1

/-- Every Julia set has a point outside each marked parameter locus. -/
theorem frontier_filledSet_not_subset_markedLocus (hd : 1 < d) (c z : ℂ) :
    ¬frontier (filledSet d c) ⊆ markedLocus d z := by
  rw [filledSet_eq, markedLocus_eq,
    (growth_filled hd c).frontier_subset_iff (growth_marked hd z) (by simp only [natDegree_add_C])]
  exact fun h ↦ X_ne_C c h.1.symm

end TopologyByExample.Unicritical
