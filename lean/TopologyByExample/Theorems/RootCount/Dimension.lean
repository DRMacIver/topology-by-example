/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RootCount.Bounds
public import TopologyByExample.Theorems.RootCount.Divisibility
public import Mathlib.Algebra.Lie.Weights.IsSimple
public import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.RootSystem.BaseExists
import TopologyByExample.Theorems.SevenSphere.Roots
import Mathlib.Algebra.Lie.CartanExists
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Dimension 42 is unavailable to simple complex Lie algebras

The sum of the rank and the number of roots cannot be 42. The rank would be
positive, even and at most five. Divisibility rules out four, and the bound on
the number of roots in rank two rules out two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RootCount

open Finset RootPairing Module

variable {ι K M N : Type*} [Field K] [CharZero K] [AddCommGroup M] [Module K M]
  [AddCommGroup N] [Module K N] {P : RootPairing ι K M N}

theorem rank_add_card_ne (P : RootPairing ι K M N)
    [Fintype ι] [FiniteDimensional K M] [P.IsRootSystem] [P.IsCrystallographic] [P.IsReduced]
    [P.IsIrreducible] : finrank K M + Fintype.card ι ≠ 42 := by
  intro h
  obtain ⟨b⟩ := P.nonempty_base
  have := IsIrreducible.nontrivial P
  have hp : 0 < finrank K M := finrank_pos
  have hu : finrank K M < 6 := by
    by_contra! h6
    have hb := (Nat.mul_le_mul h6 (Nat.add_le_add_right h6 1)).trans (lower b)
    omega
  obtain ⟨k, hk⟩ := even b
  have hd := divides b
  have h2 : finrank K M = 2 := by
    rcases (show finrank K M = 2 ∨ finrank K M = 4 by omega) with e | e
    · exact e
    rw [e] at hd
    omega
  have hb := upper_two b h2
  omega

/-- A finite-dimensional simple complex Lie algebra cannot have dimension 42. -/
theorem finrank_ne_forty_two {L : Type*} [LieRing L] [LieAlgebra ℂ L]
    [FiniteDimensional ℂ L] [LieAlgebra.IsSimple ℂ L] : finrank ℂ L ≠ 42 := by
  classical
  obtain ⟨x, hx⟩ := LieAlgebra.exists_isCartanSubalgebra_engel ℂ L
  let H := LieSubalgebra.engel ℂ x
  have : H.IsCartanSubalgebra := hx
  have h := rank_add_card_ne (LieAlgebra.IsKilling.rootSystem H)
  rw [Subspace.dual_finrank_eq, Fintype.card_coe] at h
  rwa [SevenSphere.finrank_eq H]

end TopologyByExample.RootCount
