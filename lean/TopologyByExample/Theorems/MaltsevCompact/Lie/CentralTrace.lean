/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Blocks
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Diagonal
public import TopologyByExample.Theorems.MaltsevCompact.Lie.CorootPeriod

/-!
# Central Hermitian matrices detected by invariant traces

For a central Hermitian matrix, every eigenspace is invariant. The
block trace there is the eigenvalue times the trace of a nonzero
orthogonal projection, so vanishing of those traces forces zero.
All coroots have vanishing block traces because they are commutators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

variable {S : Closed ι}

theorem Block.trace_ne (B : Block S) (hne : B.P ≠ 0) : B.P.trace ≠ 0 := by
  intro e
  have h := realTrace_norm B.P
  rw [B.herm, B.sq, realTrace_apply, e, Complex.zero_re] at h
  exact (sq_pos_of_pos (norm_pos_iff.mpr hne)).ne h

theorem Block.tr_comm {X Y : Mat ι} (B : Block S) (hx : X ∈ S.cx) :
    B.tr ⁅X, Y⁆ = 0 := by
  rw [Block.tr, Ring.lie_def, mul_sub, trace_sub,← mul_assoc,
    (Closed.commute_cx B.comm hx).eq, mul_assoc, trace_mul_comm X,
    mul_assoc, sub_self]

theorem Cartan.Triple.tr_zero {T : Cartan S} {α : T.Weight} (p : Cartan.Triple α)
    (B : Block S) : B.tr p.h.val = 0 := by
  rw [← p.comm, B.tr_comm p.weight.mem]

theorem Block.diagonal {U : unitaryGroup ι ℂ} {d : ι → ℂ}
    (hc : ∀ g ∈ S, Commute (byUnitary U (Matrix.diagonal d)) g) (i : ι) :
    ∃ B : Block S, B.P ≠ 0 ∧
      B.P * byUnitary U (Matrix.diagonal d) = d i • B.P := by
  classical
  let f (j : ι) : ℂ := if d j = d i then 1 else 0
  let P := byUnitary U (Matrix.diagonal f)
  have h₁ : Pᴴ = P := by
    rw [byUnitary_adj]
    apply congrArg (byUnitary U)
    ext j k
    by_cases he : j = k
    · subst k
      by_cases h : d j = d i <;> simp [f, h]
    · simp [he, Ne.symm he]
  have h₂ : P * P = P := by
    rw [← byUnitary_mul, diagonal_mul_diagonal]
    congr 2
    ext j
    by_cases h : d j = d i <;> simp [f, h]
  have h₃ : ∀ g ∈ S, Commute P g := fun g hg ↦ commute_spectral (hc g hg)
    (fun j k e ↦ by simp [f, e])
  refine ⟨⟨P, h₁, h₂, h₃⟩,?_,?_⟩
  · change P ≠ 0
    intro e
    have he := congrArg (byUnitary U⁻¹) e
    rw [byUnitary_symm, byUnitary, mul_zero, zero_mul] at he
    exact one_ne_zero (α := ℂ) (by simpa [f] using congrArg (fun A : Mat ι ↦ A i i) he)
  · change P * _ = _ • P
    rw [← byUnitary_mul, diagonal_mul_diagonal,← byUnitary_smul,← diagonal_smul]
    congr 2
    ext j
    by_cases h : d j = d i <;> simp [f, h]

theorem zero_of_central_trace {Z : Mat ι} (hz : Z.IsHermitian)
    (hc : ∀ g ∈ S, Commute Z g) (ht : ∀ B : Block S, B.tr Z = 0) : Z = 0 := by
  obtain ⟨U, d, rfl⟩ := hermitian_spectrum hz
  have hd : (fun i ↦ (d i : ℂ)) = 0 := by
    funext i
    obtain ⟨B, hn, he⟩ := Block.diagonal hc i
    have h := ht B
    rw [Block.tr, he, trace_smul, smul_eq_mul] at h
    exact (mul_eq_zero.mp h).resolve_right (B.trace_ne hn)
  rw [hd, diagonal_zero', byUnitary, mul_zero, zero_mul]

end TopologyByExample.MaltsevCompact.Lie
