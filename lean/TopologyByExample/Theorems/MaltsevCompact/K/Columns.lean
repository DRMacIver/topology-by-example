/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.DiskBundle
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.LinearAlgebra.Matrix.ToLin

/-!
# Continuous orthonormal columns as split families

The matrix of a continuous orthonormal frame has the conjugate transpose
as a continuous splitting. Its complementary kernel is exactly the vectors
orthogonal to all of the columns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open Matrix

variable {G : Type} [Group G] {X Y Z : Base G}

/-- An equivariant family of orthonormal j-frames in n-space. -/
structure Columns (X : Base G) (χ : G →* Circle) (j n : ℕ) where
  /-- Ordered columns. -/
  u : X → Fin j → Vec n
  cont : ∀ i, Continuous (fun x ↦ u x i)
  equiv : ∀ g x i, u (X.act g x) i = (χ g : ℂ) • u x i
  gram : ∀ x i k, star (u x i) ⬝ᵥ u x k = if i = k then 1 else 0

namespace Columns

variable {χ : G →* Circle} {j n : ℕ} (C : Columns X χ j n)

/-- The unique empty family on any base. -/
def empty (X : Base G) (χ : G →* Circle) (n : ℕ) : Columns X χ 0 n where
  u _ := Fin.elim0
  cont i := Fin.elim0 i
  equiv _ _ i := Fin.elim0 i
  gram _ i := Fin.elim0 i

/-- The matrix with the given columns. -/
def mat (x : X) : Matrix (Fin n) (Fin j) ℂ := Matrix.of fun i k ↦ C.u x k i

theorem continuous_mat : Continuous C.mat :=
  continuous_matrix fun i k ↦ (continuous_apply i).comp (C.cont k)

theorem mat_equiv (g : G) (x : X) : C.mat (X.act g x) = (χ g : ℂ) • C.mat x :=
  Matrix.ext fun _ k ↦ congrFun (C.equiv g x k) _

theorem orthogonal (x : X) : (C.mat x)ᴴ * C.mat x = 1 := by
  ext i k
  rw [Matrix.one_apply]
  exact C.gram x i k

/-- Regard orthonormal columns as a continuously split family. -/
def frame : Frame X χ j n where
  i x := (C.mat x).mulVecLin
  p x := (C.mat x)ᴴ.mulVecLin
  cont_i := (C.continuous_mat.comp continuous_fst).matrix_mulVec continuous_snd
  cont_p := (C.continuous_mat.matrix_conjTranspose.comp continuous_fst).matrix_mulVec continuous_snd
  split x w := by
    change (C.mat x)ᴴ *ᵥ (C.mat x *ᵥ w) = w
    rw [mulVec_mulVec, C.orthogonal, one_mulVec]
  equiv_i g x w := by
    change C.mat (X.act g x) *ᵥ w = (χ g : ℂ) • C.mat x *ᵥ w
    rw [C.mat_equiv, smul_mulVec]
  equiv_p g x v := by
    change (C.mat (X.act g x))ᴴ *ᵥ ((χ g : ℂ) • v) = (C.mat x)ᴴ *ᵥ v
    have hc : star (χ g : ℂ) * (χ g : ℂ) = 1 := by
      rw [Complex.star_def, Complex.conj_mul', Circle.norm_coe]
      simp
    rw [C.mat_equiv, conjTranspose_smul, smul_mulVec, mulVec_smul, smul_smul,
      hc, one_smul]

theorem perpendicular {x : X} {v : Vec n} (h : C.frame.p x v = 0) (i : Fin j) :
    star (C.u x i) ⬝ᵥ v = 0 := congrFun h i

end Columns

end TopologyByExample.MaltsevCompact.K
