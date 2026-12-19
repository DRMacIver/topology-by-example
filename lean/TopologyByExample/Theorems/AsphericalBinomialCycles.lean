/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSingularChains
public import TopologyByExample.Theorems.AbelianCoverRanks
import Mathlib.GroupTheory.FiniteAbelian.Basic

/-!
# Binomial ranks for aspherical spaces with finitely generated abelian fundamental group

Choose generators of the free factor and start with the finite kernel of
the projection to that factor. For torsion-free groups the resulting
cycles give integral bases and vanish beyond the rank of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.AveragedCones

open CWComplexes CWComplexes.CyclicChains

universe u

variable {G : Type u} [CommGroup G] {ι : Type}

private def groupSteps (f : Additive G →+ (ι → ℤ)) (s : Finset ι) : Subgroup G where
  carrier := {t | ∀ j ∉ s, f (.ofMul t) j = 0}
  one_mem' := by simp
  mul_mem' := by
    intro t u ht hu j hj
    simp [ht j hj, hu j hj]
  inv_mem' := by
    intro t ht j hj
    simp [ht j hj]

private theorem step_insert [DecidableEq ι] (f : Additive G →+ (ι → ℤ)) (hf : Surjective f)
    (s : Finset ι) (i : ι) (hi : i ∉ s) :
    ∃ g, BasisStep (groupSteps f s) (groupSteps f (insert i s)) g := by
  obtain ⟨a, ha⟩ := hf (Pi.single i 1)
  refine ⟨a.toMul, ?_, ?_, ?_, ?_⟩
  · exact fun t ht j hj ↦ ht j (fun h ↦ hj (Finset.mem_insert_of_mem h))
  · intro j hj
    change f a j = 0
    rw [ha, Pi.single_eq_of_ne (show j ≠ i from fun he ↦ hj (Finset.mem_insert.mpr (.inl he)))]
  · intro t ht
    let z := f (.ofMul t) i
    refine ⟨z, t * (a.toMul ^ z)⁻¹, fun j hj ↦ ?_, by simp⟩
    by_cases he : j = i
    · subst j
      simp [ha, z]
    simp [ha, Pi.single_eq_of_ne he, ht j (by simp [he, hj])]
  · intro k l t ht he
    have h := congrArg (fun b : G ↦ f (.ofMul b) i) he
    simpa [ha, ht i hi] using h

private theorem coordinate_maps [Group.FG G] :
    ∃ (ι : Type) (_ : Fintype ι) (f : Additive G →+ (ι → ℤ)), Surjective f ∧
      Finite (groupSteps f ∅) := by
  obtain ⟨I, J, _, _, p, hp, e, ⟨E⟩⟩ := CommGroup.equiv_free_prod_prod_multiplicative_zmod G
  have : ∀ i, NeZero (p i ^ e i) := fun i ↦ ⟨pow_ne_zero _ (hp i).ne_zero⟩
  let f : Additive G →+ (J → ℤ) :=
    { toFun := fun t j ↦ ((E t.toMul).1 j).toAdd
      map_zero' := by ext; simp
      map_add' := by intros; ext; simp }
  refine ⟨J, inferInstance, f, ?_, ?_⟩
  · intro b
    exact ⟨.ofMul (E.symm (fun i ↦ .ofAdd (b i), 1)), by ext; simp [f]⟩
  apply Finite.of_injective (fun t : groupSteps f ∅ ↦ (E t.val).2)
  intro t v h
  apply Subtype.ext
  apply E.injective
  refine Prod.ext (funext fun j ↦ ?_) h
  exact (t.property j (Finset.notMem_empty _)).trans (v.property j (Finset.notMem_empty _)).symm

variable {X : Type u} [TopologicalSpace X] [PathConnectedSpace X]

/-- In an aspherical space with finitely generated abelian fundamental group,
the integral homology has independent families of binomial sizes, spanning up
to a common multiplier. The multiplier is one for torsion-free groups. -/
theorem binomial_cycles [AsphericalSpace X] [hc : AbelianFundamentalGroupSpace X]
    (x : X) [Group.FG (FundamentalGroup X x)] :
    ∃ r m : ℕ, m ≠ 0 ∧ (r = 0 → Finite (FundamentalGroup X x)) ∧
      (TorsionFreeFundamentalGroupSpace X → m = 1) ∧
      ∀ n, MultipleBasis X n (r.choose (n + 1)) m := by
  classical
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hc.out x }
  obtain ⟨ι, _, f, hf, hfin⟩ := coordinate_maps (G := FundamentalGroup X x)
  have ht : groupSteps f Finset.univ = ⊤ := eq_top_iff.mpr fun _ _ i hi ↦
    (hi (Finset.mem_univ i)).elim
  apply of_marked_chains x (MulEquiv.refl _)
  intro A _ _ d dd de h0 hp π onto orb proj
  obtain ⟨m, hm, h1, h⟩ := basis_of_steps A d dd de h0 hp π onto orb proj
    (groupSteps f) (step_insert f hf) ht
  refine ⟨Fintype.card ι, m, hm, ?_, ?_, h⟩
  · intro hr
    have hem : (Finset.univ : Finset ι) = ∅ :=
      Finset.card_eq_zero.mp (by rw [Finset.card_univ, hr])
    rw [hem] at ht
    rw [ht] at hfin
    exact Finite.of_injective (fun g ↦ (⟨g, Subgroup.mem_top g⟩ : (⊤ : Subgroup
      (FundamentalGroup X x)))) (fun _ _ he ↦ congrArg Subtype.val he)
  intro htf
  apply h1
  have hs : Subsingleton (groupSteps f ∅) := by
    have eq_one (a : groupSteps f ∅) : a = 1 := by
      apply Subtype.ext
      exact htf.out x a.val (orderOf a) (orderOf_pos a).ne'
        (congrArg Subtype.val (pow_orderOf_eq_one a))
    exact ⟨fun a b ↦ (eq_one a).trans (eq_one b).symm⟩
  exact Nat.card_eq_one_iff_unique.mpr ⟨hs, inferInstance⟩

