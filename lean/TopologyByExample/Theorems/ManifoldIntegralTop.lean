/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldHomologyRank
public import TopologyByExample.Theorems.FieldTests
public import TopologyByExample.Theorems.HomologyRank
import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.Data.Nat.Factorization.Induction
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The top two integral homology groups of a closed manifold

Top homology of a compact connected CW manifold with trivial first
integral homology is infinite cyclic. Reduction of its generator already
accounts for the entire top line over any prime field, leaving no room
for torsion one degree below.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Module

namespace TopologyByExample.LocalModels.Fundamental

open CWComplexes PrimeCoefficients

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

private theorem reduced_injective (e : SingularHomology ℤ X (n + 1) ≃ₗ[ℤ] ℤ)
    (p : ℕ) [NeZero p] :
    Injective (fun a : ZMod p ↦
      (Submodule.Quotient.mk (e.symm (a.val : ℤ)) : Reduced X (n + 1) p)) := by
  intro x y he
  rw [Submodule.Quotient.eq, LinearMap.mem_range] at he
  obtain ⟨z, hz⟩ := he
  change p • z = e.symm (x.val : ℤ) - e.symm (y.val : ℤ) at hz
  have h := congrArg e hz
  rw [map_nsmul, map_sub, e.apply_symm_apply, e.apply_symm_apply, nsmul_eq_mul] at h
  have hv := congrArg (fun z : ℤ ↦ (z : ZMod p)) h
  simp only [Int.cast_mul, Int.cast_natCast, ZMod.natCast_self, zero_mul, Int.cast_sub,
    ZMod.natCast_zmod_val] at hv
  exact sub_eq_zero.mp hv.symm

private theorem no_torsion_below (e : SingularHomology ℤ X (n + 1) ≃ₗ[ℤ] ℤ)
    (p : ℕ) [hp : Fact p.Prime] (l : SingularHomology (ZMod p) X (n + 1) ≃ₗ[ZMod p] ZMod p)
    (x : SingularHomology ℤ X n) (hx : p • x = 0) : x = 0 := by
  obtain ⟨q⟩ := product_equiv (X := X) p n hp.out.ne_zero
  let r (a : ZMod p) : Reduced X (n + 1) p := Submodule.Quotient.mk (e.symm (a.val : ℤ))
  let f (a : ZMod p) := l (q (0, r a))
  have hi : Injective f := fun _ _ h ↦
    reduced_injective e p (congrArg Prod.snd (q.injective (l.injective h)))
  obtain ⟨a, ha⟩ := Finite.surjective_of_injective hi (l (q (⟨x, hx⟩, 0)))
  exact congrArg (fun w ↦ w.1.val) (q.injective (l.injective ha)).symm

variable [T2Space X]

/-- Integral singular homology vanishes above the manifold dimension. -/
theorem above_dimension_integral (hn : 1 ≤ n)
    (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) {j : ℕ} (hj : n + 1 < j) :
    Subsingleton (SingularHomology ℤ X j) := by
  refine singularHomology_subsingleton_of_fields (by omega) (above_dimension ℚ hn h hj)
    fun p hp ↦ ?_
  have : Fact p.Prime := ⟨hp⟩
  exact above_dimension (ZMod p) hn h (by omega)

/-- Top integral homology of a manifold is torsion-free. -/
theorem top_torsionFree (hn : 1 ≤ n) (h : ∀ x : X, At x (Fin (n + 1) → ℝ))
    (x : SingularHomology ℤ X (n + 1)) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
  refine homology_torsionFree_of_prime_fields (fun p hp ↦ ?_) x k hk hx
  have : Fact p.Prime := ⟨hp⟩
  exact above_dimension (ZMod p) hn h (by omega)

variable [CompactSpace X] [PathConnectedSpace X] [TrivialFirstHomologySpace X]
  [CWComplexSpace X]

/-- If the first integral homology vanishes, the top integral group is infinite cyclic. -/
theorem integral_line (hn : 1 ≤ n) (h : ∀ x : X, At x (Fin (n + 1) → ℝ)) :
    Nonempty (SingularHomology ℤ X (n + 1) ≃ₗ[ℤ] ℤ) := by
  obtain ⟨e⟩ := line_of_trivialFirstHomology ℚ hn h
  have := (cw_compact_finitelyGeneratedHomology (X := X)).fg (n + 1)
  have hb := integralHomology_basis_of_torsionFree n (top_torsionFree hn h)
  rw [e.finrank_eq, finrank_self] at hb
  exact ⟨hb.some.equivFun.trans (LinearEquiv.funUnique (Fin 1) ℤ ℤ)⟩

/-- With vanishing first homology, the integral group immediately below the top has no torsion. -/
theorem below_top_torsionFree (hn : 1 ≤ n) (h : ∀ x : X, At x (Fin (n + 1) → ℝ))
    (x : SingularHomology ℤ X n) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
  obtain ⟨e⟩ := integral_line hn h
  induction k using induction_on_primes with
  | zero => exact (hk rfl).elim
  | one => simpa using hx
  | prime_mul p a hp ih =>
    have : Fact p.Prime := ⟨hp⟩
    obtain ⟨l⟩ := line_of_trivialFirstHomology (ZMod p) hn h
    rw [mul_smul] at hx
    exact ih (right_ne_zero_of_mul hk) (no_torsion_below e p l _ hx)

assert_standard_axioms above_dimension_integral
assert_standard_axioms top_torsionFree
assert_standard_axioms integral_line
assert_standard_axioms below_top_torsionFree

end TopologyByExample.LocalModels.Fundamental
