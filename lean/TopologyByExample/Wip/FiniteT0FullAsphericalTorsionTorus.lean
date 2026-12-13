/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.ComponentHomology
public import TopologyByExample.Slices.FiniteT0.Aspherical.TorusCover
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionMain

/-!
# Aspherical finite spaces with abelian fundamental group

A path-connected aspherical finite T₀ space with abelian fundamental group has torsion-free
fundamental group, which is therefore a lattice `ℤʳ`. The universal cover and the cover
`ℝʳ → (S¹)ʳ` are acyclic regular covers with the same deck group, so the space has the
homology of the torus `(S¹)ʳ` with any noetherian coefficients. Consequently:

* an aspherical finite T₀ space with abelian fundamental groups has torsion-free integral
  homology, since the homology of a torus is free;
* a path-connected one with infinite fundamental group has Euler characteristic zero, since
  then `r ≥ 1`.

For finite-dimensional CW complexes these facts follow from the uniqueness of `K(ℤʳ, 1)` up to
homotopy (Hatcher, *Algebraic Topology*, Theorem 1B.8, checked against the source).

The covering `ℝʳ → (S¹)ʳ` is set up as in `Slices/FiniteT0/Aspherical/TorusCover.lean`, in the
universe `Type`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits Set Topology

namespace TopologyByExample.FiniteT0

universe u