omit [PathConnectedSpace X] in
private theorem integral_basis {n r : ℕ} (h : MultipleBasis X n r 1) :
    ∃ (S : Type) (_ : Fintype S), Fintype.card S = r ∧
      Nonempty ((S → ℤ) ≃ₗ[ℤ] SingularHomology ℤ X (n + 1)) := by
  obtain ⟨S, _, hS, L, hL, hi, hs⟩ := h
  let F := (concreteBSucc ℤ X n).mkQ.comp
    (L.codRestrict (concreteZSucc ℤ X n) (fun a ↦ LinearMap.mem_ker.mpr (hL a)))
  have hF : Bijective F := by
    constructor
    · apply (injective_iff_map_eq_zero _).mpr
      intro a ha
      apply hi
      rw [LinearMap.comp_apply, Submodule.mkQ_apply, ← Submodule.Quotient.mk_zero,
        concreteHSucc_mk_eq_iff] at ha
      simpa only [LinearMap.codRestrict_apply, ZeroMemClass.coe_zero, sub_zero] using ha
    intro z
    obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ z
    obtain ⟨a, ha⟩ := hs _ (LinearMap.mem_ker.mp w.property)
    refine ⟨a, ?_⟩
    rw [LinearMap.comp_apply, Submodule.mkQ_apply, eq_comm, concreteHSucc_mk_eq_iff]
    rwa [one_smul] at ha
  exact ⟨S, inferInstance, hS, ⟨(LinearEquiv.ofBijective F hF).trans
    (singularHomologySuccEquivConcrete ℤ X n).symm⟩⟩

/-- The positive-dimensional integral homology groups have free bases
of binomial sizes when the fundamental group is free abelian of finite rank. -/
theorem integral_binomial [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    [hf : FinitelyGeneratedFundamentalGroupSpace X] [ht : TorsionFreeFundamentalGroupSpace X] :
    ∃ r : ℕ, ∀ n, ∃ (S : Type) (_ : Fintype S), Fintype.card S = r.choose (n + 1) ∧
      Nonempty ((S → ℤ) ≃ₗ[ℤ] SingularHomology ℤ X (n + 1)) := by
  let x := Classical.arbitrary X
  have := hf.out x
  obtain ⟨r, m, -, -, h1, h⟩ := binomial_cycles x
  rw [h1 ht] at h
  exact ⟨r, fun n ↦ integral_basis (h n)⟩

omit [PathConnectedSpace X] in
/-- An aspherical path-connected space with finitely generated torsion-free
abelian fundamental group has finitely generated total homology. -/
theorem fg_homology [PathPreconnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] [TorsionFreeFundamentalGroupSpace X] :
    FinitelyGeneratedHomologySpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact subsingleton_finitelyGeneratedHomology
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨r, hr⟩ := integral_binomial (X := X)
  refine ⟨⟨r + 1, ?_⟩, ?_⟩
  · rintro (_ | n) hn
    · omega
    obtain ⟨S, _, hS, ⟨e⟩⟩ := hr n
    rw [Nat.choose_eq_zero_of_lt hn, Fintype.card_eq_zero_iff] at hS
    exact e.symm.injective.subsingleton
  rintro (_ | n)
  · exact Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X).symm
  obtain ⟨S, _, -, ⟨e⟩⟩ := hr n
  exact Module.Finite.equiv e

end TopologyByExample.AveragedCones
