/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumParameters
import all TopologyByExample.Spaces.CWDihedralCells

/-!
# Cell decompositions with a marked vertex

For building a connected sum we need a finite decomposition of each
lower skeleton with a specified point as a vertex. A function naming
the cell containing each point lets us verify the disjointness and
boundary conditions separately on the two ends and the cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds

/-- Characteristic disks for the cells of a decomposition of a space. -/
structure Decomposition (X ι : Type) [TopologicalSpace X] where
  /-- Dimension of each cell. -/
  dim : ι → ℕ
  /-- Cell containing the given point. -/
  label : X → ι
  /-- The characteristic maps, extended arbitrarily off the disk. -/
  param : (i : ι) → (Fin (dim i) → ℝ) → X
  /-- The characteristic maps are continuous on the closed disks. -/
  cont : ∀ i, ContinuousOn (param i) (closedBall 0 1)
  /-- Each open cell is parametrized injectively. -/
  inj : ∀ i, InjOn (param i) (ball 0 1)
  /-- The disk interiors cover the space. -/
  onto : ∀ x, ∃ i v, v ∈ ball 0 1 ∧ param i v = x
  /-- A point in an open cell is labeled with that cell. -/
  interior : ∀ i v, v ∈ ball 0 1 → label (param i v) = i
  /-- A boundary point lies in a lower-dimensional cell. -/
  lower : ∀ i v, v ∈ sphere 0 1 → dim (label (param i v)) < dim i

namespace Decomposition

variable {X ι : Type} [TopologicalSpace X]

/-- With finitely many cells, the disk data gives a CW complex in the
original topology. -/
theorem cw [T2Space X] [Finite ι] (c : Decomposition X ι) : CWComplexSpace X := by
  refine ⟨inferInstance, ⟨CWDihedral.assemble c.dim c.param c.cont c.inj ?_ c.onto ?_⟩⟩
  · intro i j v w hv hw he
    exact (c.interior i v hv).symm.trans ((congrArg c.label he).trans (c.interior j w hw))
  · intro i j v w hv hw he
    have h := c.lower i v hv
    rw [he, c.interior j w hw] at h
    exact h

theorem empty_boundary {v : Fin 0 → ℝ} (hv : v ∈ sphere 0 1) : False := by
  rw [Subsingleton.elim v 0, mem_sphere, dist_self] at hv
  exact zero_ne_one hv

/-- A single vertex together with its complementary open cell. -/
def ofSphere {m : ℕ} (hm : 0 < m) {p : X} (c : SphereCell m p) : Decomposition X Bool := by
  classical
  let dim : Bool → ℕ
    | false => 0
    | true => m
  let f : (i : Bool) → (Fin (dim i) → ℝ) → X
    | false => fun _ ↦ p
    | true => c.param
  refine ⟨dim, fun x ↦ if x = p then false else true, f, ?_, ?_, ?_, ?_, ?_⟩
  · rintro (_ | _)
    · exact continuousOn_const
    · exact c.cont
  · rintro (_ | _)
    · exact fun _ _ _ _ _ ↦ Subsingleton.elim _ _
    · exact c.bij.injOn
  · intro x
    by_cases hx : x = p
    · exact ⟨false, 0, mem_ball_self zero_lt_one, hx.symm⟩
    obtain ⟨v, hv, he⟩ := c.bij.surjOn hx
    exact ⟨true, v, hv, he⟩
  · rintro (_ | _) v hv
    · exact ite_eq_left rfl
    · exact ite_eq_right (show c.param v ≠ p from c.bij.mapsTo hv)
  · rintro (_ | _) v hv
    · exact (empty_boundary hv).elim
    · change dim (if c.param v = p then false else true) < m
      rw [ite_eq_left (c.bdry hv)]
      exact hm

theorem ofSphere_vertex {m : ℕ} (hm : 0 < m) {p : X} (c : SphereCell m p) :
    (ofSphere hm c).dim ((ofSphere hm c).label p) = 0 := by
  simp [ofSphere]

theorem ofSphere_bound {m : ℕ} (hm : 0 < m) {p : X} (c : SphereCell m p) (i : Bool) :
    (ofSphere hm c).dim i ≤ m := by
  cases i
  · exact Nat.zero_le m
  · exact le_rfl

end Decomposition

end TopologyByExample.CWConnectedSum
