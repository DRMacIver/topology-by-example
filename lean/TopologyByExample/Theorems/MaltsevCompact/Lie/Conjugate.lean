/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Intertwining
public import TopologyByExample.Theorems.MaltsevCompact.Lie.UnitaryLog
public import TopologyByExample.Theorems.MaltsevCompact.Lie.DiagonalPeriod

/-!
# Period invariance under unitary changes of basis

A Hermitian logarithm of a unitary gives a change of basis in the
target. If the unitary commutes with a given exponential, the logarithm
can be chosen to commute with it as well. The conjugacy law then
shows that the target exponential is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem byUnitary_eq_iff (U : unitaryGroup ι ℂ) (X : Mat ι) :
    byUnitary U X = X ↔ Commute U.val X := by
  constructor
  · intro e
    have h := byUnitary_left U X
    rw [e] at h
    exact h.symm
  · intro h
    rw [byUnitary, h.eq, mul_assoc, unitary_right, mul_one]

namespace Action

variable {S : Closed ι} {m : ℕ} (R : Action S m)

theorem change_basis (U : unitaryGroup (Fin (m + 1)) ℂ) :
    ∃ V : unitaryGroup ι ℂ, ∀ X, R.ρ (byUnitary U X) = byUnitary V (R.ρ X) := by
  obtain ⟨A, ha, e, _⟩ := unitary_log U
  refine ⟨⟨_, rotation_unitary (R.hermitian ha)⟩, fun X ↦ ?_⟩
  rw [byUnitary,← e]
  exact R.conjugate ha X

theorem centralizer {X : Mat (Fin (m + 1))} (hx : X.IsHermitian)
    {Y : Mat (Fin (m + 1))} (hc : Commute (rotation X) Y) :
    Commute (rotation (R.ρ X)) (R.ρ Y) := by
  let U : unitaryGroup (Fin (m + 1)) ℂ := ⟨_, rotation_unitary hx⟩
  let V : unitaryGroup ι ℂ := ⟨_, rotation_unitary (R.hermitian hx)⟩
  apply (byUnitary_eq_iff V _).mp
  have e : R.ρ (byUnitary U Y) = byUnitary V (R.ρ Y) := R.conjugate hx Y
  rw [← e, (byUnitary_eq_iff U Y).mpr hc]

theorem period_conjugate (U : unitaryGroup (Fin (m + 1)) ℂ) (d : Fin (m + 1) → ℂ)
    (hd : ∑ i, d i = 0) (hi : ∀ i, ∃ n : ℤ, d i = n) :
    rotation (R.ρ (byUnitary U (Matrix.diagonal d))) = 1 := by
  obtain ⟨V, hv⟩ := R.change_basis U
  rw [hv, rotation_byUnitary, R.period_diagonal d hd hi, byUnitary_one]

theorem conjugate_invariant {X : Mat (Fin (m + 1))} (hx : X.IsHermitian)
    {U : unitaryGroup (Fin (m + 1)) ℂ} (hu : Commute U.val (rotation X)) :
    rotation (R.ρ (byUnitary U X)) = rotation (R.ρ X) := by
  obtain ⟨A, ha, he, hc⟩ := unitary_log U
  let V : unitaryGroup ι ℂ := ⟨_, rotation_unitary (R.hermitian ha)⟩
  have hv : R.ρ (byUnitary U X) = byUnitary V (R.ρ X) := by
    rw [byUnitary,← he]
    exact R.conjugate ha X
  rw [hv, rotation_byUnitary, byUnitary_eq_iff]
  have h := (R.centralizer hx (hc _ hu).symm).smul_right period
  exact h.exp_right.symm

end Action

end TopologyByExample.MaltsevCompact.Lie
