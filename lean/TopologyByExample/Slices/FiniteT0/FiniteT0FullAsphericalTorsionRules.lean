/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Slices.FiniteT0.BundlePart04
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Slices.FiniteT0.FiniteT0FullAsphericalTorsionTorus

/-!
# Exclusion rules for aspherical finite spaces

The finite-space search uses the following consequences of Hatcher's Proposition 2.45 for
aspherical finite T₀ spaces:

* aspherical spaces have torsion-free fundamental groups;
* finite torsion-free fundamental groups are trivial, so they are abelian and the first
  homology vanishes;
* with abelian fundamental groups, integral homology is torsion-free;
* a connected one with infinite abelian fundamental group has Euler characteristic zero;
* with finite fundamental groups the components are acyclic, so a nonempty one has nonzero
  Euler characteristic and a connected nonempty one is acyclic.

Each is stated as an exclusion rule over the coordinates of the finite-space study.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory CategoryTheory.Limits Set Topology

namespace TopologyByExample.FinitePoset

universe u

section Lemmas

variable {X : Type u} [TopologicalSpace X]

/-- A finite T₀ space is locally path-connected. -/
theorem locallyPathConnectedSpace_of_finite [Finite X] [T0Space X] :
    LocallyPathConnectedSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  infer_instance

/-- A connected nonempty finite T₀ space is path-connected. -/
theorem pathConnectedSpace_of_finite [Finite X] [T0Space X] (hc : PreconnectedSpace X)
    (hne : Nonempty X) : PathConnectedSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : PathPreconnectedSpace X := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr hc
  exact PathPreconnectedSpace.pathConnectedSpace

/-- A path-connected space with trivial fundamental groups is simply connected. -/
theorem simplyConnectedSpace_of_subsingleton [PathConnectedSpace X]
    (h : ∀ x : X, Subsingleton (FundamentalGroup X x)) : SimplyConnectedSpace X := by
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  have h1 : FundamentalGroup.fromPath ⟦γ⟧ = (1 : FundamentalGroup X x) := (h x).elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath h1)

/-- The path components of a locally path-connected space with trivial fundamental groups are
simply connected. -/
theorem simplyConnectedSpace_pathComponent [LocallyPathConnectedSpace X]
    (h : ∀ x : X, Subsingleton (FundamentalGroup X x)) (x : X) :
    SimplyConnectedSpace (pathComponent x) := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  refine simplyConnectedSpace_of_subsingleton fun y ↦ ?_
  let e := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y
    ⟨x, mem_pathComponent_self x⟩).trans (FiniteT0.pathComponentFundamentalGroupEquiv x)
  exact e.injective.subsingleton

/-- A finite space whose fundamental groups are trivial has trivial first homology. -/
theorem trivialFirstHomologySpace_of_subsingleton [Finite X] [T0Space X]
    (h : ∀ x : X, Subsingleton (FundamentalGroup X x)) : TrivialFirstHomologySpace X := by
  let := locallyPathConnectedSpace_of_finite (X := X)
  refine ⟨FiniteT0.singularHomology_subsingleton_of_pathComponent ℤ 1 fun x ↦ ?_⟩
  let := simplyConnectedSpace_pathComponent h x
  exact (simplyConnected_trivialFirstHomology (X := pathComponent x)).out

/-- Finite torsion-free groups are trivial. -/
theorem subsingleton_fundamentalGroup_of_finite_of_torsionFree
    [hF : FiniteFundamentalGroupSpace X] [hT : TorsionFreeFundamentalGroupSpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  let := hF.out x
  refine ⟨fun a b ↦ ?_⟩
  have h (g : FundamentalGroup X x) : g = 1 :=
    hT.out x g (orderOf g) (orderOf_pos g).ne' (pow_orderOf_eq_one g)
  rw [h a, h b]

/-- The path components of an aspherical finite T₀ space with finite fundamental groups have
trivial rational homology in positive degrees. -/
theorem subsingleton_rationalHomology_pathComponent [Finite X] [T0Space X]
    [hA : AsphericalSpace X] [FiniteFundamentalGroupSpace X] (x : X) (n : ℕ) :
    Subsingleton (SingularHomology ℚ (pathComponent x) (n + 1)) := by
  let := locallyPathConnectedSpace_of_finite (X := X)
  let := simplyConnectedSpace_pathComponent (fun y ↦
    let := FiniteFundamentalGroupSpace.out (X := X) y
    subsingleton_fundamentalGroup_of_aspherical_of_finite y) x
  exact ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_succ_of_simplyConnected_aspherical
      (asphericalSpace_of_isClopen (IsClopen.pathComponent x) hA) ℚ n)

