/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.AgreementIn
public import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# A nested-sequence form of Borel's conjecture inside a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A nested family of at most ℵ₁ sequences bounded by the identity is countable
if, after each reindexing, two predictors together hit each sequence infinitely often.
The cardinal bounds, functions and predictors are internal to the model. -/
def BorelIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ omegaFunsIn M → HasInjectionIn M X (aleph1In M) →
    (∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) →
    (∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
      apply x j = apply y j → apply x i = apply y i) →
    (∀ f ∈ omegaFunsIn M, ∃ g ∈ omegaFunsIn M, ∃ h ∈ omegaFunsIn M,
      ∀ x ∈ X, ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        N ⊆ n ∧ (apply x (apply f n) = apply g n ∨ apply x (apply f n) = apply h n)) →
    IsCountableIn M X

namespace BorelIn

/-- Sparse agreement suffices. Nestedness separates entire coordinate classes.
Taking both exceptional sets covers the family by an internally countable union. -/
theorem of_sparseAgreement {M : Set ZFSet.{u}} [TransitiveModel M] (h : SparseAgreementIn M) :
    BorelIn M := by
  intro X hXM hX hc hb hn hh
  have hsep (x) (hx : x ∈ X) (y) (hy : y ∈ X) (hxy : x ≠ y) :
      ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X, apply t k = apply x k →
        apply u k = apply y k → ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i := by
    have he : ∃ k ∈ ZFSet.omega, apply x k ≠ apply y k := by
      by_contra! hall
      apply hxy
      refine (funGraph_apply_eq (mem_omegaFunsIn.mp (hX hx)).2).symm.trans ?_
      refine Eq.trans ?_ (funGraph_apply_eq (mem_omegaFunsIn.mp (hX hy)).2)
      exact congrArg (funGraph ZFSet.omega) (funext fun i => hall i.val i.property)
    obtain ⟨k, hk, hne⟩ := he
    refine ⟨k, hk, fun t ht u hu htx huy i hi hki heq => hne ?_⟩
    exact htx.symm.trans ((hn t ht u hu k hk i hi hki heq).trans huy)
  obtain ⟨f, hf, ha⟩ := h X hXM hX hc hb hsep
  obtain ⟨g, hg, r, hr, hall⟩ := hh f hf
  obtain ⟨C, hC, hcC, hnoC⟩ := ha g hg
  obtain ⟨D, hD, hcD, hnoD⟩ := ha r hr
  refine isCountableIn_of_subset hXM (TransitiveModel.union_mem hC hD) ?_
    (isCountableIn_union hC hD hcC hcD)
  intro x hx
  rw [ZFSet.mem_union]
  by_contra! hne
  obtain ⟨N, hN, hNg⟩ := hnoC x hx hne.1
  obtain ⟨P, hP, hPr⟩ := hnoD x hx hne.2
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hP
  obtain ⟨n, hw, hmn, heq⟩ := hall x hx _ (zfNat_mem_omega (max i j))
  exact heq.elim (hNg n hw (fun _ h => hmn (zfNat_subset_iff.mpr (le_max_left i j) h)))
    (hPr n hw (fun _ h => hmn (zfNat_subset_iff.mpr (le_max_right i j) h)))

end BorelIn

end TopologyByExample.Forcing
