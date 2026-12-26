/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.TestAlgebra

/-!
# Finite-rank contractions almost preserving the rays of an orbit

Take a sum of nested projections. At each step include all the
previously designated vectors and all those whose current image has
norm at least one. At the remaining vectors the new sum has norm
at most two. This uniform error becomes small after scaling.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.Unitary

universe u v w z

variable {D : Type u} [Group D] {S : Subgroup D}
  {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  {π : D →* E ≃ₗᵢ[ℂ] E} {v : E}

/-- Enlarge a finite set of words so that the test is small outside it. -/
theorem FiniteTest.exists_control (T : FiniteTest S π v) (h : Vanishes S π v)
    (s : Finset D) (hs : (s : Set D) ⊆ S) :
    ∃ F : Finset D, s ⊆ F ∧ (F : Set D) ⊆ S ∧
      ∀ g ∈ S, g ∉ F → ‖T.op (π g v)‖ < 1 := by
  classical
  have hf := T.finite_large h self_mem_orbitSpan zero_lt_one
  refine ⟨s ∪ hf.toFinset, Finset.subset_union_left, ?_, ?_⟩
  · intro g hg
    rcases Finset.mem_union.mp hg with he | he
    · exact hs he
    exact (hf.mem_toFinset.mp he).1
  exact fun g hg hn ↦ lt_of_not_ge fun hl ↦ hn (Finset.mem_union_right _ <|
    hf.mem_toFinset.mpr ⟨hg, hl⟩)

/-- A sum of `n` projections fixes the prescribed orbit vectors up to
a factor of `n` and differs from a nonnegative multiple of each
remaining vector by at most two. -/
theorem exists_sum_test (h : Vanishes S π v) (hv : ‖v‖ = 1)
    (s : Finset D) (hs : (s : Set D) ⊆ S) (n : ℕ) :
    ∃ T : FiniteTest S π v,
      (∀ x, ‖T.op x‖ ≤ (n : ℝ) * ‖x‖) ∧
      (∀ g ∈ s, T.op (π g v) = (n : ℝ) • π g v) ∧
      ∀ g ∈ S, ∃ r ∈ Icc (0 : ℝ) n, ‖T.op (π g v) - r • π g v‖ ≤ 2 := by
  induction n with
  | zero =>
    refine ⟨FiniteTest.zero _ _ _, by simp [FiniteTest.zero], by simp [FiniteTest.zero],
      fun g _ ↦ ⟨0, ?_, ?_⟩⟩ <;> simp [FiniteTest.zero]
  | succ n ih =>
    obtain ⟨T, ht, he, hr⟩ := ih
    obtain ⟨F, hf, hF, hsmall⟩ := T.exists_control h s hs
    let P := FiniteTest.projection (π := π) (v := v) F hF
    refine ⟨T.add P, ?_, ?_, ?_⟩
    · intro x
      change ‖T.op x + P.op x‖ ≤ _
      rw [Nat.cast_succ, add_mul, one_mul]
      exact (norm_add_le _ _).trans (add_le_add (ht x) (FiniteTest.projection_norm _ _ _))
    · intro g hg
      change T.op (π g v) + P.op (π g v) = _
      rw [he g hg, Nat.cast_succ, add_smul, one_smul]
      exact congrArg (_ + ·) (FiniteTest.projection_eq _ _ (hf hg))
    intro g hg
    by_cases hmem : g ∈ F
    · obtain ⟨r, ⟨h₀, h₁⟩, h₂⟩ := hr g hg
      rw [Nat.cast_succ]
      refine ⟨r + 1, ⟨by positivity, add_le_add_left h₁ _⟩, ?_⟩
      have hx : P.op (π g v) = π g v := FiniteTest.projection_eq _ _ hmem
      change ‖T.op (π g v) + P.op (π g v) - _‖ ≤ _
      rwa [hx, add_smul, one_smul, add_sub_add_right_eq_sub]
    refine ⟨0, left_mem_Icc.mpr (by positivity), ?_⟩
    change ‖T.op (π g v) + P.op (π g v) - _‖ ≤ _
    rw [zero_smul, sub_zero, show (2 : ℝ) = 1 + 1 by norm_num]
    exact (norm_add_le _ _).trans (add_le_add (hsmall g hg hmem).le
      ((FiniteTest.projection_norm _ _ _).trans_eq (by rw [LinearIsometryEquiv.norm_map, hv])))

end TopologyByExample.Banach.Unitary
