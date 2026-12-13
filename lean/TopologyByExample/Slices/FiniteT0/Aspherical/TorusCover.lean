/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.AsphericalAbelian
public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Slices.FiniteT0.Aspherical.AbelianDecomposition
public import TopologyByExample.Slices.FiniteT0.Aspherical.DeckHomology
public import TopologyByExample.Slices.FiniteT0.Aspherical.InflationHomology
public import TopologyByExample.Slices.FiniteT0.Aspherical.UniversalCover

/-!
# A regular covering of the product of circles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Set Topology

namespace TopologyByExample

namespace IsQuotientCoveringMap

variable {I : Type*} {G E X : I → Type*} [Finite I]
  [∀ i, Group (G i)] [∀ i, TopologicalSpace (E i)] [∀ i, TopologicalSpace (X i)]
  [∀ i, MulAction (G i) (E i)] {p : ∀ i, E i → X i}

/-- A finite product of regular coverings is a regular covering for the product deck action. -/
theorem piMap (h : ∀ i, IsQuotientCoveringMap (p i) (G i)) :
    IsQuotientCoveringMap (Pi.map p) (∀ i, G i) := by
  refine ⟨(IsOpenQuotientMap.piMap fun i ↦ (h i).isOpenQuotientMap).isQuotientMap,
    ⟨fun g ↦ continuous_pi fun i ↦ ((h i).continuous_const_smul (g i)).comp
      (continuous_apply i)⟩, ?_, ?_⟩
  · intro x y
    constructor
    · intro heq
      have hi (i : I) : ∃ g : G i, g • y i = x i :=
        (h i).apply_eq_iff_mem_orbit.mp (congrFun heq i)
      choose g hg using hi
      exact ⟨g, funext hg⟩
    · rintro ⟨g, rfl⟩
      funext i
      exact (h i).map_smul (g i)
  · intro x
    choose U hU hdisj using fun i ↦ (h i).disjoint (x i)
    refine ⟨univ.pi U, set_pi_mem_nhds finite_univ (fun i _ ↦ hU i), ?_⟩
    rintro g ⟨z, ⟨y, hy, rfl⟩, hz⟩
    funext i
    exact hdisj i (g i) ⟨_, ⟨y i, hy i (mem_univ i), rfl⟩, hz i (mem_univ i)⟩

end IsQuotientCoveringMap

namespace FiniteT0

private def circlePiSucc (r : ℕ) :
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

private def circlePiHomeomorph : (r : ℕ) → (Fin r → Circle) ≃ₜ ProductOfCircles r
  | 0 =>
    { toFun := fun _ ↦ ()
      invFun := fun _ i ↦ Fin.elim0 i
      left_inv := fun _ ↦ Subsingleton.elim _ _
      right_inv := fun x ↦ by cases x; rfl }
  | r + 1 => (circlePiSucc r).trans ((Homeomorph.refl Circle).prodCongr (circlePiHomeomorph r))

private abbrev CircleDeck := Multiplicative (AddSubgroup.zmultiples (2 * Real.pi))

private def circlePiCover (r : ℕ) : (Fin r → ℝ) → ProductOfCircles r :=
  circlePiHomeomorph r ∘ Pi.map fun _ ↦ Circle.exp

private theorem circlePiCover_regular (r : ℕ) :
    IsQuotientCoveringMap (circlePiCover r) (Fin r → CircleDeck) :=
  (IsQuotientCoveringMap.piMap fun _ ↦
    Circle.isAddQuotientCoveringMap_exp.toMultiplicative _).homeomorph_comp (circlePiHomeomorph r)

private def circleDeckInt : AddSubgroup.zmultiples (2 * Real.pi) ≃+ ℤ :=
  AddSubgroup.zmultiplesEquivInt (by positivity)

private def latticeDeckEquiv (r : ℕ) :
    Multiplicative (Fin r → ℤ) ≃* (Fin r → CircleDeck) where
  toFun f i := Multiplicative.ofAdd (circleDeckInt.symm (f.toAdd i))
  invFun f := Multiplicative.ofAdd fun i ↦
    circleDeckInt ((f i).toAdd)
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
    exact circleDeckInt.symm.map_add (f.toAdd i) (g.toAdd i)


universe u

private abbrev Lattice (r : ℕ) := ULift.{u} (Multiplicative (Fin r → ℤ))

@[instance_reducible] private def torusDeckAction (r : ℕ) :
    MulAction (ULift.{u} (Multiplicative (Fin r → ℤ))) (ULift.{u} (Fin r → ℝ)) where
  smul g x := ULift.up (latticeDeckEquiv r g.down • x.down)
  one_smul x := ULift.ext (show latticeDeckEquiv r 1 • x.down = x.down by simp)
  mul_smul g h x := ULift.ext (show latticeDeckEquiv r (g.down * h.down) • x.down =
    latticeDeckEquiv r g.down • (latticeDeckEquiv r h.down • x.down) by simp [mul_smul])

private def torusCover (r : ℕ) (x : ULift.{u} (Fin r → ℝ)) :
    ULift.{u} (ProductOfCircles r) :=
  ULift.up (circlePiCover r x.down)

