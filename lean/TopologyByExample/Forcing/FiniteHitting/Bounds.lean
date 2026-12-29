/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.ClosureOrdinals
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Testing infinite sets by countable initial segments

Fix an enumeration `F` of the ground reals `R` of length `ω₁`. A real passes an
ordinal if it meets every infinite set listed before it. A test for a new set
is an ordinal such that every ground real passing it meets the set. A single
test suffices for any countable family of tested sets. All parameters used in
the regularity argument belong to the current model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

/-- `B` meets every infinite set listed before `η`. -/
def Passes (F η B : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ η, IsInfiniteSubOmega (apply F ξ) → ∃ i ∈ apply F ξ, i ∈ B

/-- Passing the tests up to `η` guarantees that the ground real meets `A`. -/
def Tests (R F η A : ZFSet.{u}) : Prop :=
  ∀ B ∈ R, Passes F η B → ∃ i ∈ A, i ∈ B

/-- Every infinite subset of `ω` in the current model admits a countable test. -/
structure Tested (V : Set ZFSet.{u}) [TransitiveModel V] (R F : ZFSet.{u}) : Prop where
  reals : R ∈ V
  enum : F ∈ V
  test : ∀ A ∈ V, IsInfiniteSubOmega A → ∃ η ∈ aleph1In V, Tests R F η A

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R F I η θ A : ZFSet.{u}}

theorem Tests.mono (h : Tests R F η A) (hs : η ⊆ θ) : Tests R F θ A :=
  fun B hB hP ↦ h B hB fun ξ hξ ↦ hP ξ (hs hξ)

/-- The enumeration supplies its own tests in the ground model. -/
theorem tested_of_surjection (hR : R ∈ V) (hF : F ∈ V) (hf : IsSurjection (aleph1In V) R F)
    (hs : ∀ A ∈ V, IsInfiniteSubOmega A → A ∈ R) : Tested V R F := by
  refine ⟨hR, hF, fun A hA hi ↦ ?_⟩
  obtain ⟨ξ, hξ, h⟩ := hf.2 _ (hs A hA hi)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf.1) h] at hi ⊢
  exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ hξ, fun _ _ hP ↦ hP ξ (ZFSet.mem_insert _ _) hi⟩

/-- One countable test works for all infinite members of a countable family. -/
theorem Tested.uniform (h : Tested V R F) (hI : I ∈ V) (hc : IsCountableIn V I)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0))) :
    ∃ η ∈ aleph1In V, ∀ i ∈ I, IsInfiniteSubOmega (W i) → Tests R F η (W i) := by
  have hR := h.reals
  have hF := h.enum
  let P (i θ) := IsInfiniteSubOmega (W i) → Tests R F θ (W i)
  have hd : Definable2 V P := by
    unfold P Tests Passes IsInfiniteSubOmega
    zfdef [hW, hW.shift]
  have he : ∀ i ∈ I, ∃ θ ∈ aleph1In V, P i θ := by
    intro i hi
    by_cases ha : IsInfiniteSubOmega (W i)
    · obtain ⟨θ, hθ, ht⟩ := h.test _ (hW.mem (fun _ ↦ i) (fun _ ↦ trans hI hi)) ha
      exact ⟨θ, hθ, fun _ ↦ ht⟩
    · exact ⟨_, omega_mem_aleph1In, fun hh ↦ (ha hh).elim⟩
  obtain ⟨η, hη, hb⟩ := MillerReflect.regular_bound aleph1In_mem
    isRegularCardinalIn_aleph1In omega_mem_aleph1In hI hc hd he
  refine ⟨η, hη, fun i hi h' ↦ ?_⟩
  obtain ⟨θ, hθ, ht⟩ := hb i hi
  exact (ht h').mono ((isOrdinal_aleph1In.mem hη).isTransitive _ hθ)

end TopologyByExample.FiniteHitting
