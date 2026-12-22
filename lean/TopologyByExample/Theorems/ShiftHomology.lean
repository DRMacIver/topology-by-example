/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftCyclic
public import TopologyByExample.Theorems.ShiftFills
public import TopologyByExample.Theorems.MarkedSingularChains
public import TopologyByExample.Theorems.SingularHomologyHurewicz
import Mathlib.Algebra.Group.Equiv.TypeTags

/-!
# Integral homology of a cyclic extension with diagonal conjugations

Conjugation to the diagonal kills every stage in the abelianization, leaving
the infinite cyclic quotient. In higher degrees we use the cyclic extension
lemma to fill marked cycles modulo translation, then forget the markings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes CWComplexes.CyclicChains

universe u

private theorem kills_kernel {G A : Type*} [Group G] [CommGroup A]
    (T : ShiftExtension G) (f : G →* A) {g : G} (hg : g ∈ T.p.ker) : f g = 1 := by
  obtain ⟨i, hi⟩ := (T.exhaust g).mp hg
  have step (a : G) : f (a * g * a⁻¹) = f g := by
    rw [map_mul, map_mul, map_inv, mul_comm (f a), mul_assoc, mul_inv_cancel, mul_one]
  have h := congrArg f (T.diag i g hi)
  rw [step, map_mul, step] at h
  exact mul_left_cancel (h.symm.trans (mul_one _).symm)

/-- The infinite cyclic projection of a shift extension induces an isomorphism
from the abelianization of any group isomorphic to that extension. -/
theorem shift_abelianization {G H : Type*} [Group G] [Group H] (e : G ≃* H)
    (T : ShiftExtension G) : Nonempty (Group.Abelianization H ≃* Multiplicative ℤ) := by
  let q := T.p.comp e.symm.toMonoidHom
  let F : Group.Abelianization H →* Multiplicative ℤ := Group.Abelianization.lift q
  refine ⟨MulEquiv.ofBijective F ⟨?_, ?_⟩⟩
  · rw [injective_iff_map_eq_one]
    intro z hz
    obtain ⟨y, rfl⟩ := Group.Abelianization.surjective_of H z
    have hg : e.symm y ∈ T.p.ker := hz
    have h := kills_kernel T (Group.Abelianization.of.comp e.toMonoidHom) hg
    simpa using h
  · intro z
    refine ⟨Group.Abelianization.of (e (T.s ^ z.toAdd)), ?_⟩
    apply Multiplicative.toAdd.injective
    simp [F, q, Group.Abelianization.lift_apply_of, map_zpow, T.step]

/-- Degree one integral homology is infinite cyclic. -/
theorem shift_first {G X : Type u} [Group G] [TopologicalSpace X] [PathConnectedSpace X]
    (x : X) (e : G ≃* FundamentalGroup X x) (T : ShiftExtension G) :
    Nonempty (SingularHomology ℤ X 1 ≃ₗ[ℤ] ℤ) := by
  obtain ⟨a⟩ := shift_abelianization e T
  exact ⟨(AddEquiv.toMultiplicative.symm ((hurewiczH1 x).symm.trans a)).toIntLinearEquiv⟩

private theorem properties {X : Type u} [TopologicalSpace X] [PathConnectedSpace X]
    (e : SingularHomology ℤ X 1 ≃ₗ[ℤ] ℤ)
    (hv : ∀ n, Subsingleton (SingularHomology ℤ X (n + 2))) :
    FinitelyGeneratedHomologySpace X ∧ TorsionFreeHomologySpace X := by
  let e₀ := pathConnectedSingularHomologyZeroEquiv ℤ (X := X)
  have tf {m} (f : SingularHomology ℤ X m ≃ₗ[ℤ] ℤ)
      (x : SingularHomology ℤ X m) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
    apply f.injective
    have h := congrArg f hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at h
    rw [map_zero]
    exact (mul_eq_zero.mp h).resolve_left (Int.ofNat_ne_zero.mpr hk)
  refine ⟨⟨⟨2, ?_⟩, ?_⟩, ⟨?_⟩⟩
  · intro m hm
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hm
    exact hv n
  · intro m
    match m with
    | 0 => exact Module.Finite.equiv e₀.symm
    | 1 => exact Module.Finite.equiv e.symm
    | n + 2 =>
      exact Module.Finite.of_surjective (0 : ℤ →ₗ[ℤ] SingularHomology ℤ X (n + 2))
        fun x ↦ ⟨0, (hv n).elim _ x⟩
  · intro m
    match m with
    | 0 => exact tf e₀
    | 1 => exact tf e
    | n + 2 => exact fun x _ _ _ ↦ (hv n).elim x 0

/-- All integral homology in degrees at least two vanishes for a classifying
space of a shift extension. -/
theorem shift_higher {G X : Type u} [Group G] [TopologicalSpace X] [PathConnectedSpace X]
    [AsphericalSpace X] (x : X) (e : G ≃* FundamentalGroup X x) (T : ShiftExtension G) :
    ∀ n, Subsingleton (SingularHomology ℤ X (n + 2)) := by
  apply AveragedCones.of_marked_chains x e
  intro A _ _ d dd de h0 hp π onto orb proj
  have ker (n) (z : A n →₀ ℤ) : project (π n) z = 0 ↔ z ∈ rels (⊤ : Subgroup G) (A n) :=
    project_eq_zero_iff (π n) (onto n) (fun a b ↦ by simpa using orb n a b) z
  intro m
  let n := m + 1
  refine ⟨fun a b ↦ sub_eq_zero.mp ?_⟩
  let E := singularHomologySuccEquivConcrete ℤ X n
  apply E.injective
  obtain ⟨w, hw⟩ := (concreteBSucc ℤ X n).mkQ_surjective (E (a - b))
  rw [map_zero, ← hw, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  obtain ⟨z, hz⟩ := project_surjective _ (onto (n + 1)) w.val
  have hc : d n z ∈ rels (⊤ : Subgroup G) (A n) := by
    rw [← ker, ← proj, hz]
    exact w.property
  obtain ⟨v, hv⟩ := shift_fills A d dd de T (kernel_fills A d dd de h0 hp T) m z hc
  have he := (ker _ _).mpr hv
  rw [map_sub, hz, ← proj, sub_eq_zero] at he
  exact ⟨project (π (n + 2)) v, Subtype.ext he.symm⟩

/-- A classifying space of a shift extension has finitely generated
torsion-free integral homology. -/
theorem shift_homology {G X : Type u} [Group G] [TopologicalSpace X] [PathConnectedSpace X]
    [AsphericalSpace X] (x : X) (e : G ≃* FundamentalGroup X x) (T : ShiftExtension G) :
    FinitelyGeneratedHomologySpace X ∧ TorsionFreeHomologySpace X :=
  properties (shift_first x e T).some (shift_higher x e T)

end TopologyByExample.Copies
