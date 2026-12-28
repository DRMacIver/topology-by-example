/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Bilinear

/-!
# Coherent symmetrization

Starting at a closed binary operation, repeatedly take a primitive of its
symmetrization. This constructs the higher diagonals. Conversely if a
sequence of higher diagonals vanishes on the unit then it has a coherent
primitive. This will compare two products of the operations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped TensorProduct

namespace Op

variable {A : Test} {X : SSet.{0}}

/-- A sequence of operations obeying the higher diagonal identities. -/
structure Coherent (V : ℕ → Op (A.tensor A)) : Prop where
  start : (V 0).Closed
  step : ∀ i ⦃X⦄ (a b : A.V X),
    (V (i + 1)).boundary.bin a b = (V i).bin a b + (V i).bin b a

variable (T : Op (A.tensor A))

/-- The successive higher diagonal operations. -/
def diagonal : ℕ → Op (A.tensor A)
  | 0 => T
  | i + 1 => (diagonal i).symm.primitive

theorem diagonal_zero : T.diagonal 0 = T := rfl

theorem diagonal_succ (i : ℕ) :
    T.diagonal (i + 1) = (T.diagonal i).symm.primitive := rfl

theorem diagonal_reduced (i : ℕ) : (T.diagonal (i + 1)).Reduced :=
  reduced_primitive _

theorem symm_closed (h : T.Closed) : T.symm.Closed := by
  rw [closed_iff] at h ⊢
  intro X a b
  rw [bin_symm_boundary, h, h, add_zero]

theorem diagonal_coherent (h : T.Closed) : Coherent T.diagonal where
  start := h
  step i := by
    induction i with
    | zero =>
      intro X a b
      exact T.symm.primitive_boundary T.reduced_symm (T.symm_closed h) (a ⊗ₜ[F] b)
    | succ i ih =>
      have hc : (T.diagonal (i + 1)).symm.Closed := by
        rw [closed_iff]
        intro X a b
        rw [bin_symm_boundary, ih, ih]
        exact (T.diagonal i).symm_symm a b
      intro X a b
      exact (T.diagonal _).symm.primitive_boundary (reduced_symm _) hc (a ⊗ₜ[F] b)

variable (V : ℕ → Op (A.tensor A))

/-- The correction at level i, before taking the primitive. -/
def obstruction : ℕ → Op (A.tensor A)
  | 0 => V 0
  | i + 1 => V (i + 1) + (obstruction i).primitive.symm

theorem obstruction_reduced (h : ∀ i, (V i).Reduced) (i : ℕ) :
    (obstruction V i).Reduced := by
  cases i with
  | zero => exact h _
  | succ i =>
    intro X
    rw [obstruction, add_app, h, reduced_symm, add_zero]

theorem obstruction_closed (h : Coherent V) (hr : ∀ i, (V i).Reduced) (i : ℕ) :
    (obstruction V i).Closed := by
  induction i with
  | zero => exact h.start
  | succ i ih =>
    have e (Y) (a b : A.V Y) :
        (obstruction V i).primitive.boundary.bin a b = (obstruction V i).bin a b :=
      (obstruction V i).primitive_boundary (obstruction_reduced V hr i) ih (a ⊗ₜ[F] b)
    rw [closed_iff]
    intro X a b
    rw [obstruction, bin_add_boundary, bin_symm_boundary, e, e, h.step]
    cases i with
    | zero => exact twice_zero _
    | succ i =>
      rw [obstruction, bin_add, bin_add, add_add_add_comm]
      rw [cancel_left, cancel_left, ← bin_symm, symm_symm]

/-- An equivariant comparison, evaluated on the square of a cocycle. -/
theorem coherent_exact (h : Coherent V) (hr : ∀ i, (V i).Reduced)
    (i : ℕ) (a : A.V X) (ha : A.D a = 0) : ∃ b, (V i).bin a a = d b := by
  refine ⟨(obstruction V i).primitive.bin a a, ?_⟩
  have e : (obstruction V i).primitive.boundary.bin a a = (obstruction V i).bin a a :=
    (obstruction V i).primitive_boundary (obstruction_reduced V hr i) (obstruction_closed V h hr i)
      (a ⊗ₜ[F] a)
  rw [bin_boundary, ha, map_zero, LinearMap.zero_apply, map_zero, add_zero, add_zero] at e
  rw [e]
  cases i with
  | zero => rfl
  | succ i => rw [obstruction, bin_add, bin_symm, twice_zero, add_zero]

end Op

end TopologyByExample.CellLike
