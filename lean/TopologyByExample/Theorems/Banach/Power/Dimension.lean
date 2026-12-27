/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Arbitrary
public import Mathlib.LinearAlgebra.StdBasis

/-!
# Finite dimension of powers

For nonempty powers of a nonzero vector space, finite dimension
requires both a finite index and a finite-dimensional factor. The
finrank formula also holds in the degenerate and infinite cases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

variable {I : Type u} {E : Type w} [AddCommGroup E] [Module ℝ E]

/-- For a product of nonzero vector spaces to be finite-dimensional, the
index must be finite and every factor must be finite-dimensional. -/
theorem finiteDimensional_pi_iff {X : I → Type w}
    [∀ i, AddCommGroup (X i)] [∀ i, Module ℝ (X i)] [∀ i, Nontrivial (X i)] :
    FiniteDimensional ℝ (∀ i, X i) ↔ Finite I ∧ ∀ i, FiniteDimensional ℝ (X i) := by
  classical
  constructor
  · intro h
    choose x hx using fun i ↦ exists_ne (0 : X i)
    have hli := Pi.linearIndependent_single (R := ℝ) (fun i (_ : Unit) ↦ x i)
      (fun i ↦ by simp [hx])
    have hi := (lt_aleph0_iff_finite.mp hli.lt_aleph0_of_finiteDimensional)
    refine ⟨Finite.of_injective (fun i : I ↦ (⟨i, ()⟩ : Σ _ : I, Unit))
      (fun _ _ he ↦ congrArg Sigma.fst he), fun i ↦ ?_⟩
    exact FiniteDimensional.of_injective (LinearMap.single ℝ X i)
      (fun _ _ he ↦ by simpa using congrFun he i)
  rintro ⟨h, ht⟩
  let := Fintype.ofFinite I
  infer_instance

theorem finiteDimensional_power_iff [Nonempty I] [Nontrivial E] :
    FiniteDimensional ℝ (I → E) ↔ Finite I ∧ FiniteDimensional ℝ E := by
  simp only [finiteDimensional_pi_iff, forall_const]

theorem infiniteDimensional_power_iff :
    ¬ FiniteDimensional ℝ (I → E) ↔
      Nonempty I ∧ Nontrivial E ∧ (Infinite I ∨ ¬ FiniteDimensional ℝ E) := by
  cases isEmpty_or_nonempty I
  · exact iff_of_false (not_not_intro inferInstance) fun h ↦ isEmptyElim h.1.some
  cases subsingleton_or_nontrivial E
  · exact iff_of_false (not_not_intro inferInstance) fun h ↦
      not_nontrivial_iff_subsingleton.mpr inferInstance h.2.1
  rw [finiteDimensional_power_iff, not_and_or, not_finite_iff_infinite]
  exact ⟨fun h ↦ ⟨inferInstance, inferInstance, h⟩, fun h ↦ h.2.2⟩

theorem finrank_power (I : Type u) (E : Type w) [AddCommGroup E] [Module ℝ E] :
    Module.finrank ℝ (I → E) = Nat.card I * Module.finrank ℝ E := by
  cases isEmpty_or_nonempty I
  · simp [Module.finrank_zero_of_subsingleton]
  cases subsingleton_or_nontrivial E
  · simp [Module.finrank_zero_of_subsingleton]
  by_cases h : FiniteDimensional ℝ (I → E)
  · obtain ⟨hi, ht⟩ := finiteDimensional_power_iff.mp h
    let := Fintype.ofFinite I
    simp [Module.finrank_pi_fintype, Nat.card_eq_fintype_card]
  rw [Module.finrank_of_not_finite h]
  rcases (infiniteDimensional_power_iff.mp h).2.2 with hi | hi
  · simp
  simp [Module.finrank_of_not_finite hi]

end TopologyByExample.Banach
