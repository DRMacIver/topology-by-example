/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.UnitarySpectrum
public import TopologyByExample.Theorems.MaltsevCompact.Lie.SpecialRotation
import Mathlib.Tactic.Linarith

/-!
# Logarithms of unitary matrices in turns

Apply the principal argument to the finite diagonal spectrum in a
unitary basis. This gives a bounded Hermitian logarithm commuting with
every matrix which commutes with the original unitary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- Principal argument in turns. -/
def turnArg (z : ℂ) : ℝ := z.arg / (2 * Real.pi)

theorem turnArg_exp {z : ℂ} (h : ‖z‖ = 1) : Complex.exp (period * turnArg z) = z := by
  have e : period * turnArg z = (z.arg : ℂ) * Complex.I := by
    unfold period turnArg
    push_cast
    have hn : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
    field_simp
  rw [e]
  simpa only [h, Complex.ofReal_one, one_mul] using Complex.norm_mul_exp_arg_mul_I z

theorem turnArg_bound (z : ℂ) : |turnArg z| ≤ 1 := by
  rw [turnArg, abs_div, abs_of_pos (by positivity : 0 < 2 * Real.pi)]
  apply (div_le_iff₀ (by positivity : 0 < 2 * Real.pi)).mpr
  linarith [Complex.abs_arg_le_pi z, Real.pi_pos]

/-- A real diagonal in the ambient complex matrix algebra. -/
def realDiag (d : ι → ℝ) : Mat ι := Matrix.diagonal (fun i ↦ (d i : ℂ))

omit [Fintype ι] in
theorem realDiag_herm (d : ι → ℝ) : (realDiag d).IsHermitian := by
  rw [IsHermitian, realDiag, diagonal_conjTranspose]
  simp

omit [Fintype ι] in
theorem continuous_realDiag : Continuous (realDiag : (ι → ℝ) → Mat ι) :=
  (continuous_pi fun i ↦ Complex.continuous_ofReal.comp (continuous_apply i)).matrix_diagonal

theorem realDiag_trace (d : ι → ℝ) : (realDiag d).trace = ((∑ i, d i : ℝ) : ℂ) := by
  rw [realDiag, trace_diagonal, Complex.ofReal_sum]

theorem unitary_turns (U : unitaryGroup ι ℂ) :
    ∃ (P : unitaryGroup ι ℂ) (d : ι → ℝ),
      U.val = rotation (byUnitary P (realDiag d)) ∧ (∀ i, |d i| ≤ 1) ∧
      ∀ A : Mat ι, Commute U.val A → Commute (byUnitary P (realDiag d)) A := by
  obtain ⟨P, f, hf, hn⟩ := unitary_spectrum U
  refine ⟨P, turnArg ∘ f,?_, fun _ ↦ turnArg_bound _, fun A ha ↦ ?_⟩
  · rw [hf, rotation_byUnitary, realDiag, rotation_diagonal]
    exact congrArg (fun u ↦ byUnitary P (Matrix.diagonal u))
      (funext fun i ↦ (turnArg_exp (hn i)).symm)
  · rw [hf] at ha
    exact commute_spectral ha (fun i j e ↦ by simp [e])

theorem unitary_log (U : unitaryGroup ι ℂ) :
    ∃ A : Mat ι, A.IsHermitian ∧ rotation A = U.val ∧
      ∀ B : Mat ι, Commute U.val B → Commute A B := by
  obtain ⟨P, d, h, _, hc⟩ := unitary_turns U
  exact ⟨_, byUnitary_hermitian P (realDiag_herm d), h.symm, hc⟩

end TopologyByExample.MaltsevCompact.Lie
