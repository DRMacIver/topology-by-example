/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Weights
public import Mathlib.Algebra.Lie.Sl2

/-!
# Normalized triples for roots

Rescale a nonzero weight vector so that its bracket with its adjoint
is the coroot. The root then has value two on the coroot, giving the
standard relations for a triple in the Lie algebra of traceless
two-by-two matrices.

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

variable {α : T.Weight} {E : Mat ι}

/-- A normalized root vector and its coroot. -/
structure Triple (α : T.Weight) where
  /-- Root vector. -/
  e : Mat ι
  /-- Coroot. -/
  h : T.space
  weight : T.HasWeight α e
  comm : ⁅e, eᴴ⁆ = h.val
  value : α h = 2

theorem HasWeight.self_pos (h : T.HasWeight α E) (ha : α ≠ 0) (he : E ≠ 0) :
    0 < α ⟨⁅E, Eᴴ⁆, h.self_bracket⟩ := by
  let A : T.space := ⟨⁅E, Eᴴ⁆, h.self_bracket⟩
  have he' : A.val ≠ 0 := h.self_ne_zero ha he
  have ht := h.trace_real A
  change realTrace (A.val * A.val) = α A * ‖E‖ ^ 2 at ht
  have hn := realTrace_norm A.val
  rw [(T.herm A).eq, ht] at hn
  exact pos_of_mul_pos_left (hn.trans_gt (sq_pos_of_pos (norm_pos_iff.mpr he')))
    (sq_nonneg _)

theorem IsRoot.triple (ha : T.IsRoot α) : Nonempty (Triple α) := by
  obtain ⟨ha, E, he, h⟩ := ha
  let A : T.space := ⟨⁅E, Eᴴ⁆, h.self_bracket⟩
  have hp : 0 < α A := h.self_pos ha he
  let r := Real.sqrt (2 / α A)
  have hr : r * r = 2 / α A := Real.mul_self_sqrt (by positivity)
  refine ⟨⟨r • E, (r * r) • A, ?_, ?_, ?_⟩⟩
  · exact (real_smul r E).symm ▸ h.scale (r : ℂ)
  · rw [conjTranspose_smul, star_trivial, smul_lie, lie_smul, smul_smul]
    rfl
  · rw [map_smul, smul_eq_mul, hr, div_mul_cancel₀ _ hp.ne']

namespace Triple

variable (p : Triple α)

theorem h_ne : p.h.val ≠ 0 := by
  intro hz
  have h0 : p.h = 0 := Subtype.ext hz
  have hv := p.value
  rw [h0, map_zero] at hv
  exact two_ne_zero hv.symm

theorem sl : IsSl2Triple p.h.val p.e p.eᴴ where
  h_ne_zero := p.h_ne
  lie_e_f := p.comm
  lie_h_e_nsmul := by simp [p.weight.bracket, p.value, two_smul]
  lie_h_f_nsmul := by simp [p.weight.adjoint.bracket, p.value, two_smul]

theorem e_ne : p.e ≠ 0 := p.sl.e_ne_zero

theorem trace (A : T.space) : realTrace (A.val * p.h.val) = α A * ‖p.e‖ ^ 2 := by
  rw [← p.comm, p.weight.trace_real]

end Triple

end Cartan

end TopologyByExample.MaltsevCompact.Lie