private theorem torusCover_regular (r : ℕ) :
    letI := torusDeckAction.{u} r
    IsQuotientCoveringMap (torusCover.{u} r) (Lattice.{u} r) := by
  let := torusDeckAction.{u} r
  let down : ULift.{u} (Fin r → ℝ) ≃ₜ (Fin r → ℝ) := Homeomorph.ulift
  let up : ProductOfCircles r ≃ₜ ULift.{u} (ProductOfCircles r) := Homeomorph.ulift.symm
  let e : Lattice.{u} r ≃* (Fin r → CircleDeck) := MulEquiv.ulift.trans (latticeDeckEquiv r)
  let h := circlePiCover_regular r
  refine ⟨up.isQuotientMap.comp (h.toIsQuotientMap.comp down.isQuotientMap),
    ⟨fun g ↦ down.symm.continuous.comp ((h.continuous_const_smul (e g)).comp down.continuous)⟩,
    ?_, ?_⟩
  · intro x y
    change up (circlePiCover r x.down) = up (circlePiCover r y.down) ↔ _
    rw [up.injective.eq_iff, h.apply_eq_iff_mem_orbit]
    constructor
    · rintro ⟨g, hg⟩
      refine ⟨e.symm g, ULift.ext ?_⟩
      change e (e.symm g) • y.down = x.down
      rwa [e.apply_symm_apply]
    · rintro ⟨g, hg⟩
      exact ⟨e g, congrArg ULift.down hg⟩
  · intro x
    obtain ⟨U, hU, hdisj⟩ := h.disjoint x.down
    refine ⟨down ⁻¹' U, down.continuous.continuousAt.preimage_mem_nhds hU, ?_⟩
    rintro g ⟨z, ⟨y, hy, rfl⟩, hz⟩
    apply e.injective
    rw [map_one]
    exact hdisj (e g) ⟨_, ⟨y.down, hy, rfl⟩, hz⟩

/-- An acyclic regular cover whose deck group is a lattice times a finite group gives the
same rational homology as the product of circles indexed by the lattice rank. -/
def singularHomologyIsoProductOfCirclesOfFiniteDeckFactor {E X G F : Type u}
    [TopologicalSpace E] [TopologicalSpace X] [Group G] [Group F] [Finite F]
    [MulAction G E] [PathConnectedSpace E] {p : E → X} (hp : IsQuotientCoveringMap p G)
    (hacyclic : ∀ n, IsZero (SingularHomology ℚ E (n + 1))) (r : ℕ)
    (e : G ≃* (ULift.{u} (Multiplicative (Fin r → ℤ)) × F)) (n : ℕ) :
    SingularHomology ℚ X n ≅ SingularHomology ℚ (ULift.{u} (ProductOfCircles r)) n := by
  letI := MulAction.compHom E e.symm.toMonoidHom
  let hX := isQuotientCoveringMap_compMulEquiv hp e.symm
  letI := torusDeckAction.{u} r
  let hT := torusCover_regular.{u} r
  letI := hX.toContinuousConstSMul
  letI := hT.toContinuousConstSMul
  letI : ContractibleSpace (ULift.{u} (Fin r → ℝ)) := Homeomorph.ulift.contractibleSpace
  have hA : ∀ m, IsZero (SingularHomology ℚ (ULift.{u} (Fin r → ℝ)) (m + 1)) := by
    intro m
    exact ModuleCat.isZero_of_iff_subsingleton.mpr
      (contractible_singularHomology_subsingleton ℚ (Nat.succ_pos m))
  let P := deckResolution hT ℚ hA
  exact singularHomologyIsoCoinvariantsOfCover hX ℚ hacyclic
    (inflateRationalResolution (F := F) P) n ≪≫
      inflateRationalResolutionHomologyIso (F := F) P n ≪≫
        (singularHomologyIsoCoinvariantsOfCover hT ℚ hA P n).symm


/-- A path-connected finite aspherical T₀ space with abelian fundamental group has the rational
homology of a product of circles. The rank is zero if the fundamental group is trivial. -/
theorem exists_rationalHomologyEquiv_productOfCircles {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    [AsphericalSpace X] [AbelianFundamentalGroupSpace X] (x : X) :
    ∃ r : ℕ, (Subsingleton (FundamentalGroup X x) → r = 0) ∧
      ∀ n, Nonempty (SingularHomology ℚ X n ≃ₗ[ℚ]
        SingularHomology ℚ (ProductOfCircles r) n) := by
  obtain ⟨r, F, _, _, ⟨e⟩⟩ := exists_fundamentalGroup_mulEquiv_prod_integer_finite x
  let e' : FundamentalGroup X x ≃* (ULift.{u} (Multiplicative (Fin r → ℤ)) × F) := e
  let D := FinitePoset.regularUniversalCoverOfFiniteT0 x
  let : SimplyConnectedSpace D.TotalSpace := D.simplyConnectedSpace
  refine ⟨r, ?_, fun n ↦ ?_⟩
  · intro h
    by_contra hr
    let i : Fin r := ⟨0, Nat.pos_of_ne_zero hr⟩
    let a : ULift.{u} (Multiplicative (Fin r → ℤ)) × F :=
      (ULift.up (Multiplicative.ofAdd (fun _ ↦ 0)), 1)
    let b : ULift.{u} (Multiplicative (Fin r → ℤ)) × F :=
      (ULift.up (Multiplicative.ofAdd (fun _ ↦ 1)), 1)
    have heq : a = b := e'.symm.injective (Subsingleton.elim _ _)
    exact zero_ne_one (congrArg (fun z : ULift.{u} (Multiplicative (Fin r → ℤ)) × F ↦
      z.1.down.toAdd i) heq)
  · let eH := singularHomologyIsoProductOfCirclesOfFiniteDeckFactor D.isQuotientCoveringMap
      (singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace ℚ) r e' n
    exact ⟨eH.toLinearEquiv.trans (singularHomologyULiftEquiv ℚ (ProductOfCircles r) n).symm⟩

end FiniteT0

end TopologyByExample