private def torusPiSucc (r : ℕ) :
    (Fin (r + 1) → Circle) ≃ₜ Circle × (Fin r → Circle) where
  toFun f := (f 0, fun i ↦ f i.succ)
  invFun z := Fin.cons z.1 z.2
  left_inv f := by
    funext i
    refine Fin.cases ?_ (fun j ↦ ?_) i <;> simp
  right_inv z := by
    ext
    · simp
    · simp
  continuous_toFun :=
    (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
  continuous_invFun := continuous_pi fun i ↦ by
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · simpa only [Fin.cons_zero] using continuous_fst
    · simpa only [Fin.cons_succ, Function.comp_def] using
      (continuous_apply j).comp (continuous_snd : Continuous (Prod.snd : Circle × _ → _))

private def torusPiHomeomorph : (r : ℕ) → (Fin r → Circle) ≃ₜ ProductOfCircles r
  | 0 =>
    { toFun := fun _ ↦ ()
      invFun := fun _ i ↦ Fin.elim0 i
      left_inv := fun _ ↦ Subsingleton.elim _ _
      right_inv := fun x ↦ by cases x; rfl }
  | r + 1 => (torusPiSucc r).trans ((Homeomorph.refl Circle).prodCongr (torusPiHomeomorph r))

private abbrev TorusDeck := Multiplicative (AddSubgroup.zmultiples (2 * Real.pi))

private def torusPiCover (r : ℕ) : (Fin r → ℝ) → ProductOfCircles r :=
  torusPiHomeomorph r ∘ Pi.map fun _ ↦ Circle.exp

private theorem torusPiCover_regular (r : ℕ) :
    IsQuotientCoveringMap (torusPiCover r) (Fin r → TorusDeck) :=
  (IsQuotientCoveringMap.piMap fun _ ↦
    Circle.isAddQuotientCoveringMap_exp.toMultiplicative _).homeomorph_comp (torusPiHomeomorph r)

private def torusDeckInt : AddSubgroup.zmultiples (2 * Real.pi) ≃+ ℤ :=
  AddSubgroup.zmultiplesEquivInt (by positivity)

private def torusLatticeEquiv (r : ℕ) :
    Multiplicative (Fin r → ℤ) ≃* (Fin r → TorusDeck) where
  toFun f i := Multiplicative.ofAdd (torusDeckInt.symm (f.toAdd i))
  invFun f := Multiplicative.ofAdd fun i ↦ torusDeckInt ((f i).toAdd)
  left_inv f := by
    apply Multiplicative.ofAdd.injective
    funext i
    exact AddEquiv.apply_symm_apply _ _
  right_inv f := by
    funext i
    exact congrArg Multiplicative.ofAdd (AddEquiv.symm_apply_apply _ _)
  map_mul' f g := by
    funext i
    apply Multiplicative.toAdd.injective
    exact torusDeckInt.symm.map_add (f.toAdd i) (g.toAdd i)

/-- The singular homology of a product of circles is free over any coefficient ring. -/
theorem free_singularHomology_productOfCircles (R : Type) [CommRing R] (r n : ℕ) :
    Module.Free R (SingularHomology R (ProductOfCircles r) n) := by
  induction r generalizing n with
  | zero =>
    cases n with
    | zero => exact Module.Free.of_equiv (pathConnectedSingularHomologyZeroEquiv (X := Unit) R).symm
    | succ n =>
      change Module.Free R (SingularHomology R Unit (n + 1))
      let : Subsingleton (SingularHomology R Unit (n + 1)) :=
        contractible_singularHomology_subsingleton R (by omega)
      exact Module.Free.of_subsingleton _ _
  | succ r ih =>
    cases n with
    | zero =>
      let : PathConnectedSpace (ProductOfCircles (r + 1)) := productOfCircles_pathConnected _
      exact Module.Free.of_equiv
        (pathConnectedSingularHomologyZeroEquiv (X := ProductOfCircles (r + 1)) R).symm
    | succ n =>
      let := ih (n + 1)
      let := ih n
      exact Module.Free.of_equiv (singularHomologyCircleProdSuccEquiv R (ProductOfCircles r) n).symm

/-- A path-connected aspherical finite T₀ space in `Type` with abelian fundamental group has a
lattice as fundamental group and the homology of the torus of the same rank. -/
theorem exists_lattice_singularHomologyEquiv_small {X : Type} [TopologicalSpace X] [Finite X]
    [T0Space X] [PathConnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    (b : X) : ∃ r : ℕ, Nonempty (FundamentalGroup X b ≃* Multiplicative (Fin r → ℤ)) ∧
      ∀ (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ),
        Nonempty (SingularHomology R X n ≃ₗ[R] SingularHomology R (ProductOfCircles r) n) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let : TorsionFreeFundamentalGroupSpace X :=
    FinitePoset.torsionFreeFundamentalGroupSpace_of_aspherical
  obtain ⟨r, ⟨e⟩⟩ := exists_fundamentalGroup_lattice b
  refine ⟨r, ⟨e⟩, fun R _ _ n ↦ ?_⟩
  let D := FinitePoset.regularUniversalCoverOfFiniteT0 b
  let _ := D.simplyConnectedSpace
  let e' : (Fin r → TorusDeck) ≃* FundamentalGroup X b := (torusLatticeEquiv r).symm.trans e.symm
  let := MulAction.compHom D.TotalSpace e'.toMonoidHom
  have hp := isQuotientCoveringMap_compMulEquiv D.isQuotientCoveringMap e'
  have hf : ∀ m, IsZero (SingularHomology R (Fin r → ℝ) (m + 1)) := fun m ↦
    ModuleCat.isZero_of_iff_subsingleton.mpr
      (contractible_singularHomology_subsingleton R (Nat.succ_pos m))
  exact ⟨(singularHomologyIsoOfAcyclicRegularCovers hp (torusPiCover_regular r) R
    (singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace R) hf
    n).toLinearEquiv⟩

/-- The universe-polymorphic form of `exists_lattice_singularHomologyEquiv_small`. -/
theorem exists_lattice_singularHomologyEquiv {X : Type u} [TopologicalSpace X] [Finite X]
    [T0Space X] [PathConnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    (b : X) : ∃ r : ℕ, Nonempty (FundamentalGroup X b ≃* Multiplicative (Fin r → ℤ)) ∧
      ∀ (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ),
        Nonempty (SingularHomology R X n ≃ₗ[R] SingularHomology R (ProductOfCircles r) n) := by
  obtain ⟨Z, _, ⟨e⟩⟩ := FinitePoset.exists_homeomorph_small X
  let : Finite Z := Finite.of_equiv X e.toEquiv
  let : T0Space Z := e.t0Space
  let : PathConnectedSpace Z := e.surjective.pathConnectedSpace e.continuous
  let : AsphericalSpace Z := asphericalSpace_of_homeomorph e
  let : AbelianFundamentalGroupSpace Z := abelianFundamentalGroupSpace_of_homeomorph e
  obtain ⟨r, ⟨φ⟩, h⟩ := exists_lattice_singularHomologyEquiv_small (e b)
  refine ⟨r, ⟨(Homeomorph.fundamentalGroupMulEquiv e b).trans φ⟩, fun R _ _ n ↦ ?_⟩
  obtain ⟨ψ⟩ := h R n
  exact ⟨(Homeomorph.singularHomologyEquiv R e n).trans ψ⟩

/-- The path component of a point inherits abelian fundamental groups. -/
theorem abelianFundamentalGroupSpace_pathComponent {X : Type*} [TopologicalSpace X]
    [LocallyPathConnectedSpace X] [h : AbelianFundamentalGroupSpace X] (x : X) :
    AbelianFundamentalGroupSpace (pathComponent x) := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  refine ⟨fun y a b ↦ ?_⟩
  let z : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  let e := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y z).trans
    (pathComponentFundamentalGroupEquiv x)
  apply e.injective
  simpa only [map_mul] using h.out x (e a) (e b)

/-- An aspherical finite T₀ space with abelian fundamental groups has free integral homology
in every degree. -/
theorem free_singularHomology_of_aspherical_abelian {X : Type u} [TopologicalSpace X]
    [Finite X] [T0Space X] [hA : AsphericalSpace X] [AbelianFundamentalGroupSpace X] (n : ℕ) :
    Module.Free ℤ (SingularHomology ℤ X n) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  refine singularHomology_free_of_pathComponent ℤ n fun x ↦ ?_
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  let : AsphericalSpace (pathComponent x) :=
    asphericalSpace_of_isClopen (IsClopen.pathComponent x) hA
  let : AbelianFundamentalGroupSpace (pathComponent x) :=
    abelianFundamentalGroupSpace_pathComponent x
  obtain ⟨r, -, h⟩ := exists_lattice_singularHomologyEquiv (⟨x, mem_pathComponent_self x⟩ :
    pathComponent x)
  obtain ⟨ψ⟩ := h ℤ n
  let := free_singularHomology_productOfCircles ℤ r n
  exact Module.Free.of_equiv ψ.symm

/-- An aspherical finite T₀ space with abelian fundamental groups has torsion-free integral
homology. -/
theorem torsionFreeHomologySpace_of_aspherical_abelian {X : Type u} [TopologicalSpace X]
    [Finite X] [T0Space X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X] :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk h ↦ ?_⟩
  let := free_singularHomology_of_aspherical_abelian (X := X) n
  have h' := (Nat.cast_smul_eq_nsmul ℤ k x).trans h
  exact (smul_eq_zero.mp h').resolve_left (by exact_mod_cast hk)

/-- A path-connected aspherical finite T₀ space with infinite abelian fundamental group has
Euler characteristic zero: it has the rational homology of a torus of positive rank. -/
theorem eulerCharacteristicZeroSpace_of_aspherical_abelian_infinite {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X] [AsphericalSpace X]
    [AbelianFundamentalGroupSpace X] (b : X) (hinf : Infinite (FundamentalGroup X b)) :
    EulerCharacteristicZeroSpace X := by
  obtain ⟨r, ⟨φ⟩, h⟩ := exists_lattice_singularHomologyEquiv b
  have hr : r ≠ 0 := by
    rintro rfl
    have : Subsingleton (FundamentalGroup X b) := φ.toEquiv.subsingleton
    exact not_finite_iff_infinite.mpr hinf Finite.of_subsingleton
  have ψ := fun n ↦ (h ℚ n).some
  have hfin (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ X n) :=
    let := productOfCircles_finiteHomology r n
    Module.Finite.equiv (ψ n).symm
  have hbetti (n : ℕ) : Module.finrank ℚ (SingularHomology ℚ X n) = r.choose n :=
    (ψ n).finrank_eq.trans (rationalBetti_productOfCircles r n)
  refine ⟨⟨r + 1, fun n hn ↦ ?_, hfin, ?_⟩⟩
  · let := hfin n
    have hz := finrank_zero_iff_forall_zero.mp
      ((hbetti n).trans (Nat.choose_eq_zero_of_lt (by omega)))
    exact ⟨fun a c ↦ by rw [hz a, hz c]⟩
  · have := rationalEulerSum_productOfCircles r (r + 1) (Nat.lt_succ_self r)
    simp only [hr, ↓reduceIte] at this
    rw [← this]
    refine Finset.sum_congr rfl fun n _ ↦ ?_
    rw [hbetti, rationalBetti_productOfCircles]

end TopologyByExample.FiniteT0
