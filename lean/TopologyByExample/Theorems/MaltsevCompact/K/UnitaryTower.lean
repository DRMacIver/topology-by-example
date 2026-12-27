/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.NextColumn
public import TopologyByExample.Theorems.MaltsevCompact.K.Test
public import TopologyByExample.Theorems.MaltsevCompact.K.SpecialUnitary

/-!
# An equivariant test over the special unitary group

Successively adjoining the sphere vectors constructs a full unitary
frame while preserving relative injectivity. The determinant correction
gives an equivariant map from the resulting compact base into the
special unitary group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open Matrix

variable {G : Type} [Group G] {X Y Z : Base G}

variable {χ : G →* Circle} {n : ℕ}

theorem ScalarOrder.pow_eq_one (h : ScalarOrder χ n) (g : G) : χ g ^ n = 1 := by
  obtain ⟨r,⟨m,rfl⟩,h⟩ := h
  have e : χ g ^ (7 ^ r) = 1 := DFunLike.congr_fun h g
  rw [pow_mul, e, one_pow]

namespace Test

variable [Finite G] (T : Test G)

theorem columns (X : Base G) (h : ScalarOrder χ n) (j : ℕ) (hj : j ≤ n) :
    ∃ (Y : Base G) (f : Base.Map Y X), T.Preserves f ∧ Nonempty (Columns Y χ j n) := by
  induction j with
  | zero => exact ⟨X,Base.ident X,T.identity X,⟨Columns.empty _ _ _⟩⟩
  | succ j ih =>
    obtain ⟨Y,f,hf,⟨C⟩⟩ := ih (Nat.le_of_succ_le hj)
    exact ⟨C.frame.S,f.comp C.frame.proj,hf.comp (T.sphere_step C.frame h hj),⟨C.next⟩⟩

theorem special (X : Base G) (h : ScalarOrder χ n) (hn : 0 < n) :
    ∃ (Y : Base G) (f : Base.Map Y X), T.Preserves f ∧
      ∃ A : Y → SU n, Continuous A ∧
        ∀ g y, A (Y.act g y) = SU.scalar (χ g) (h.pow_eq_one g) * A y := by
  obtain ⟨Y,f,hf,⟨C⟩⟩ := T.columns X h n le_rfl
  have hu (y : Y) : C.mat y ∈ Matrix.unitaryGroup (Fin n) ℂ :=
    Matrix.mem_unitaryGroup_iff'.mpr (C.orthogonal y)
  let k : Fin n := ⟨0,hn⟩
  exact ⟨Y,f,hf,_, SU.continuous_correct k C.continuous_mat hu,
    fun g y ↦ SU.correct_equiv _ _ _ _ _ (C.mat_equiv g y)⟩

end Test

end TopologyByExample.MaltsevCompact.K
