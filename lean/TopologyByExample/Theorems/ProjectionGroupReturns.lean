/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupOrbits
import all TopologyByExample.Theorems.ProjectionGroups
import all TopologyByExample.Theorems.ProjectionGroupSizes
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Clopen restrictions of orbits under a return hypothesis

Suppose some power of each homeomorphism preserves a given clopen set.
Two of its points in the same ambient orbit can then be matched by a
homeomorphism of the clopen set. This applies both to torsion groups
and to abelian groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IndependentProjection

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem invariant_of_return {A : Set Z} (ha : IsClopen A) (h : Z ≃ₜ Z)
    {n : ℕ} (hn : 0 < n) (he : ∀ z, (h ^ n) z ∈ A ↔ z ∈ A) :
    ∃ D : Set Z, IsClopen D ∧ D ⊆ A ∧ (∀ z, h z ∈ D ↔ z ∈ D) ∧
      ∀ z, (∀ i : ℕ, (h ^ i) z ∈ A) → z ∈ D := by
  let D := ⋂ i ∈ Iio n, (h ^ i) ⁻¹' A
  have hd : IsClopen D := (finite_Iio n).isClopen_biInter
    fun _ _ ↦ ha.preimage (Homeomorph.continuous _)
  have mem (z) : z ∈ D ↔ ∀ i < n, (h ^ i) z ∈ A := mem_iInter₂
  have sub : D ⊆ A := fun z hz ↦ (mem z).mp hz 0 hn
  refine ⟨D, hd, sub, ?_, fun z hz ↦ (mem z).mpr fun i _ ↦ hz i⟩
  intro z
  rw [mem, mem]
  constructor
  · intro ht i hi
    cases i with
    | zero =>
      apply (he z).mp
      obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
      rw [pow_succ, Homeomorph.mul_apply]
      exact ht j (Nat.lt_succ_self j)
    | succ i =>
      rw [pow_succ, Homeomorph.mul_apply]
      exact ht i (Nat.lt_of_succ_lt hi)
  intro ht i hi
  rw [← Homeomorph.mul_apply, ← pow_succ]
  rcases (Nat.succ_le_of_lt hi).eq_or_lt with e | hlt
  · rw [show i + 1 = n from e]
    exact (he z).mpr (ht 0 hn)
  exact ht _ hlt

/-- The image of a point may be realised without leaving the clopen set if both
points lie in it and some positive power preserves the set. -/
theorem localise_return {A : Set Z} (ha : IsClopen A) (h : Z ≃ₜ Z)
    {n : ℕ} (hn : 0 < n) (he : ∀ z, (h ^ n) z ∈ A ↔ z ∈ A)
    {x : Z} (hx : x ∈ A) (hy : h x ∈ A) :
    ∃ k : Z ≃ₜ Z, k x = h x ∧ EqOn k id Aᶜ := by
  by_cases hstep : ∀ i : ℕ, (h ^ i) x ∈ A → (h ^ i) (h x) ∈ A
  · obtain ⟨D, hd, sub, inv, mem⟩ := invariant_of_return ha h hn he
    obtain ⟨k, hk, he'⟩ := extend_restriction hd h inv
    refine ⟨k, hk (mem x ?_), fun z hz ↦ he' (compl_subset_compl.mpr sub hz)⟩
    intro i
    induction i with
    | zero => exact hx
    | succ i ih =>
      rw [pow_succ, Homeomorph.mul_apply]
      exact hstep i ih
  obtain ⟨i, hi, hi'⟩ : ∃ i : ℕ, (h ^ i) x ∈ A ∧ (h ^ i) (h x) ∉ A := by simpa using hstep
  let P := (h ^ i) ⁻¹' A
  let T := (A ∩ P) ∩ h ⁻¹' (A ∩ Pᶜ)
  have hp : IsClopen P := ha.preimage (h ^ i).continuous
  have ht : IsClopen T := (ha.inter hp).inter ((ha.inter hp.compl).preimage h.continuous)
  have hd (z) (hz : z ∈ T) : h z ∉ T := fun hu ↦ hz.2.2 hu.1.2
  refine ⟨clopenSwap h T ht hd, clopenSwap_apply_of_mem _ _ _ _ ⟨⟨hx, hi⟩, hy, hi'⟩, ?_⟩
  exact fun z hz ↦ clopenSwap_apply_of_not_mem _ _ _ _ (fun hu ↦ hz hu.1.1)
    (fun hu ↦ hz (h.apply_symm_apply z ▸ hu.2.1))