/-- An aspherical nonempty finite T₀ space with finite fundamental groups has nonzero Euler
characteristic: it is the number of path components. -/
theorem not_eulerCharacteristicZeroSpace_of_aspherical_finite [Finite X] [T0Space X]
    [AsphericalSpace X] [FiniteFundamentalGroupSpace X] (hne : Nonempty X) :
    ¬ EulerCharacteristicZeroSpace X := by
  classical
  let := locallyPathConnectedSpace_of_finite (X := X)
  have hsub (x : X) : Subsingleton (FundamentalGroup X x) :=
    let := FiniteFundamentalGroupSpace.out (X := X) x
    subsingleton_fundamentalGroup_of_aspherical_of_finite x
  let : AbelianFundamentalGroupSpace X := ⟨fun x a b ↦ (hsub x).elim _ _⟩
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨r, hr⟩ := FiniteT0.rationalTorusBettiProfiles_of_aspherical_abelian (X := X)
  obtain ⟨x⟩ := hne
  let c := ZerothHomotopy.mk x
  have hz : r c = 0 := by
    have hsub1 : Subsingleton (SingularHomology ℚ (FiniteT0.pathComponentFiber c) 1) := by
      rw [show FiniteT0.pathComponentFiber c = pathComponent x from
        FiniteT0.pathComponentFiber_mk x]
      exact subsingleton_rationalHomology_pathComponent x 0
    have h := (hr c 1).2
    unfold FiniteT0.rationalBetti at h
    rw [Module.finrank_eq_zero_of_subsingleton, Nat.choose_one_right] at h
    exact h.symm
  rintro ⟨N, hvanish, _, heuler⟩
  let M := N + (∑ i : ZerothHomotopy X, r i) + 1
  have hNM : N ≤ M := by dsimp [M]; omega
  have hrM (i : ZerothHomotopy X) : r i < M := by
    have hle : r i ≤ ∑ j : ZerothHomotopy X, r j :=
      Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_univ i)
    dsimp [M]
    omega
  have hsum : FiniteT0.rationalEulerSum X M =
      ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 := by
    unfold FiniteT0.rationalEulerSum
    simp_rw [FiniteT0.rationalBetti_eq_sum_pathComponentFiber _ (fun i ↦ (hr i _).1),
      Nat.cast_sum, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    simp_rw [(hr _ _).2]
    simpa only [FiniteT0.rationalEulerSum, FiniteT0.rationalBetti_productOfCircles] using
      FiniteT0.rationalEulerSum_productOfCircles (r i) M (hrM i)
  have hEulerM : FiniteT0.rationalEulerSum X M = 0 :=
    (FiniteT0.rationalEulerSum_eq_of_vanish hNM hvanish).trans heuler
  have hle : (if r c = 0 then 1 else 0 : ℤ) ≤
      ∑ i : ZerothHomotopy X, if r i = 0 then 1 else 0 :=
    Finset.single_le_sum (f := fun i ↦ if r i = 0 then (1 : ℤ) else 0)
      (fun i _ ↦ by by_cases hi : r i = 0 <;> simp [hi]) (Finset.mem_univ c)
  rw [hz, ite_eq_left rfl, ← hsum, hEulerM] at hle
  omega

end Lemmas

/-- The exclusion rules for aspherical finite T₀ spaces that follow from Hatcher's
Proposition 2.45. -/
def asphericalTorsionRules : List (ExclusionRule.{u} True) :=
  [⟨"Aspherical finite spaces have torsion-free fundamental groups (Hatcher, Prop. 2.45)",
      [(.aspherical, true)], (.torsionFreeFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let : AsphericalSpace X := h (.aspherical, true) (by simp)
        exact torsionFreeFundamentalGroupSpace_of_aspherical⟩,
    ⟨"Finite torsion-free fundamental groups are trivial, hence abelian",
      [(.finiteFundamentalGroup, true), (.torsionFreeFundamentalGroup, true)],
      (.abelianFundamentalGroup, true), fun X _ _ _ _ h ↦ by
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        let : TorsionFreeFundamentalGroupSpace X :=
          h (.torsionFreeFundamentalGroup, true) (by simp)
        exact ⟨fun x a b ↦ (subsingleton_fundamentalGroup_of_finite_of_torsionFree x).elim _ _⟩⟩,
    ⟨"Finite torsion-free fundamental groups are trivial, so first homology vanishes",
      [(.finiteFundamentalGroup, true), (.torsionFreeFundamentalGroup, true)],
      (.trivialFirstHomology, true), fun X _ _ _ _ h ↦ by
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        let : TorsionFreeFundamentalGroupSpace X :=
          h (.torsionFreeFundamentalGroup, true) (by simp)
        exact trivialFirstHomologySpace_of_subsingleton
          subsingleton_fundamentalGroup_of_finite_of_torsionFree⟩,
    ⟨"Aspherical finite spaces with abelian fundamental groups have the homology of tori",
      [(.aspherical, true), (.abelianFundamentalGroup, true)],
      (.torsionFreeHomology, true), fun X _ _ _ _ h ↦ by
        let : AsphericalSpace X := h (.aspherical, true) (by simp)
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        exact FiniteT0.torsionFreeHomologySpace_of_aspherical_abelian⟩,
    ⟨"A positive-rank torus has Euler characteristic zero",
      [(.aspherical, true), (.abelianFundamentalGroup, true), (.connected, true),
        (.finiteFundamentalGroup, false)],
      (.eulerCharacteristicZero, true), fun X _ _ _ _ h ↦ by
        let : AsphericalSpace X := h (.aspherical, true) (by simp)
        let : AbelianFundamentalGroupSpace X := h (.abelianFundamentalGroup, true) (by simp)
        have hfin : ¬ FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, false) (by simp)
        obtain ⟨x, hx⟩ : ∃ x : X, ¬ Finite (FundamentalGroup X x) := by
          by_contra hne
          push Not at hne
          exact hfin ⟨hne⟩
        let := pathConnectedSpace_of_finite (h (.connected, true) (by simp)) ⟨x⟩
        exact FiniteT0.eulerCharacteristicZeroSpace_of_aspherical_abelian_infinite x
          (not_finite_iff_infinite.mp hx)⟩,
    ⟨"Aspherical nonempty finite spaces with finite fundamental groups have acyclic \
      components and nonzero Euler characteristic",
      [(.aspherical, true), (.finiteFundamentalGroup, true), (.empty, false)],
      (.eulerCharacteristicZero, false), fun X _ _ _ _ h ↦ by
        let : AsphericalSpace X := h (.aspherical, true) (by simp)
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        have hne : ¬ IsEmpty X := h (.empty, false) (by simp)
        exact not_eulerCharacteristicZeroSpace_of_aspherical_finite
          (not_isEmpty_iff.mp hne)⟩,
    ⟨"Aspherical connected nonempty finite spaces with finite fundamental group are acyclic",
      [(.aspherical, true), (.finiteFundamentalGroup, true), (.connected, true),
        (.empty, false)],
      (.acyclic, true), fun X _ _ _ _ h ↦ by
        let : AsphericalSpace X := h (.aspherical, true) (by simp)
        let : FiniteFundamentalGroupSpace X := h (.finiteFundamentalGroup, true) (by simp)
        have hne : ¬ IsEmpty X := h (.empty, false) (by simp)
        let := pathConnectedSpace_of_finite (h (.connected, true) (by simp))
          (not_isEmpty_iff.mp hne)
        let := simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup (X := X)
        exact TopologyByExample.acyclic_of_simplyConnected_aspherical
          (h (.aspherical, true) (by simp))⟩]

assert_standard_axioms asphericalTorsionRules

end TopologyByExample.FinitePoset
