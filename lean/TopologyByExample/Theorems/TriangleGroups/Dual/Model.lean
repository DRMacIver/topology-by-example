/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Columns
public import TopologyByExample.Theorems.TriangleGroups.Dual.Comparison

/-!
# The orbit-chain presentation for a pair of triangle groups

The product resolution carries free actions in each dimension.
Identify cycles, boundaries and the corresponding integral homology
of an aspherical space with the acting group as fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Diagram

open Product CWComplexes CWComplexes.CyclicChains

variable {t u : Signature} {G : Type} [Group G] (R : Diagram t u G)

/-- Cells after passing to orbits. -/
abbrev QuotientCells (n : ℕ) :=
  letI := R.act n
  Orbits G (Cells t u n)

/-- The map to chains downstairs. -/
def projectCells (n) : Ch (Cells t u n) →ₗ[ℤ] Ch (R.QuotientCells n) :=
  letI := R.act n
  descend G

/-- Chains representing cycles downstairs. -/
abbrev Cycles (n) :=
  letI : ∀ n, MulAction G (Cells t u n) := R.act
  OrbitCycles G (Cells t u) (boundary t u) n

theorem project_zero (n) (z) : R.projectCells n z = 0 ↔ ∀ x, R.read n z x = 0 := by
  let _ := R.act n
  exact descend_eq_zero G z

theorem project_eq (n) (z w) :
    R.projectCells n z = R.projectCells n w ↔ ∀ x, R.read n z x = R.read n w x := by
  let _ := R.act n
  rw [← sub_eq_zero, ← map_sub, project_zero]
  simp only [read, coeff, map_sub, Finsupp.sub_apply, sub_eq_zero]

theorem project_kernel (n) (z) : R.projectCells n z = 0 ↔
    letI := R.act n
    z ∈ rels (⊤ : Subgroup G) (Cells t u n) := by
  let _ := R.act n
  exact descend_kernel z

theorem cycle_iff (n) (z) :
    z ∈ R.Cycles n ↔ R.projectCells n (boundary t u n z) = 0 :=
  (R.project_kernel _ _).symm

theorem translate_boundary (n) (g : G) (z) :
    letI : ∀ n, MulAction G (Cells t u n) := R.act
    boundary t u n (translate g z) = translate g (boundary t u n z) := by
  let _ : ∀ n, MulAction G (Cells t u n) := R.act
  rw [translate_eq_push, translate_eq_push]
  exact equivariant _ _ _ _

theorem project_boundary (n) {z w} (h : R.projectCells (n + 1) z = R.projectCells (n + 1) w) :
    R.projectCells n (boundary t u n z) = R.projectCells n (boundary t u n w) := by
  let _ : ∀ n, MulAction G (Cells t u n) := R.act
  rw [← sub_eq_zero, ← map_sub, project_kernel] at h
  rw [← sub_eq_zero, ← map_sub, ← map_sub, project_kernel]
  exact map_rels _ (R.translate_boundary n) h

variable [Infinite t.W] [Infinite u.W] {X : Type} [TopologicalSpace X]
  [PathConnectedSpace X] [AsphericalSpace X]

/-- The presentation of all positive-degree homology groups. -/
theorem presentation (x : X) (iso : G ≃* FundamentalGroup X x) (n : ℕ) :
    ∃ q : R.Cycles n →ₗ[ℤ] SingularHomology ℤ X (n + 1),
      Function.Surjective q ∧ ∀ z, q z = 0 ↔
        ∃ y, R.projectCells (n + 1) z.val =
          R.projectCells (n + 1) (boundary t u (n + 1) y) := by
  let _ : ∀ n, MulAction G (Cells t u n) := R.act
  have : ∀ n, IsCancelSMul G (Cells t u n) := R.free_action
  refine from_resolution x iso (Cells t u) (boundary t u) (boundary_squared t u)
    R.translate_boundary ?_ (boundary_exact t u) (origin t, origin u) n
  rw [augmentation_eq]
  exact boundary_zero t u

end TopologyByExample.TriangleGroups.Dual.Diagram
