/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.UnitSpan
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Rotation

/-!
# Star-compatible Lie maps with coroot periods

The integration argument needs only a linear map preserving adjoints
and commutators, with range in the complexified algebra and a unit
period on each standard simple coroot.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- The matrix Lie action associated to a unit chain. -/
structure Action (S : Closed ι) (m : ℕ) where
  /-- Linear map on ambient matrices. -/
  ρ : Mat (Fin (m + 1)) →ₗ[ℂ] Mat ι
  adj : ∀ X, ρ Xᴴ = (ρ X)ᴴ
  comm : ∀ X Y, ρ ⁅X, Y⁆ = ⁅ρ X,ρ Y⁆
  mem : ∀ X, ρ X ∈ S.cx
  integral : ∀ i < m, rotation (ρ (Standard.coroot m i)) = 1

namespace Action

variable {S : Closed ι} {m : ℕ} (R : Action S m)

theorem continuous : Continuous R.ρ := R.ρ.continuous_of_finiteDimensional

theorem commute {X Y : Mat (Fin (m + 1))} (h : Commute X Y) :
    Commute (R.ρ X) (R.ρ Y) := by
  have e : ⁅X, Y⁆ = (0 : Mat _) := sub_eq_zero.mpr h.eq
  apply sub_eq_zero.mp
  rw [← Ring.lie_def,← R.comm, e, map_zero]

theorem hermitian {X : Mat (Fin (m + 1))} (h : X.IsHermitian) : (R.ρ X).IsHermitian := by
  rw [Matrix.IsHermitian,← R.adj, h.eq]

theorem rotation_in {X : Mat (Fin (m + 1))} (h : X.IsHermitian) :
    rotation (R.ρ X) ∈ S :=
  rotation_mem (S.herm_of_cx (R.mem X) (R.hermitian h).eq)

theorem add {X Y : Mat (Fin (m + 1))} (h : Commute X Y) :
    rotation (R.ρ (X + Y)) = rotation (R.ρ X) * rotation (R.ρ Y) := by
  rw [map_add, rotation_add (R.commute h)]

end Action

end TopologyByExample.MaltsevCompact.Lie
