/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Assignment

/-!
# Relations preserved by the chain assignment

For each matrix the possible second arguments form a linear subspace.
The matrices for which this is the whole algebra form a star-stable
Lie subalgebra by the Jacobi identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace AChain

variable {m : ℕ} (R : AChain m ι)

/-- The bracket between X and Y is respected by the assignment. -/
def Respects (X Y : Mat (Fin (m + 1))) : Prop :=
  R.assign ⁅X, Y⁆ = ⁅R.assign X, R.assign Y⁆

/-- All second arguments giving a preserved bracket. -/
def partners (X : Mat (Fin (m + 1))) : Submodule ℂ (Mat (Fin (m + 1))) where
  carrier := {Y | R.Respects X Y}
  zero_mem' := by simp [Respects]
  add_mem' := by
    intro Y Z h k
    change R.Respects X Y at h
    change R.Respects X Z at k
    change R.Respects X (Y + Z)
    unfold Respects at *
    rw [lie_add, map_add, map_add, lie_add, h, k]
  smul_mem' := by
    intro z Y h
    change R.Respects X Y at h
    change R.Respects X (z • Y)
    unfold Respects at *
    rw [lie_smul, map_smul, map_smul, lie_smul, h]

/-- All first arguments whose brackets are always preserved. -/
def good : Submodule ℂ (Mat (Fin (m + 1))) where
  carrier := {X | ∀ Y, R.Respects X Y}
  zero_mem' := by simp [Respects]
  add_mem' := by
    intro X Y h k Z
    change ∀ V, R.Respects X V at h
    change ∀ V, R.Respects Y V at k
    unfold Respects at h k ⊢
    rw [add_lie, map_add, map_add, add_lie, h, k]
  smul_mem' := by
    intro z X h Z
    change ∀ V, R.Respects X V at h
    unfold Respects at h ⊢
    rw [smul_lie, map_smul, map_smul, smul_lie, h]

variable {R} {X Y : Mat (Fin (m + 1))}

theorem Respects.symm (h : R.Respects X Y) : R.Respects Y X := by
  unfold Respects at *
  rw [← lie_skew, map_neg, h, lie_skew]

theorem Respects.adj (h : R.Respects X Y) : R.Respects Yᴴ Xᴴ := by
  unfold Respects at *
  rw [← adj_bracket, R.assign_adj, R.assign_adj, R.assign_adj, h, adj_bracket]

theorem good_adj (h : X ∈ R.good) : Xᴴ ∈ R.good := by
  intro Y
  have he : R.Respects X Yᴴ := h Yᴴ
  simpa only [conjTranspose_conjTranspose] using he.adj.symm

theorem good_bracket (h : X ∈ R.good) (k : Y ∈ R.good) : ⁅X, Y⁆ ∈ R.good := by
  change ∀ Z, R.Respects X Z at h
  change ∀ Z, R.Respects Y Z at k
  intro Z
  unfold Respects at h k ⊢
  rw [lie_lie, map_sub, h, h, k, k, h, lie_lie]

theorem good_one (R : AChain m ι) : 1 ∈ R.good := by
  intro Y
  unfold Respects
  rw [Ring.lie_def, one_mul, mul_one, sub_self, map_zero, R.assign_one, zero_lie]

end AChain

end TopologyByExample.MaltsevCompact.Lie
