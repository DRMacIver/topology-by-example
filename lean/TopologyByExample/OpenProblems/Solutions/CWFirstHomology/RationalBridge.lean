/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Finite integral homology implies vanishing rational homology

After clearing denominators a rational cycle becomes integral. A further positive multiple
is then a boundary, so the original class vanishes over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.CWFirstHomology

open CWComplexes

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem integral_multiple (n : ℕ) (z : ConcreteChain ℚ X n) :
    ∃ k : ℕ, k ≠ 0 ∧ ∃ w : ConcreteChain ℤ X n, castChainIntToRat n w = k • z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨1, one_ne_zero, 0, by simp⟩
  | single s q =>
    refine ⟨q.den, q.den_ne_zero, Finsupp.single s q.num, ?_⟩
    rw [castChainIntToRat_single, Finsupp.smul_single, nsmul_eq_mul, Rat.den_mul_eq_num]
  | add a b ha hb =>
    obtain ⟨k, hk, u, hu⟩ := ha
    obtain ⟨l, hl, v, hv⟩ := hb
    refine ⟨k * l, mul_ne_zero hk hl, l • u + k • v, ?_⟩
    rw [map_add, map_nsmul, hu, map_nsmul, hv, smul_add, smul_smul, smul_smul, Nat.mul_comm l]

private theorem rational_cycle_zero (m : ℕ) [Finite (SingularHomology ℤ X (m + 1))]
    (z : concreteZSucc ℚ X m) :
    (Submodule.Quotient.mk z : ConcreteHSucc ℚ X m) = 0 := by
  obtain ⟨k, hk, w, hw⟩ := integral_multiple (m + 1) z.val
  have hw' : w ∈ concreteZSucc ℤ X m := by
    apply LinearMap.mem_ker.mpr
    apply castChainIntToRat_injective m
    rw [← concreteBoundary_castChainIntToRat, hw, map_nsmul, LinearMap.mem_ker.mp z.property,
      smul_zero, map_zero]
  let c : ConcreteHSucc ℤ X m := Submodule.Quotient.mk ⟨w, hw'⟩
  have : Finite (ConcreteHSucc ℤ X m) :=
    Finite.of_equiv _ (singularHomologySuccEquivConcrete ℤ X m).toEquiv
  have hc := addOrderOf_nsmul_eq_zero c
  unfold c at hc
  rw [← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff] at hc
  change addOrderOf c • w - 0 ∈ LinearMap.range (concreteBoundary ℤ X (m + 1)) at hc
  rw [sub_zero] at hc
  obtain ⟨b, hb⟩ := hc
  apply (smul_eq_zero_iff_right (Nat.cast_ne_zero (R := ℚ) |>.mpr hk)).mp
  apply (smul_eq_zero_iff_right (Nat.cast_ne_zero (R := ℚ) |>.mpr (addOrderOf_pos c).ne')).mp
  rw [Nat.cast_smul_eq_nsmul, Nat.cast_smul_eq_nsmul,
    ← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_smul,
    ← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff]
  change addOrderOf c • k • z.val - 0 ∈ LinearMap.range (concreteBoundary ℚ X (m + 1))
  refine ⟨castChainIntToRat (m + 2) b, ?_⟩
  rw [concreteBoundary_castChainIntToRat, hb, map_nsmul, hw, sub_zero]

/-- Finite integral singular homology in any degree forces rational homology to vanish
in that degree. -/
theorem rational_subsingleton_of_finite (n : ℕ) [Finite (SingularHomology ℤ X n)] :
    Subsingleton (SingularHomology ℚ X n) := by
  cases n with
  | zero =>
    cases isEmpty_or_nonempty X with
    | inl h => exact TopologyByExample.isEmpty_singularHomology_subsingleton ℚ 0
    | inr h =>
      obtain ⟨x⟩ := h
      let e := TopologyByExample.pathConnectedSingularHomologyZeroEquiv (X := PUnit.{u + 1}) ℤ
      let f := ContinuousMap.const PUnit.{u + 1} x
      have : Finite ℤ := Finite.of_injective (fun a ↦ singularHomologyMap ℤ f 0 (e.symm a))
        (by
          intro a b h
          have he := congrArg (singularHomologyZeroAug ℤ X) h
          rw [singularHomologyZeroAug_naturality, singularHomologyZeroAug_naturality] at he
          exact e.symm.injective (e.injective he))
      exact (not_finite ℤ).elim
  | succ m =>
    let e := singularHomologySuccEquivConcrete ℚ X m
    have hz (a : SingularHomology ℚ X (m + 1)) : e a = 0 := by
      obtain ⟨z, h⟩ := Submodule.Quotient.mk_surjective _ (e a)
      exact h.symm.trans (rational_cycle_zero m z)
    exact ⟨fun a b ↦ e.injective ((hz a).trans (hz b).symm)⟩

end TopologyByExample.CWFirstHomology
