/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds

/-!
# Finite prefix tests for bounded families

A coordinate has a finite colour at each precision. It records the initial
segments of members whose value at that coordinate is on the prescribed
list. We express equality of colours by a bounded formula.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.AgreementThin

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A : ZFSet.{u}}

/-- A hit at coordinate `m` by some member of `X` agreeing with `x` before `n`.
The graph formulation gives a bounded test even without typing `A`. -/
def Hit (X A n x m : ZFSet.{u}) : Prop :=
  ∃ t ∈ X, (∀ k ∈ n, ∃ i ∈ ZFSet.omega, ZFSet.pair k i ∈ x ∧ ZFSet.pair k i ∈ t) ∧
    ∃ v ∈ ZFSet.omega, ZFSet.pair m v ∈ t ∧
      ∃ B ∈ ran A, ZFSet.pair m B ∈ A ∧ v ∈ B

/-- Coordinates have the same colour if the same initial segments witness hits. -/
def Same (X A n m l : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, Hit X A n x m ↔ Hit X A n x l

/-- The existential prefix test is bounded-definable in the model. -/
theorem delta0_hit (hX : X ∈ M) (hA : A ∈ M) (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ Hit X A (ρ i) (ρ j) (ρ k) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact Delta0Pred.bex_const ht hX
    ((Delta0Pred.ball ht (i + 1) (Delta0Pred.bex_const ht hw
      ((Delta0Pred.pair_mem ht hn 1 0 (j + 3)).and (Delta0Pred.pair_mem ht hn 1 0 2)))).and
    (Delta0Pred.bex_const ht hw ((Delta0Pred.pair_mem ht hn (k + 2) 0 1).and
      (Delta0Pred.bex_const ht (ran_mem hA)
        ((Delta0Pred.pair_mem_const ht hn hA (k + 3) 0).and (Delta0Pred.mem hn 1 0))))))

/-- The model can test equality of colours without naming any coding function. -/
theorem delta0_same (hX : X ∈ M) (hA : A ∈ M) (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ Same X A (ρ i) (ρ j) (ρ k) :=
  Delta0Pred.ball_const trans hX ((delta0_hit hX hA (i + 1) 0 (j + 1)).iff
    (delta0_hit hX hA (i + 1) 0 (k + 1)))

omit [TransitiveModel M] in
private theorem mem_apply {x m : ZFSet.{u}} :
    x ∈ apply A m ↔ ∃ B ∈ ran A, ZFSet.pair m B ∈ A ∧ x ∈ B := by
  rw [apply, ZFSet.mem_sUnion]
  simp only [ZFSet.mem_sep, and_assoc]

/-- For functions on ω, the graph predicate describes equality on a prefix
followed by a hit on the given list. -/
theorem hit_iff (hsub : X ⊆ omegaFunsIn M) {x m n : ZFSet.{u}}
    (hx : x ∈ X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    Hit X A n x m ↔ ∃ t ∈ X, (∀ k ∈ n, apply t k = apply x k) ∧ apply t m ∈ apply A m := by
  have hf := (mem_omegaFunsIn.mp (hsub hx)).2
  constructor
  · rintro ⟨t, ht, he, v, -, hv, hB⟩
    have hg := (mem_omegaFunsIn.mp (hsub ht)).2
    refine ⟨t, ht, fun k hk ↦ ?_, ?_⟩
    · obtain ⟨i, -, hi, hi'⟩ := he k hk
      exact (apply_eq_of_mem (isFunction_of_isFunc hg) hi').trans
        (apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm
    rw [apply_eq_of_mem (isFunction_of_isFunc hg) hv]
    exact mem_apply.mpr hB
  rintro ⟨t, ht, he, hv⟩
  have hg := (mem_omegaFunsIn.mp (hsub ht)).2
  refine ⟨t, ht, fun k hk ↦ ?_, _, apply_mem_codomain hg hm, graph hg hm, mem_apply.mp hv⟩
  have hk' := isOrdinal_omega.isTransitive _ hn hk
  exact ⟨_, apply_mem_codomain hf hk', graph hf hk', he k hk ▸ graph hg hk'⟩

end TopologyByExample.Forcing.AgreementThin
