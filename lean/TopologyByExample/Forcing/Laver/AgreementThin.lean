/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementThinDiagonal
public import TopologyByExample.Forcing.Laver.AgreementThinPartition
public import TopologyByExample.Forcing.Laver.AgreementThinRealise
public import TopologyByExample.Forcing.Laver.AgreementThinWidth

/-!
# Internal thinning against bounded lists

Thin a set of coordinates so that only boundedly many members of a
family with separated coordinate classes meet a prescribed list infinitely often.
All choices of sets and the injection witnessing the bound belong to
the given transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.AgreementThin

open TransitiveModel Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X S A : ZFSet.{u}}

/-- Suppose distinct members of `X` admit a separating coordinate such
that their entire coordinate classes differ at all later coordinates.
A list of width at most `b` then has at most `b` frequent hitters after
passing to an infinite subset of the coordinates in the model. -/
theorem thin {b : ZFSet.{u}} (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hS : S ∈ M) (hinf : IsInfiniteSubOmega S) (hA : A ∈ M) (hb : b ∈ ZFSet.omega)
    (hw : ∀ m ∈ S, HasInjectionIn M (apply A m) b) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C b ∧
        ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ m ∈ T, N ⊆ m → apply x m ∉ apply A m := by
  obtain ⟨T, hT, hTS, hTi, hd⟩ := diagonal (R := Same X A) (delta0_same hX hA) hS hinf
    fun _ hp _ hi _ hn ↦ homogeneous hX hA hsub hbd hp hi hn
  have hC : frequent X A T ⊆ M := fun _ h ↦ trans hX h.1
  obtain ⟨C, hcm, he, hc⟩ := realise_bounded hC hb
    fun _ ↦ width hsub hsep hTi hd (fun _ hm ↦ hw _ (hTS hm))
  refine ⟨T, hT, hTS, hTi, C, hcm, fun _ h ↦ ((he _).mp h).1, hc, fun x hx hxC ↦ ?_⟩
  have hv : ¬ ∃ᶠ i : ℕ in atTop, zfNat i ∈ T ∧ apply x (zfNat i) ∈ apply A (zfNat i) :=
    fun h ↦ hxC ((he x).mpr ⟨hx, h⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hv)
  refine ⟨_, zfNat_mem_omega N, fun m hm hnm hhit ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hTi.1 hm)
  exact hN i (zfNat_subset_iff.mp hnm) ⟨hm, hhit⟩

end TopologyByExample.Forcing.AgreementThin
