/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Biproducts
public import Mathlib.Algebra.Homology.HomologicalComplexAbelian
public import Mathlib.Algebra.Homology.HomologicalComplexBiprod
public import Mathlib.Algebra.Homology.HomologySequence
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.Tactic.TypeStar

/-!
# Basic singular homology helpers and concrete chain complex

Shared singular homology functoriality, homotopy invariance, and concrete `Finsupp` chain complex.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory Limits AlgebraicTopology
open Convexity
open scoped Simplicial

namespace TopologyByExample

universe u v

/-! ### Basic singular homology helpers and homotopy invariance -/

section BasicHelpers

/-- The singular chain complex of `X` with coefficients in `R : Type`, living in
`ChainComplex (ModuleCat.{u} R) ℕ`. -/
abbrev singularChainComplex (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    ChainComplex (ModuleCat.{u} R) ℕ :=
  ((singularChainComplexFunctor (ModuleCat.{u} R)).obj
    (ModuleCat.of R (ULift.{u} R))).obj (TopCat.of X)

/-- The morphism on singular homology induced by a continuous map `f : C(X, Y)`. -/
def singularHomologyMap (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ) :
    SingularHomology R X n ⟶ SingularHomology R Y n :=
  ((singularHomologyFunctor (ModuleCat.{u} R) n).obj
    (ModuleCat.of R (ULift.{u} R))).map (TopCat.ofHom f)

/-- Functoriality on identity: the identity map induces the identity on singular homology. -/
@[simp]
theorem singularHomologyMap_id (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X] (n : ℕ) :
    singularHomologyMap R (ContinuousMap.id X) n = 𝟙 (SingularHomology R X n) :=
  ((singularHomologyFunctor (ModuleCat.{u} R) n).obj
    (ModuleCat.of R (ULift.{u} R))).map_id (TopCat.of X)

/-- Functoriality on composition of continuous maps. -/
theorem singularHomologyMap_comp (R : Type) [CommRing R] {X Y Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (g : C(Y, Z)) (f : C(X, Y)) (n : ℕ) :
    singularHomologyMap R (g.comp f) n =
      singularHomologyMap R f n ≫ singularHomologyMap R g n :=
  ((singularHomologyFunctor (ModuleCat.{u} R) n).obj
    (ModuleCat.of R (ULift.{u} R))).map_comp (TopCat.ofHom f) (TopCat.ofHom g)

/-- Homotopic continuous maps induce equal morphisms on `SingularHomology`. -/
theorem singularHomologyMap_congr_homotopic (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f g : C(X, Y)}
    (h : f.Homotopic g) (n : ℕ) :
    singularHomologyMap R f n = singularHomologyMap R g n := by
  obtain ⟨H⟩ := h
  exact TopCat.Homotopy.congr_homologyMap_singularChainComplexFunctor
    (f := TopCat.ofHom f) (g := TopCat.ofHom g) H (ModuleCat.of R (ULift.{u} R)) n

/-- A homotopy equivalence induces a linear equivalence on singular homology in every degree. -/
def homotopyEquivSingularHomologyEquiv (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (e : ContinuousMap.HomotopyEquiv X Y) (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R Y n := by
  let iso : SingularHomology R X n ≅ SingularHomology R Y n :=
    { hom := singularHomologyMap R e.toFun n
      inv := singularHomologyMap R e.invFun n
      hom_inv_id := by
        rw [← singularHomologyMap_comp,
          singularHomologyMap_congr_homotopic R e.left_inv n, singularHomologyMap_id]
      inv_hom_id := by
        rw [← singularHomologyMap_comp,
          singularHomologyMap_congr_homotopic R e.right_inv n, singularHomologyMap_id] }
  exact iso.toLinearEquiv

/-- A totally disconnected space has trivial singular homology in every positive degree. -/
theorem totallyDisconnected_singularHomology_subsingleton (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] [TotallyDisconnectedSpace X] {n : ℕ} (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  have h0 : IsZero (SingularHomology R X n) :=
    isZero_singularHomologyFunctor_of_totallyDisconnectedSpace (ModuleCat.{u} R) n
      (ModuleCat.of R (ULift.{u} R)) (TopCat.of X) (by omega)
  exact ⟨fun a b ↦ by
    have ha : a = 0 := by
      have hid := h0.eq_of_src (𝟙 (SingularHomology R X n)) 0
      simpa using congrArg (fun f : SingularHomology R X n ⟶ _ ↦ f a) hid
    have hb : b = 0 := by
      have hid := h0.eq_of_src (𝟙 (SingularHomology R X n)) 0
      simpa using congrArg (fun f : SingularHomology R X n ⟶ _ ↦ f b) hid
    rw [ha, hb]⟩

/-- A contractible space has trivial singular homology in every positive degree. -/
theorem contractible_singularHomology_subsingleton (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] {n : ℕ} (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X (PUnit.{u + 1})
  have : Subsingleton (SingularHomology R (PUnit.{u + 1}) n) :=
    totallyDisconnected_singularHomology_subsingleton R hn
  exact (homotopyEquivSingularHomologyEquiv R e n).toEquiv.subsingleton

/-- An empty space has trivial singular homology in every degree. -/
theorem isEmpty_singularHomology_subsingleton (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] [IsEmpty X] (n : ℕ) :
    Subsingleton (SingularHomology R X n) := by
  have hdim : (TopCat.toSSet.obj (TopCat.of X)).HasDimensionLT 0 := by
    rw [← SSet.notNonempty_iff_hasDimensionLT_zero]
    rintro ⟨x⟩
    exact IsEmpty.false ((TopCat.toSSetObjEquiv (TopCat.of X) _ x) (StdSimplex.single 0))
  have h0 : IsZero (singularChainComplex R X) := SSet.isZero_chainComplex _ _
  have hH : IsZero (SingularHomology R X n) :=
    (HomologicalComplex.homologyFunctor (ModuleCat.{u} R) _ n).map_isZero h0
  exact ⟨fun a b ↦ by
    have hid := hH.eq_of_src (𝟙 (SingularHomology R X n)) 0
    have ha : a = 0 := by simpa using congrArg (fun f : SingularHomology R X n ⟶ _ ↦ f a) hid
    have hb : b = 0 := by simpa using congrArg (fun f : SingularHomology R X n ⟶ _ ↦ f b) hid
    rw [ha, hb]⟩

/-- The canonical augmentation map `H_0(X; R) →ₗ[R] R`. -/
def singularHomologyZeroAug (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    SingularHomology R X 0 →ₗ[R] R :=
  ULift.moduleEquiv.toLinearMap.comp
    (TopCat.singularHomology₀ε (TopCat.of X) (ModuleCat.of R (ULift.{u} R))).hom

/-- The zeroth singular homology of a path-connected space is linearly equivalent to `R`. -/
def pathConnectedSingularHomologyZeroEquiv (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] [PathConnectedSpace X] :
    SingularHomology R X 0 ≃ₗ[R] R :=
  (asIso (TopCat.singularHomology₀ε (TopCat.of X)
    (ModuleCat.of R (ULift.{u} R)))).toLinearEquiv.trans ULift.moduleEquiv

/-- `pathConnectedSingularHomologyZeroEquiv` agrees with `singularHomologyZeroAug`. -/
@[simp]
theorem pathConnectedSingularHomologyZeroEquiv_apply (R : Type) [CommRing R]
    {X : Type u} [TopologicalSpace X] [PathConnectedSpace X] (x : SingularHomology R X 0) :
    pathConnectedSingularHomologyZeroEquiv R x = singularHomologyZeroAug R X x :=
  rfl

end BasicHelpers

/-! ### Concrete `Finsupp` singular chain complex -/

section ConcreteChainComplex

/-- The `i`-th face map `Δ^n → Δ^(n+1)` on standard topological simplices. -/
def stdFaceMap {n : ℕ} (i : Fin (n + 2)) :
    C(StdSimplex ℝ (Fin (n + 1)), StdSimplex ℝ (Fin (n + 2))) :=
  ⟨StdSimplex.map i.succAbove, StdSimplex.continuous_map ℝ i.succAbove⟩

/-- The concrete module of singular `n`-chains on `X` with coefficients in `R`, represented as
finitely supported functions from continuous `n`-simplices to `R`. -/
abbrev ConcreteChain (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] (n : ℕ) : Type u :=
  C(StdSimplex ℝ (Fin (n + 1)), X) →₀ R

/-- The boundary linear map `C_{n+1}(X; R) →ₗ[R] C_n(X; R)` on concrete singular chains. -/
def concreteBoundary (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] (n : ℕ) :
    ConcreteChain R X (n + 1) →ₗ[R] ConcreteChain R X n :=
  Finsupp.lsum R fun s ↦
    LinearMap.smulRight (LinearMap.id (R := R) (M := R))
      (∑ i : Fin (n + 2), (-1 : R) ^ i.val • Finsupp.single (s.comp (stdFaceMap i)) (1 : R))

/-- Action of `concreteBoundary` on a single generator `Finsupp.single s r`. -/
@[simp]
theorem concreteBoundary_single (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 2)), X)) (r : R) :
    concreteBoundary R X n (Finsupp.single s r) =
      ∑ i : Fin (n + 2), (-1 : R) ^ i.val • Finsupp.single (s.comp (stdFaceMap i)) r := by
  simp only [concreteBoundary, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
    Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [smul_comm, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- Pushforward of concrete singular chains along a continuous map `f : C(X, Y)`. -/
def concreteMapChain (R : Type) [CommRing R] {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R Y n :=
  Finsupp.lmapDomain R R (fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ f.comp s)

/-- Action of `concreteMapChain` on a single generator `Finsupp.single s r`. -/
@[simp]
theorem concreteMapChain_single (R : Type) [CommRing R] {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ)
    (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : R) :
    concreteMapChain R f n (Finsupp.single s r) = Finsupp.single (f.comp s) r :=
  Finsupp.mapDomain_single

/-- Pushforward of concrete singular chains along the identity map is the identity. -/
theorem concreteMapChain_id (R : Type) [CommRing R] {X : Type u} [TopologicalSpace X] (n : ℕ) :
    concreteMapChain R (ContinuousMap.id X) n = LinearMap.id := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp

/-- Functoriality of `concreteMapChain` on composition of continuous maps. -/
theorem concreteMapChain_comp (R : Type) [CommRing R] {X : Type u} {Y : Type v} {Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (g : C(Y, Z)) (f : C(X, Y)) (n : ℕ) :
    concreteMapChain R (g.comp f) n =
      (concreteMapChain R g n).comp (concreteMapChain R f n) := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp [ContinuousMap.comp_assoc]

/-- `concreteMapChain` commutes with the concrete singular boundary operator. -/
theorem concreteBoundary_comp_mapChain (R : Type) [CommRing R] {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ) :
    (concreteBoundary R Y n).comp (concreteMapChain R f (n + 1)) =
      (concreteMapChain R f n).comp (concreteBoundary R X n) := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, concreteMapChain_single,
    concreteBoundary_single, map_sum, map_smul, ContinuousMap.comp_assoc]

-- Pair the two orders of deleting the same vertices. The remaining face is unchanged,
-- while the sum of the deletion indices changes by one.
/-- Alternating sum of double face compositions vanishes. -/
theorem alternating_faces_cancel (R : Type) [CommRing R] {M : Type*}
    [AddCommGroup M] [Module R M] (n : ℕ) (f : Fin (n + 3) → Fin (n + 2) → M)
    (h : ∀ i j, f (i.succAbove j) (j.predAbove i) = f i j) :
    ∑ i, (-1 : R) ^ i.val • ∑ j, (-1 : R) ^ j.val • f i j = 0 := by
  simp_rw [Finset.smul_sum, smul_smul, ← pow_add]
  rw [← Fintype.sum_prod_type']
  refine Finset.sum_ninvolution (fun p ↦ (p.1.succAbove p.2, p.2.predAbove p.1))
    ?_ (fun p _ he ↦ Fin.succAbove_ne p.1 p.2 (congrArg Prod.fst he))
    (fun _ ↦ Finset.mem_univ _) ?_
  · rintro ⟨i, j⟩
    dsimp only
    rw [h]
    rcases lt_or_ge j.castSucc i with hij | hij
    · rw [Fin.succAbove_of_castSucc_lt _ _ hij, Fin.predAbove_of_castSucc_lt _ _ hij,
        Fin.val_castSucc, Fin.val_pred, show i.val + j.val = j.val + (i.val - 1) + 1 by omega,
        pow_succ, mul_neg_one, neg_smul, neg_add_cancel]
    · rw [Fin.succAbove_of_le_castSucc _ _ hij, Fin.predAbove_of_le_castSucc _ _ hij,
        Fin.val_succ, Fin.coe_castPred, show j.val + 1 + i.val = i.val + j.val + 1 by omega,
        pow_succ, mul_neg_one, neg_smul, add_neg_cancel]
  · exact fun p ↦ Prod.ext (Fin.succAbove_succAbove_predAbove p.1 p.2)
      (Fin.predAbove_predAbove_succAbove p.1 p.2)

/-- The simplicial identity `∂_n ∘ ∂_{n+1} = 0` on concrete singular chains. -/
theorem concreteBoundary_comp_concreteBoundary (R : Type) [CommRing R]
    (X : Type u) [TopologicalSpace X] (n : ℕ) :
    (concreteBoundary R X n).comp (concreteBoundary R X (n + 1)) = 0 := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, LinearMap.zero_apply, Finsupp.lsingle_apply,
    concreteBoundary_single, map_sum, map_smul]
  have hpair : ∀ (i : Fin (n + 3)) (j : Fin (n + 2)),
      (s.comp (stdFaceMap i)).comp (stdFaceMap j) =
        s.comp ⟨StdSimplex.map (i.succAbove ∘ j.succAbove), by fun_prop⟩ := by
    intro i j
    ext t
    simp [stdFaceMap, StdSimplex.map_comp]
  refine alternating_faces_cancel R n
    (fun i j ↦ Finsupp.single ((s.comp (stdFaceMap i)).comp (stdFaceMap j)) r) ?_
  intro i j
  rw [hpair, hpair]
  have he : (i.succAbove j).succAbove ∘ (j.predAbove i).succAbove =
      i.succAbove ∘ j.succAbove := funext (Fin.succAbove_succAbove_succAbove_predAbove i j)
  simp only [he]

/-- The concrete `Finsupp`-based singular chain complex of `X` with coefficients in `R`. -/
abbrev concreteSingularChainComplex (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    ChainComplex (ModuleCat.{u} R) ℕ where
  X n := ModuleCat.of R (ConcreteChain R X n)
  d i j :=
    if h : j + 1 = i then
      eqToHom (by rw [h]) ≫ ModuleCat.ofHom (concreteBoundary R X j)
    else 0
  shape i j hij := by
    have hne : ¬ (j + 1 = i) := fun h ↦ hij h
    simp [hne]
  d_comp_d' i j k hij hjk := by
    change j + 1 = i at hij
    change k + 1 = j at hjk
    subst hij
    subst hjk
    simp only [↓reduceDIte, eqToHom_refl, Category.id_comp]
    apply ModuleCat.hom_ext
    exact concreteBoundary_comp_concreteBoundary R X k

/-- The differential `d (n + 1) n` of `concreteSingularChainComplex` is `concreteBoundary`. -/
theorem concreteSingularChainComplex_d_succ (R : Type) [CommRing R]
    (X : Type u) [TopologicalSpace X] (j : ℕ) :
    (concreteSingularChainComplex R X).d (j + 1) j =
      ModuleCat.ofHom (concreteBoundary R X j) := by
  simp [concreteSingularChainComplex]

/-- The morphism of concrete singular chain complexes induced by a continuous map `f : C(X, Y)`. -/
@[simps f]
def concreteSingularChainMap (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) :
    concreteSingularChainComplex R X ⟶ concreteSingularChainComplex R Y where
  f n := ModuleCat.ofHom (concreteMapChain R f n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst hij
    rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    exact concreteBoundary_comp_mapChain R f j

/-- Cofan exhibiting `J →₀ R` as the coproduct of copies of `ULift R` indexed by `J`. -/
abbrev finsuppCofan (R : Type) [CommRing R] (J : Type u) :
    Cofan (fun (_ : J) ↦ ModuleCat.of R (ULift.{u} R)) :=
  Cofan.mk (ModuleCat.of R (J →₀ R)) fun i ↦
    ModuleCat.ofHom ((Finsupp.lsingle i).comp ULift.moduleEquiv.toLinearMap)

/-- The cofan `finsuppCofan R J` is a colimit cofan. -/
def isColimitFinsuppCofan (R : Type) [CommRing R] (J : Type u) :
    IsColimit (finsuppCofan R J) :=
  Cofan.IsColimit.mk (finsuppCofan R J)
    (fun s ↦ ModuleCat.ofHom (Finsupp.lsum R fun i ↦
      (s.inj i).hom.comp ULift.moduleEquiv.symm.toLinearMap))
    (fun s i ↦ by
      apply ModuleCat.hom_ext
      ext ⟨r⟩
      change (Finsupp.lsum R fun j ↦
          (s.inj j).hom.comp ULift.moduleEquiv.symm.toLinearMap) (Finsupp.single i r) =
        (s.inj i).hom (ULift.up r)
      rw [Finsupp.lsum_single]
      rfl)
    (fun s m hm ↦ by
      apply ModuleCat.hom_ext
      refine Finsupp.lhom_ext' fun i ↦ LinearMap.ext fun r ↦ ?_
      have hi := congrArg
        (fun φ : ModuleCat.of R (ULift.{u} R) ⟶ s.pt ↦ φ.hom (ULift.up r)) (hm i)
      rw [ModuleCat.hom_comp] at hi
      change m.hom (Finsupp.single i r) =
        (Finsupp.lsum R fun j ↦
          (s.inj j).hom.comp ULift.moduleEquiv.symm.toLinearMap) (Finsupp.single i r)
      rw [Finsupp.lsum_single]
      exact hi)

/-- Degreewise isomorphism between the Mathlib coproduct of `ULift R` indexed by `J` and
`J →₀ R` in `ModuleCat.{u} R`. -/
def sigmaULiftIsoFinsupp (R : Type) [CommRing R] (J : Type u) :
    (∐ fun (_ : J) ↦ ModuleCat.of R (ULift.{u} R)) ≅ ModuleCat.of R (J →₀ R) :=
  IsColimit.coconePointUniqueUpToIso (coproductIsCoproduct _) (isColimitFinsuppCofan R J)

/-- Evaluation of `sigmaULiftIsoFinsupp.hom` on a coproduct summand generator. -/
@[simp]
theorem sigmaULiftIsoFinsupp_hom_apply (R : Type) [CommRing R] (J : Type u) (i : J) (r : R) :
    (sigmaULiftIsoFinsupp R J).hom
      (Sigma.ι (fun (_ : J) ↦ ModuleCat.of R (ULift.{u} R)) i (ULift.up r)) =
      Finsupp.single i r := by
  have h := congrArg (fun φ : ModuleCat.of R (ULift.{u} R) ⟶ ModuleCat.of R (J →₀ R) ↦
    φ (ULift.up r))
    (IsColimit.comp_coconePointUniqueUpToIso_hom
      (coproductIsCoproduct (fun (_ : J) ↦ ModuleCat.of R (ULift.{u} R)))
      (isColimitFinsuppCofan R J) ⟨i⟩)
  simpa [sigmaULiftIsoFinsupp] using h

/-- Evaluation of `sigmaULiftIsoFinsupp.inv` on a `Finsupp.single` generator. -/
@[simp]
theorem sigmaULiftIsoFinsupp_inv_single (R : Type) [CommRing R] (J : Type u) (i : J) (r : R) :
    (sigmaULiftIsoFinsupp R J).inv (Finsupp.single i r) =
      Sigma.ι (fun (_ : J) ↦ ModuleCat.of R (ULift.{u} R)) i (ULift.up r) := by
  have h := congrArg (sigmaULiftIsoFinsupp R J).inv (sigmaULiftIsoFinsupp_hom_apply R J i r)
  simpa using h.symm

/-- Canonical isomorphism between Mathlib's `singularChainComplex R X` and
`concreteSingularChainComplex R X`. -/
def singularChainComplexIsoConcrete (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] :
    singularChainComplex R X ≅ concreteSingularChainComplex R X :=
  HomologicalComplex.Hom.isoOfComponents
    (fun n ↦
      (sigmaULiftIsoFinsupp R ((TopCat.toSSet.obj (TopCat.of X)) _⦋n⦌)) ≪≫
        LinearEquiv.toModuleIso
          (Finsupp.domLCongr (R := R) (M := R) (TopCat.toSSetObjEquiv (TopCat.of X) _)))
    (fun i j hij ↦ by
      change j + 1 = i at hij
      subst hij
      apply SSet.chainComplex_hom_ext
      intro x
      change (TopCat.toSSet.obj (TopCat.of X)).ιChainComplex x ≫
          ((sigmaULiftIsoFinsupp R _ ≪≫
            LinearEquiv.toModuleIso (Finsupp.domLCongr (R := R) (M := R)
              (TopCat.toSSetObjEquiv (TopCat.of X) _))).hom ≫
            (concreteSingularChainComplex R X).d (j + 1) j) =
        ((TopCat.toSSet.obj (TopCat.of X)).ιChainComplex x ≫
          ((TopCat.toSSet.obj (TopCat.of X)).chainComplex (ModuleCat.of R (ULift.{u} R))).d
            (j + 1) j) ≫
          (sigmaULiftIsoFinsupp R _ ≪≫
            LinearEquiv.toModuleIso (Finsupp.domLCongr (R := R) (M := R)
              (TopCat.toSSetObjEquiv (TopCat.of X) _))).hom
      rw [SSet.ιChainComplex_d, Preadditive.sum_comp, concreteSingularChainComplex_d_succ]
      apply ModuleCat.hom_ext
      refine LinearMap.ext fun ⟨r⟩ ↦ ?_
      simp only [ModuleCat.hom_comp, ModuleCat.hom_sum, Preadditive.zsmul_comp, ModuleCat.hom_zsmul,
        Iso.trans_hom, LinearEquiv.toModuleIso_hom, SSet.ιChainComplex, ModuleCat.hom_ofHom,
        LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply,
        LinearEquiv.coe_toLinearMap]
      have h1 : ∀ (k : ℕ) (y : (TopCat.toSSet.obj (TopCat.of X)) _⦋k⦌),
          (sigmaULiftIsoFinsupp R _).hom.hom
            ((Sigma.ι (fun _ ↦ ModuleCat.of R (ULift.{u} R)) y).hom (ULift.up r)) =
            Finsupp.single y r :=
        fun _ y ↦ sigmaULiftIsoFinsupp_hom_apply R _ y r
      rw [h1 (j + 1) x, Finsupp.domLCongr_single, concreteBoundary_single]
      refine Finset.sum_congr (M := ConcreteChain R X j) rfl fun k _ ↦ ?_
      rw [h1 j ((TopCat.toSSet.obj (TopCat.of X)).δ k x), Finsupp.domLCongr_single]
      have hδ : TopCat.toSSetObjEquiv (TopCat.of X) _
          ((TopCat.toSSet.obj (TopCat.of X)).δ k x) =
          (TopCat.toSSetObjEquiv (TopCat.of X) _ x).comp (stdFaceMap k) := by
        ext t
        exact TopCat.toSSetObjEquiv_δ_apply x k t
      rw [hδ, ← Int.cast_smul_eq_zsmul R]
      simp)

/-- Action of `singularChainComplexIsoConcrete` on a single simplex generator. -/
theorem singularChainComplexIsoConcrete_hom_f_ι_apply (R : Type) [CommRing R]
    (X : Type u) [TopologicalSpace X] (n : ℕ)
    (x : (TopCat.toSSet.obj (TopCat.of X)) _⦋n⦌) (r : R) :
    ((TopCat.toSSet.obj (TopCat.of X)).ιChainComplex x ≫
      (singularChainComplexIsoConcrete R X).hom.f n).hom (ULift.up r) =
      Finsupp.single (TopCat.toSSetObjEquiv (TopCat.of X) _ x) r := by
  have h1 : (sigmaULiftIsoFinsupp R _).hom.hom
      ((Sigma.ι (fun _ ↦ ModuleCat.of R (ULift.{u} R)) x).hom (ULift.up r)) =
      Finsupp.single x r :=
    sigmaULiftIsoFinsupp_hom_apply R _ x r
  change (Finsupp.domLCongr (R := R) (M := R) (TopCat.toSSetObjEquiv (TopCat.of X) _))
      ((sigmaULiftIsoFinsupp R _).hom.hom
        ((Sigma.ι (fun _ ↦ ModuleCat.of R (ULift.{u} R)) x).hom (ULift.up r))) = _
  rw [h1, Finsupp.domLCongr_single]

/-- Naturality of `singularChainComplexIsoConcrete` with respect to continuous maps. -/
theorem singularChainComplexIsoConcrete_naturality (R : Type) [CommRing R] {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) :
    ((singularChainComplexFunctor (ModuleCat.{u} R)).obj
        (ModuleCat.of R (ULift.{u} R))).map (TopCat.ofHom f) ≫
      (singularChainComplexIsoConcrete R Y).hom =
    (singularChainComplexIsoConcrete R X).hom ≫ concreteSingularChainMap R f := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply SSet.chainComplex_hom_ext
  intro x
  change ((TopCat.toSSet.obj (TopCat.of X)).ιChainComplex x ≫
      (SSet.chainComplexMap (TopCat.toSSet.map (TopCat.ofHom f))
        (ModuleCat.of R (ULift.{u} R))).f n) ≫
      ((singularChainComplexIsoConcrete R Y).hom).f n =
    ((TopCat.toSSet.obj (TopCat.of X)).ιChainComplex x ≫
      ((singularChainComplexIsoConcrete R X).hom).f n) ≫ (concreteSingularChainMap R f).f n
  rw [SSet.ι_chainComplexMap_f]
  apply ModuleCat.hom_ext
  refine LinearMap.ext fun ⟨r⟩ ↦ ?_
  rw [ModuleCat.hom_comp, LinearMap.comp_apply, singularChainComplexIsoConcrete_hom_f_ι_apply,
    singularChainComplexIsoConcrete_hom_f_ι_apply]
  simp only [concreteSingularChainMap_f, ModuleCat.hom_ofHom, concreteMapChain_single]
  rfl

/-- Linear equivalence between `SingularHomology R X n` and the `n`-th homology of
`concreteSingularChainComplex R X`. -/
def singularHomologyIsoConcrete (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
    (n : ℕ) :
    SingularHomology R X n ≅ (concreteSingularChainComplex R X).homology n :=
  HomologicalComplex.homologyMapIso (singularChainComplexIsoConcrete R X) n

end ConcreteChainComplex

/-- Weights of a standard face map on the standard simplex. -/
theorem weights_stdFaceMap_apply {n : ℕ} (k : Fin (n + 2))
    (t : StdSimplex ℝ (Fin (n + 1))) (j : Fin (n + 2)) :
    (stdFaceMap k t).weights j =
      ∑ i : Fin (n + 1), if k.succAbove i = j then t.weights i else 0 := by
  change (StdSimplex.map k.succAbove t).weights j = _
  rw [StdSimplex.weights_map, Finsupp.mapDomain_fintype, Finsupp.coe_finsetSum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [Finsupp.single_apply]

/-- Each barycentric weight coordinate on the standard simplex is continuous. -/
theorem continuous_stdSimplex_weights_apply {n : ℕ} (i : Fin (n + 1)) :
    Continuous (fun u : StdSimplex ℝ (Fin (n + 1)) ↦ u.weights i) :=
  (continuous_apply i).comp
    (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))).continuous

end TopologyByExample
