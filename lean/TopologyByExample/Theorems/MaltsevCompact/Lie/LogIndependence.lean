/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Matching
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Conjugate

/-!
# Independence from the traceless Hermitian logarithm

Match phases in unitary eigenbases. After conjugating by a unitary
centralizing the common exponential, the two logarithms share one
basis. The difference is then a traceless integral diagonal in that
basis, so it does not change the target exponential.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Action

variable {S : Closed ι} {m : ℕ} (R : Action S m)

theorem equal_aligned {Q : unitaryGroup (Fin (m + 1)) ℂ} {a b : Fin (m + 1) → ℝ}
    (ha : (realDiag a).trace = 0) (hb : (realDiag b).trace = 0)
    (he : ∀ i, Complex.exp (period * b i) = Complex.exp (period * a i)) :
    rotation (R.ρ (byUnitary Q (realDiag b))) = rotation (R.ρ (byUnitary Q (realDiag a))) := by
  let Z := byUnitary Q (realDiag b)
  let Y := byUnitary Q (realDiag a)
  have hc : Commute Z Y := (byUnitary_commute Q).mpr (commute_diagonal _ _)
  have hp : rotation (R.ρ (Z - Y)) = 1 := by
    unfold Z Y
    rw [← byUnitary_sub, realDiag, realDiag, diagonal_sub]
    apply R.period_conjugate
    · rw [← trace_diagonal,← diagonal_sub, trace_sub]
      exact sub_eq_zero.mpr (hb.trans ha.symm)
    · intro i
      have h : Complex.exp (period * ((b i - a i : ℝ) : ℂ)) = 1 := by
        rw [Complex.ofReal_sub, mul_sub, Complex.exp_sub, he, div_self (Complex.exp_ne_zero _)]
      obtain ⟨n, hn⟩ := int_of_exp h
      exact ⟨n, by rw [← Complex.ofReal_sub, hn, Complex.ofReal_intCast]⟩
  have he' := R.add (hc.sub_left (Commute.refl Y))
  rwa [sub_add_cancel, hp, one_mul] at he'

theorem well_defined {X Y : Mat (Fin (m + 1))} (hx : X.IsHermitian) (ht : X.trace = 0)
    (hy : Y.IsHermitian) (hu : Y.trace = 0) (he : rotation X = rotation Y) :
    rotation (R.ρ X) = rotation (R.ρ Y) := by
  obtain ⟨Q, a, ha⟩ := hermitian_spectrum hy
  change Y = byUnitary Q (realDiag a) at ha
  rw [ha] at he hu ⊢
  obtain ⟨P, b, hb, h⟩ := match_logs hx he
  rw [byUnitary_trace] at hu
  rw [hb, byUnitary_trace] at ht
  let Z := byUnitary Q (realDiag b)
  have hz : Z.IsHermitian := byUnitary_hermitian Q (realDiag_herm b)
  let V := P * Q⁻¹
  have hv : byUnitary V Z = X := by
    unfold V Z
    rw [byUnitary_comp, byUnitary_symm, hb]
  have hc : Commute V.val (rotation Z) := by
    rw [← byUnitary_eq_iff,← rotation_byUnitary, hv, he]
    unfold Z
    rw [rotation_byUnitary, rotation_byUnitary, realDiag, realDiag, rotation_diagonal,
      rotation_diagonal, funext h]
  calc
    _ = rotation (R.ρ Z) := hv ▸ R.conjugate_invariant hz hc
    _ = _ := R.equal_aligned hu ht h

end Action

end TopologyByExample.MaltsevCompact.Lie
