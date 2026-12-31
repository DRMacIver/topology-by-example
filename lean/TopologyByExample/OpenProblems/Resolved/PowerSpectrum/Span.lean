/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Thin
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Extending linear tests over finite blocks

Each new finite block of equations spans a subspace disjoint from the earlier
ones together with a prescribed vector. A functional annihilating all blocks
can still detect the prescribed vector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

/-- The two-element field. -/
abbrev Bit := ZMod 2

variable {V : Type} [AddCommGroup V] [Module Bit V]

open Submodule

/-- A finite family of vectors spans a finite space over the two-element field. -/
theorem finite_span {s : Set V} (hs : s.Finite) : (span Bit s : Set V).Finite := by
  have : FiniteDimensional Bit (span Bit s) := FiniteDimensional.span_of_finite Bit hs
  exact finite_coe_iff.mp (Module.finite_of_finite Bit)

/-- If every new block misses the earlier span even after the distinguished
vector is included, the vector can be detected while killing all blocks. -/
theorem separate_blocks {x : V} (hx : x ≠ 0) (C : ℕ → Set V)
    (hd : ∀ m, ∀ y ∈ span Bit (C m),
      y ∈ span Bit (insert x (⋃ n < m, C n)) → y = 0) :
    ∃ θ : V →ₗ[Bit] Bit, θ x ≠ 0 ∧ ∀ n, ∀ v ∈ C n, θ v = 0 := by
  have step (m : ℕ) : x ∉ span Bit (⋃ n < m, C n) := by
    induction m with
    | zero => simpa using hx
    | succ m ih =>
      rw [Set.biUnion_lt_succ, span_union]
      intro h
      obtain ⟨u, hu, v, hv, he⟩ := mem_sup.mp h
      have hv' : v ∈ span Bit (insert x (⋃ n < m, C n)) := by
        rw [eq_sub_of_add_eq' he]
        exact sub_mem (subset_span (mem_insert _ _))
          ((span_mono (subset_insert _ _)) hu)
      exact ih (by simpa [hd m v hv hv', ← he] using hu)
  have h : x ∉ span Bit (⋃ n, C n) := by
    intro h
    obtain ⟨s, hs, hx'⟩ := mem_span_finite_of_mem_span h
    choose j hj using fun v : s ↦ mem_iUnion.mp (hs v.property)
    obtain ⟨m, hm⟩ := (finite_range j).bddAbove
    apply step (m + 1)
    refine span_mono ?_ hx'
    intro v hv
    exact mem_iUnion₂.mpr ⟨j ⟨v, hv⟩, Nat.lt_succ_of_le (hm (mem_range_self _)), hj _⟩
  obtain ⟨θ, hθ, he⟩ := exists_dual_map_eq_bot_of_notMem h inferInstance
  refine ⟨θ, hθ, fun n v hv ↦ ?_⟩
  have hbot : θ v ∈ (⊥ : Submodule Bit Bit) := by
    rw [← he]
    exact Submodule.mem_map_of_mem (subset_span (mem_iUnion.mpr ⟨n, hv⟩))
  simpa using hbot

/-- Evaluate a space of sequences at one natural number. -/
theorem from_span_eval {S : Set (ℕ → V)} {n : ℕ} {y : V}
    (hy : y ∈ span Bit ((fun s : ℕ → V ↦ s n) '' S)) :
    ∃ s ∈ span Bit S, s n = y := by
  change y ∈ span Bit ((LinearMap.proj n : (ℕ → V) →ₗ[Bit] V) '' S) at hy
  rw [← Submodule.map_span] at hy
  exact hy

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
