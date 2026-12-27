/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Cartan
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Chord

/-!
# Weight calculus in the complexified matrix Lie algebra

Adjoints reverse weights and commutators add them. Taking a bracket
of a weight vector with its adjoint gives a Hermitian generator in the
maximal commuting subspace. Its trace pairing represents the weight up
to the squared norm of the original vector.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

variable {α β : T.Weight} {E F : Mat ι}

theorem HasWeight.scale (h : T.HasWeight α E) (z : ℂ) : T.HasWeight α (z • E) := by
  refine ⟨S.cx.smul_mem z h.mem, fun A ↦ ?_⟩
  rw [lie_smul, h.bracket, smul_comm]

theorem HasWeight.adjoint (h : T.HasWeight α E) : T.HasWeight (-α) Eᴴ := by
  refine ⟨S.cx_adjoint h.mem, fun A ↦ ?_⟩
  have e := congrArg Matrix.conjTranspose (h.bracket A)
  rw [adj_bracket, (T.herm A).eq, conjTranspose_smul] at e
  rw [← lie_skew, e]
  simp

theorem HasWeight.comm (h : T.HasWeight α E) (k : T.HasWeight β F) :
    T.HasWeight (α + β) ⁅E, F⁆ := by
  refine ⟨S.cx_bracket h.mem k.mem, fun A ↦ ?_⟩
  rw [leibniz_lie, h.bracket, k.bracket, smul_lie, lie_smul,← add_smul]
  simp

theorem HasWeight.unique (h : T.HasWeight α E) (k : T.HasWeight β E) (hn : E ≠ 0) :
    α = β := by
  ext A
  exact Complex.ofReal_injective (smul_left_injective ℂ hn
    ((h.bracket A).symm.trans (k.bracket A)))

theorem HasWeight.root (h : T.HasWeight α E) (ha : α ≠ 0) (he : E ≠ 0) :
    T.IsRoot α := ⟨ha, E, he, h⟩

theorem HasWeight.zero_of_not_root (h : T.HasWeight α E) (ha : α ≠ 0)
    (hn : ¬ T.IsRoot α) : E = 0 :=
  Classical.byContradiction fun e ↦ hn (h.root ha e)

theorem HasWeight.in_space (h : T.HasWeight 0 E) (he : Eᴴ = E) : E ∈ T.space := by
  refine T.maximal E (S.herm_of_cx h.mem he) fun A ha ↦ Commute.symm ?_
  have e := h.bracket ⟨A, ha⟩
  rw [Ring.lie_def, LinearMap.zero_apply, Complex.ofReal_zero, zero_smul] at e
  exact sub_eq_zero.mp e

theorem HasWeight.self_bracket (h : T.HasWeight α E) : ⁅E, Eᴴ⁆ ∈ T.space := by
  have h' := h.comm h.adjoint
  rw [add_neg_cancel] at h'
  exact h'.in_space (by rw [adj_bracket, conjTranspose_conjTranspose])

theorem HasWeight.trace (h : T.HasWeight α E) (A : T.space) :
    (A.val * ⁅E, Eᴴ⁆).trace = (α A : ℂ) * (‖E‖ : ℂ) ^ 2 := by
  calc
    _ = (⁅A.val, E⁆ * Eᴴ).trace := by
      rw [Ring.lie_def, Ring.lie_def, mul_sub, sub_mul, trace_sub, trace_sub,
        trace_mul_cycle E A.val Eᴴ, mul_assoc A.val,
        trace_mul_comm (Eᴴ * E)]
    _ = _ := by
      rw [h.bracket, smul_mul_assoc, trace_smul,
        ← Matrix.frobenius_norm_sq_eq_trace, smul_eq_mul]
      rfl

theorem HasWeight.trace_real (h : T.HasWeight α E) (A : T.space) :
    realTrace (A.val * ⁅E, Eᴴ⁆) = α A * ‖E‖ ^ 2 := by
  rw [realTrace_apply, h.trace,← Complex.ofReal_pow,← Complex.ofReal_mul, Complex.ofReal_re]

theorem HasWeight.self_ne_zero (h : T.HasWeight α E) (ha : α ≠ 0) (he : E ≠ 0) :
    ⁅E, Eᴴ⁆ ≠ (0 : Mat ι) := by
  intro e
  refine ha (LinearMap.ext fun A ↦ ?_)
  have ht := h.trace_real A
  rw [e, mul_zero, map_zero] at ht
  exact (mul_eq_zero.mp ht.symm).resolve_right (pow_ne_zero _ (norm_ne_zero_iff.mpr he))

end Cartan

end TopologyByExample.MaltsevCompact.Lie
