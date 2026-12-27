/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Weights
public import Mathlib.Analysis.InnerProductSpace.JointEigenspace

/-!
# The adjoint representation with its trace pairing

The Frobenius pairing makes the commuting family of commutators with
the Hermitian subspace symmetric. Its simultaneous eigenspaces span the
complexified Lie algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- The trace pairing inducing the Frobenius norm. -/
@[instance_reducible]
def tracePair : InnerProductSpace ℂ (Mat ι) where
  inner X Y := (Xᴴ * Y).trace
  norm_sq_eq_re_inner X := by
    change ‖X‖ ^ 2 = (Xᴴ * X).trace.re
    rw [trace_mul_comm]
    exact (realTrace_norm X).symm
  conj_inner_symm X Y := by
    change star (Yᴴ * X).trace = (Xᴴ * Y).trace
    rw [← trace_conjTranspose, conjTranspose_mul, conjTranspose_conjTranspose]
  add_left X Y Z := by rw [conjTranspose_add, add_mul, trace_add]
  smul_left X Y z := by
    rw [conjTranspose_smul, smul_mul_assoc, trace_smul, smul_eq_mul]
    rfl

attribute [local instance] tracePair

namespace Cartan

variable {S : Closed ι} (T : Cartan S)

/-- The adjoint operator of a Cartan element on the complex span. -/
def ad (A : T.space) : Module.End ℂ S.cx where
  toFun E := ⟨⁅A.val, E.val⁆, S.cx_bracket (T.mem A) E.property⟩
  map_add' E F := Subtype.ext (lie_add A.val E.val F.val)
  map_smul' z E := Subtype.ext (lie_smul z A.val E.val)

theorem ad_apply (A : T.space) (E : S.cx) : (T.ad A E).val = ⁅A.val, E.val⁆ := rfl

theorem symmetric (A : T.space) : (T.ad A).IsSymmetric := by
  intro E F
  change ((⁅A.val, E.val⁆ : Mat ι)ᴴ * F.val).trace =
    (E.valᴴ * (⁅A.val, F.val⁆ : Mat ι)).trace
  rw [adj_bracket, (T.herm A).eq, Ring.lie_def, Ring.lie_def,
    sub_mul, mul_sub, trace_sub, trace_sub, mul_assoc, mul_assoc A.val,
    trace_mul_comm A.val, mul_assoc]

theorem ad_commute (A B : T.space) : Commute (T.ad A) (T.ad B) := by
  apply LinearMap.ext
  intro E
  apply Subtype.ext
  change ⁅A.val,⁅B.val, E.val⁆⁆ = ⁅B.val,⁅A.val, E.val⁆⁆
  rw [leibniz_lie, T.bracket_zero, zero_lie, zero_add]

/-- A joint eigenspace for the family of adjoint operators. -/
def joint (χ : T.space → ℂ) : Submodule ℂ S.cx :=
  ⨅ A, Module.End.eigenspace (T.ad A) (χ A)

theorem joint_top : ⨆ χ, T.joint χ = ⊤ :=
  LinearMap.IsSymmetric.iSup_iInf_eq_top_of_commute (T := T.ad) T.symmetric
    (fun i j _ ↦ T.ad_commute i j)

end Cartan

end TopologyByExample.MaltsevCompact.Lie
