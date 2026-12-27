/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Integrality
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Rotation
public import Mathlib.Algebra.Lie.Matrix

/-!
# Periods and central values on roots

The defining representation of every normalized triple gives an
integral spectrum for its coroot. Conversely a parameter exponentiating
to the centre takes integral values against every root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

theorem rotation_integral {A : Mat ι} (ha : A.IsHermitian)
    (h : ∀ v : ι → ℂ, v ≠ 0 → ∀ μ : ℂ, A *ᵥ v = μ • v → ∃ n : ℤ, μ = n) :
    rotation A = 1 := by
  obtain ⟨U, d, hd⟩ := hermitian_spectrum ha
  have he (i : ι) : Complex.exp (period * (d i : ℂ)) = 1 := by
    let v : ι → ℂ := Pi.single i (1 : ℂ)
    have hv : U.val *ᵥ v ≠ 0 := by
      intro e
      have e' := congrArg (U.valᴴ *ᵥ ·) e
      rw [mulVec_mulVec, unitary_left, one_mulVec, mulVec_zero] at e'
      exact one_ne_zero (α := ℂ) (by simpa [v] using congrFun e' i)
    have hf : A *ᵥ (U.val *ᵥ v) = (d i : ℂ) • U.val *ᵥ v := by
      rw [hd, mulVec_mulVec, byUnitary_left,← mulVec_mulVec,← mulVec_smul]
      congr 1
      exact (diagonal_mulVec_single _ _ _).trans (Pi.single_smul' i (d i : ℂ) (1 : ℂ))
    obtain ⟨n, hn⟩ := h _ hv _ hf
    rw [hn, exp_period]
  rw [hd, rotation_byUnitary, rotation_diagonal, funext he, diagonal_one,
    byUnitary, mul_one, unitary_right]

theorem Closed.commute_cx {S : Closed ι} {A E : Mat ι} (hc : ∀ g ∈ S, Commute A g)
    (he : E ∈ S.cx) : Commute A E := by
  induction he using Submodule.span_induction with
  | mem E h =>
    have e := (S.commute_alg hc (S.imag_mem h)).smul_right (-Complex.I)
    rw [smul_smul, neg_mul, Complex.I_mul_I, neg_neg, one_smul] at e
    exact e
  | zero => exact Commute.zero_right _
  | add X Y _ _ hx hy => exact hx.add_right hy
  | smul a X _ hx => exact hx.smul_right _

theorem translate_phase {A E : Mat ι} {z : ℂ} (he : ⁅A, E⁆ = z • E) :
    rotation A * E = Complex.exp (period * z) • (E * rotation A) := by
  have hc : SemiconjBy E (A + z • (1 : Mat ι)) A := by
    rw [Ring.lie_def] at he
    change E * _ = A * E
    rw [mul_add, mul_smul_comm, mul_one, add_comm,← he, sub_add_cancel]
  have hc' := (hc.smul_right period).exp_right.eq
  change E * rotation (A + z • (1 : Mat ι)) = rotation A * E at hc'
  rw [rotation_add ((Commute.one_right _).smul_right _), rotation_scalar,
    mul_smul_comm, mul_one, mul_smul_comm] at hc'
  exact hc'.symm

namespace Cartan

variable {S : Closed ι} {T : Cartan S} {α : T.Weight}

theorem Triple.rotation_eq (p : Triple α) : rotation p.h.val = 1 :=
  rotation_integral (T.herm p.h) fun _ hv _ h ↦ integral_weight p.sl hv h

theorem IsRoot.central (ha : T.IsRoot α) {A : T.space}
    (hc : ∀ g ∈ S, Commute (rotation A.val) g) : ∃ n : ℤ, α A = n := by
  obtain ⟨_, E, he, h⟩ := ha
  have hp := translate_phase (h.bracket A)
  rw [(Closed.commute_cx hc h.mem).eq] at hp
  have hn : E * rotation A.val ≠ 0 := by
    intro e
    have e' := congrArg (· * rotation (-A.val)) e
    rw [mul_assoc, rotation_neg, mul_one, zero_mul] at e'
    exact he e'
  apply int_of_exp
  exact smul_left_injective ℂ hn (hp.symm.trans (one_smul _ _).symm)

end Cartan

end TopologyByExample.MaltsevCompact.Lie