/-- An ambient orbit induces just one orbit on every clopen subspace
it meets, provided that every homeomorphism has a positive return time. -/
theorem orbit_of_return {i : X → Z} (hi : IsEmbedding i) (ha : IsClopen (range i))
    (h : Z ≃ₜ Z) {n : ℕ} (hn : 0 < n) (he : ∀ z, (h ^ n) z ∈ range i ↔ z ∈ range i)
    {x y : X} (hxy : h (i x) = i y) : ∃ f : X ≃ₜ X, f x = y := by
  obtain ⟨k, hk, he'⟩ := localise_return ha h hn he (mem_range_self x) ⟨y, hxy.symm⟩
  have hp (z) : k z ∈ range i ↔ z ∈ range i := by
    constructor
    · exact fun hz ↦ by_contra fun hm ↦ hm ((show k z = z from he' hm) ▸ hz)
    · exact fun hz ↦ by_contra fun hm ↦ hm ((k.injective (he' hm)).symm ▸ hz)
  obtain ⟨f, hf⟩ := restrictHomeomorph hi k hp
  exact ⟨f, hi.injective ((hf x).trans (hk.trans hxy))⟩

/-- Finiteness of the orbit set descends along a clopen embedding if each
homeomorphism has a positive power preserving its image. -/
theorem finitelyManyOrbits_of_returns [FinitelyManyOrbitsSpace Z] {i : X → Z}
    (hi : IsEmbedding i) (ha : IsClopen (range i))
    (hr : ∀ h : Z ≃ₜ Z, ∃ n : ℕ, 0 < n ∧ ∀ z, (h ^ n) z ∈ range i ↔ z ∈ range i) :
    FinitelyManyOrbitsSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := Z)
  let u : Quotient (homeoOrbitSetoid X) → Quotient (homeoOrbitSetoid Z) :=
    fun q ↦ Quotient.mk _ (i q.out)
  refine ⟨Finite.of_injective u ?_⟩
  intro q r he
  obtain ⟨h, hh⟩ := Quotient.exact (show Quotient.mk (homeoOrbitSetoid Z) (i q.out) =
    Quotient.mk (homeoOrbitSetoid Z) (i r.out) from he)
  obtain ⟨n, hn, he'⟩ := hr h
  have e := orbit_of_return hi ha h hn he' hh
  exact q.out_eq.symm.trans ((Quotient.sound e).trans r.out_eq)

private theorem finitelyManyOrbits_of_returns_sum [FinitelyManyOrbitsSpace (X ⊕ Y)]
    (hr : ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y),
      ∃ n : ℕ, 0 < n ∧ ∀ z, (h ^ n) z ∈ range Sum.inl ↔ z ∈ range Sum.inl) :
    FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  refine ⟨finitelyManyOrbits_of_returns IsEmbedding.inl isClopen_range_inl hr,
    finitelyManyOrbits_of_returns IsEmbedding.inr (isClopen_range_inr (X := X)) ?_⟩
  intro h
  obtain ⟨n, hn, he⟩ := hr h
  refine ⟨n, hn, fun z ↦ ?_⟩
  rw [← compl_range_inl]
  exact not_congr (he z)

/-- A torsion sum reflects finiteness of the number of orbits to each summand. -/
theorem finitelyManyOrbits_sum_of_torsion [TorsionHomeomorphismGroup (X ⊕ Y)]
    [FinitelyManyOrbitsSpace (X ⊕ Y)] : FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  apply finitelyManyOrbits_of_returns_sum
  intro h
  obtain ⟨n, hn, he⟩ := exists_pow_eq_one h
  exact ⟨n, hn, by rw [he]; exact fun _ ↦ Iff.rfl⟩

/-- An abelian sum reflects finiteness of the number of orbits to each summand. -/
theorem finitelyManyOrbits_sum_of_abelian [AbelianHomeomorphismGroup (X ⊕ Y)]
    [FinitelyManyOrbitsSpace (X ⊕ Y)] : FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  apply finitelyManyOrbits_of_returns_sum
  intro h
  refine ⟨2, by decide, ?_⟩
  rw [pow_two]
  exact (fixedCrossings_of_abelian isClopen_range_inl).square isClopen_range_inl h

end TopologyByExample.IndependentProjection
