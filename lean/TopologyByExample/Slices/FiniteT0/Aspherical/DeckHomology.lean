/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.RepresentationTheory.Coinvariants
public import Mathlib.RepresentationTheory.Rep.Iso
public import Mathlib.CategoryTheory.Abelian.Projective.Resolution
public import Mathlib.RingTheory.Noetherian.Orzech
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Slices.FiniteT0.Aspherical.PartialResolution
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Group homology from an acyclic regular covering

The singular chains of the covering space form a projective resolution of the trivial
representation when the total space is acyclic. The base space has the coinvariant
chain complex of that resolution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits Convexity Finsupp

universe u

namespace TopologyByExample

section Permutation

variable (R : Type) [CommRing R] (G : Type u) [Group G]
variable (S : Type u) [MulAction G S]

private def deckPermutation : Representation R G (S →₀ R) where
  toFun g := Finsupp.lmapDomain R R (g • ·)
  map_one' := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    simp
  map_mul' g h := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    simp [mul_smul]

@[simp]
private theorem deckPermutation_single (g : G) (s : S) (r : R) :
    deckPermutation R G S g (Finsupp.single s r) = Finsupp.single (g • s) r :=
  Finsupp.mapDomain_single

variable {G S} {T : Type u} (q : S → T) (lift : T → S)
variable (h_lift : Function.RightInverse lift q)

private def basisMap (f : S → T) : (S →₀ R) →ₗ[R] (T →₀ R) :=
  Finsupp.lmapDomain R R f

private theorem basisMap_single (s : S) (r : R) :
    basisMap R q (Finsupp.single s r) = Finsupp.single (q s) r :=
  Finsupp.mapDomain_single

variable (h_invariant : ∀ (g : G) (s : S), q (g • s) = q s)

private def coinvariantBasisMap :
    (deckPermutation R G S).Coinvariants →ₗ[R] (T →₀ R) :=
  Representation.Coinvariants.lift (deckPermutation R G S) (basisMap R q) (fun g ↦ by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    simp [basisMap_single, h_invariant])

variable (h_orbit : ∀ s : S, ∃ g : G, g • lift (q s) = s)

include h_lift h_orbit in
private theorem coinvariantBasisMap_bijective :
    Function.Bijective (coinvariantBasisMap R q h_invariant) := by
  let inv : (T →₀ R) →ₗ[R] (deckPermutation R G S).Coinvariants :=
    Representation.Coinvariants.mk _ ∘ₗ basisMap R lift
  have hleft : inv ∘ₗ coinvariantBasisMap R q h_invariant = LinearMap.id := by
    apply Representation.Coinvariants.hom_ext
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    obtain ⟨g, hg⟩ := h_orbit s
    change Representation.Coinvariants.mk _ (basisMap R lift
      ((coinvariantBasisMap R q h_invariant)
        (Representation.Coinvariants.mk _ (Finsupp.single s r)))) = _
    rw [coinvariantBasisMap, Representation.Coinvariants.lift_mk, basisMap_single, basisMap_single]
    change Representation.Coinvariants.mk _ (Finsupp.single (lift (q s)) r) =
      Representation.Coinvariants.mk _ (Finsupp.single s r)
    calc
      _ = Representation.Coinvariants.mk _ (deckPermutation R G S g
          (Finsupp.single (lift (q s)) r)) :=
        (Representation.Coinvariants.mk_self_apply _ _ _).symm
      _ = _ := by rw [deckPermutation_single, hg]
  have hright : coinvariantBasisMap R q h_invariant ∘ₗ inv = LinearMap.id := by
    refine Finsupp.lhom_ext' fun t ↦ LinearMap.ext fun r ↦ ?_
    simp [inv, coinvariantBasisMap, basisMap_single, h_lift t]
  exact ⟨(show Function.LeftInverse inv (coinvariantBasisMap R q h_invariant) from
    fun x ↦ LinearMap.congr_fun hleft x).injective,
    (show Function.RightInverse inv (coinvariantBasisMap R q h_invariant) from
    fun x ↦ LinearMap.congr_fun hright x).surjective⟩

variable (h_orbit_unique : ∀ s : S, ∃! g : G, g • lift (q s) = s)

include h_invariant h_orbit_unique in
private theorem deckPermutation_projective :
    Projective (Rep.of (deckPermutation R G S)) where
  factors {E X} f e _ := by
    classical
    choose pre hpre using (Rep.epi_iff_surjective e).1 inferInstance
    let g : S → G := fun s ↦ (h_orbit_unique s).choose
    have hg (s : S) : g s • lift (q s) = s := (h_orbit_unique s).choose_spec.1
    have hmul (a : G) (s : S) : g (a • s) = a * g s := by
      symm
      apply (h_orbit_unique (a • s)).choose_spec.2
      rw [mul_smul, h_invariant, hg]
    let x : T → E := fun t ↦ pre (f.hom (Finsupp.single (lift t) 1))
    let l : (S →₀ R) →ₗ[R] E :=
      Finsupp.lsum R fun s ↦ LinearMap.smulRight LinearMap.id (E.ρ (g s) (x (q s)))
    have hl (s : S) (r : R) : l (Finsupp.single s r) = r • E.ρ (g s) (x (q s)) := by
      simp [l]
    let ff : Rep.of (deckPermutation R G S) ⟶ E := Rep.ofHom ⟨l, fun a ↦ by
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
      simp [hl, hmul, h_invariant]⟩
    refine ⟨ff, Rep.hom_ext (Representation.IntertwiningMap.ext ?_)⟩
    change (e.hom.toLinearMap ∘ₗ l) = f.hom.toLinearMap
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change e.hom (l (Finsupp.single s r)) = f.hom (Finsupp.single s r)
    rw [hl, map_smul, Rep.hom_comm_apply, hpre]
    rw [← Rep.hom_comm_apply f, deckPermutation_single, hg, ← map_smul,
      Finsupp.smul_single, smul_eq_mul, mul_one]

end Permutation

section Cover

variable {E X G : Type u} [TopologicalSpace E] [TopologicalSpace X]
variable [Group G] [MulAction G E] [ContinuousConstSMul G E] {p : E → X}
variable (hp : IsQuotientCoveringMap p G)

private abbrev DeckSimplex (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- The action on singular simplices is postcomposition with the deck action. -/
local instance deckSimplexAction (n : ℕ) : MulAction G (C(StdSimplex ℝ (Fin (n + 1)), E)) where
  smul g s := ⟨fun t ↦ g • s t, (continuous_const_smul g).comp s.continuous⟩
  one_smul s := ContinuousMap.ext fun t ↦ one_smul G (s t)
  mul_smul g h s := ContinuousMap.ext fun t ↦ mul_smul g h (s t)


private abbrev DeckDomain (n : ℕ) := StdSimplex ℝ (Fin (n + 1))

private def simplexCarrier (n : ℕ) : Set (Fin (n + 1) → ℝ) :=
  {f | (∀ i, 0 ≤ f i) ∧ ∑ i, f i = 1}

private def deckProject (n : ℕ) (s : DeckSimplex E n) : DeckSimplex X n :=
  (⟨p, hp.continuous⟩ : C(E, X)).comp s

private theorem deckProject_invariant (n : ℕ) (g : G) (s : DeckSimplex E n) :
    deckProject hp n (g • s) = deckProject hp n s :=
  ContinuousMap.ext fun _ ↦ hp.map_smul g

private def simplexHomeomorph (n : ℕ) :
    DeckDomain n ≃ₜ ↑(simplexCarrier n) := by
  classical
  let F (s : DeckDomain n) : simplexCarrier n :=
    ⟨s.weights, s.nonneg, by
      rw [← Finsupp.sum_fintype s.weights (fun _ r ↦ r) (fun _ ↦ rfl)]
      exact s.total⟩
  have hF : Function.Bijective F := by
    constructor
    · intro s t h
      apply StdSimplex.ext
      ext i
      exact congrArg (fun f : simplexCarrier n ↦ f.val i) h
    · rintro ⟨v, hv, hs⟩
      refine ⟨⟨Finsupp.equivFunOnFinite.symm v, fun i ↦ hv i, ?_⟩, rfl⟩
      simpa [Finsupp.sum_fintype] using hs
  let e := Equiv.ofBijective F hF
  refine
    { toEquiv := e
      continuous_toFun := (StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous.subtype_mk _
      continuous_invFun := ?_ }
  rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ _).continuous_iff]
  convert continuous_subtypeVal using 1
  ext s i
  exact congrArg (fun f : simplexCarrier n ↦ f.val i) (e.apply_symm_apply s)

private theorem simplexConvex (n : ℕ) : Convex ℝ (simplexCarrier n) := by
  intro x hx y hy a b ha hb hab
  refine ⟨fun i ↦ add_nonneg (mul_nonneg ha (hx.1 i)) (mul_nonneg hb (hy.1 i)), ?_⟩
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
    ← Finset.mul_sum, hx.2, hy.2, mul_one, hab]

omit [ContinuousConstSMul G E] in
private theorem deckProject_lift (n : ℕ) (t : DeckSimplex X n) (a : DeckDomain n) (x : E)
    (hx : p x = t a) : ∃! s : DeckSimplex E n, s a = x ∧ deckProject hp n s = t := by
  let : ContractibleSpace (simplexCarrier n) :=
    (simplexConvex n).contractibleSpace ⟨_, ((simplexHomeomorph n) (StdSimplex.single 0)).property⟩
  let : ContractibleSpace (DeckDomain n) :=
    (simplexHomeomorph n).contractibleSpace_iff.mpr inferInstance
  let : LocallyPathConnectedSpace (simplexCarrier n) :=
    (simplexConvex n).locallyPathConnectedSpace _
  let : LocallyPathConnectedSpace (DeckDomain n) :=
    (simplexHomeomorph n).symm.locallyPathConnectedSpace
  have h := hp.isCoveringMap.existsUnique_continuousMap_lifts t a x hx
  obtain ⟨s, hs, hs_unique⟩ := h
  refine ⟨s, ⟨hs.1, ContinuousMap.ext (congrFun hs.2)⟩, fun r hr ↦ ?_⟩
  exact hs_unique r ⟨hr.1, congrArg DFunLike.coe hr.2⟩

omit [ContinuousConstSMul G E] in
private theorem deckProject_surjective (n : ℕ) : Function.Surjective (deckProject hp n) := by
  intro t
  let a : DeckDomain n := StdSimplex.single 0
  obtain ⟨x, hx⟩ := hp.surjective (t a)
  obtain ⟨s, hs, _⟩ := deckProject_lift hp n t a x hx
  exact ⟨s, hs.2⟩

private theorem deckProject_orbit (n : ℕ) (r s : DeckSimplex E n)
    (hrs : deckProject hp n r = deckProject hp n s) : ∃! g : G, g • r = s := by
  let a : DeckDomain n := StdSimplex.single 0
  let x : p ⁻¹' {p (r a)} := ⟨r a, rfl⟩
  let y : p ⁻¹' {p (r a)} := ⟨s a, (congrArg (fun f : DeckSimplex X n ↦ f a) hrs).symm⟩
  let g := hp.fiberEquivGroup x y
  have hg : g • r a = s a := hp.fiberEquivGroup_smul_self x
  refine ⟨g, ?_, fun h hh ↦ ?_⟩
  · have hv : p (s a) = deckProject hp n s a := rfl
    obtain ⟨u, _, hu⟩ := deckProject_lift hp n (deckProject hp n s) a (s a) hv
    exact (hu (g • r) ⟨hg, (deckProject_invariant hp n g r).trans hrs⟩).trans
      (hu s ⟨rfl, rfl⟩).symm
  · exact ((hp.fiberEquivGroup_eq_iff x y h).2
      (congrArg (fun f : DeckSimplex E n ↦ f a) hh).symm).symm


variable (R : Type) [CommRing R]

private abbrev deckRep (E : Type u) [TopologicalSpace E] [MulAction G E]
    [ContinuousConstSMul G E] (n : ℕ) :=
  Rep.of (deckPermutation R G (DeckSimplex E n))

private def deckBoundary (n : ℕ) : deckRep (G := G) R E (n + 1) ⟶ deckRep R E n :=
  Rep.ofHom ⟨concreteBoundary R E n, fun g ↦ by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change concreteBoundary R E n (deckPermutation R G _ g (Finsupp.single s r)) =
      deckPermutation R G _ g (concreteBoundary R E n (Finsupp.single s r))
    simp only [deckPermutation_single, concreteBoundary_single, map_sum, map_smul]
    rfl⟩

private abbrev deckComplex : ChainComplex (Rep.{u} R G) ℕ where
  X := deckRep R E
  d i j := if h : j + 1 = i then eqToHom (by rw [h]) ≫ deckBoundary R j else 0
  shape i j hij := by
    have hh : ¬(j + 1 = i) := fun h ↦ hij h
    simp [hh]
  d_comp_d' i j k hij hjk := by
    change j + 1 = i at hij
    change k + 1 = j at hjk
    subst hij
    subst hjk
    simp only [↓reduceDIte, eqToHom_refl, Category.id_comp]
    exact Rep.hom_ext (Representation.IntertwiningMap.ext
      (concreteBoundary_comp_concreteBoundary R E k))

private theorem deckComplex_d_succ (n : ℕ) :
    (deckComplex (G := G) (E := E) R).d (n + 1) n = deckBoundary R n := by
  simp [deckComplex]

private def deckComplexForgetIso :
    ((forget₂ (Rep.{u} R G) (ModuleCat.{u} R)).mapHomologicalComplex _).obj
      (deckComplex (E := E) R) ≅ concreteSingularChainComplex R E :=
  HomologicalComplex.Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun i j h ↦ by
    change j + 1 = i at h
    subst i
    simp only [Iso.refl_hom, Category.id_comp, Category.comp_id]
    simp [deckComplex, deckBoundary, Functor.mapHomologicalComplex])

private def deckAug : deckRep (G := G) R E 0 ⟶ Rep.trivial R G (ULift.{u} R) :=
  Rep.ofHom ⟨Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap), fun g ↦ by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change (Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap))
      (deckPermutation R G _ g (Finsupp.single s r)) =
      (Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap)) (Finsupp.single s r)
    simp only [deckPermutation_single, Finsupp.lsum_single]
  ⟩

private theorem deckAug_single (s : DeckSimplex E 0) (r : R) :
    (deckAug (G := G) R).hom (Finsupp.single s r) = ULift.up r := by
  change (Finsupp.lsum R (fun _ ↦ ULift.moduleEquiv.symm.toLinearMap)) (Finsupp.single s r) = _
  rw [Finsupp.lsum_single]
  rfl

private theorem deckAug_comp :
    (deckComplex (G := G) (E := E) R).d 1 0 ≫ deckAug R = 0 := by
    rw [deckComplex_d_succ]
    apply Rep.hom_ext
    apply Representation.IntertwiningMap.ext
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change (deckAug (G := G) R).hom (concreteBoundary R E 0 (Finsupp.single s r)) = 0
    rw [concreteBoundary_single, Fin.sum_univ_two, map_add, map_smul, map_smul]
    rw [deckAug_single R (s.comp (stdFaceMap 0)) r,
      deckAug_single R (s.comp (stdFaceMap 1)) r]
    simp

private def deckToSingle : deckComplex (E := E) R ⟶
    (ChainComplex.single₀ (Rep.{u} R G)).obj (Rep.trivial R G (ULift.{u} R)) :=
  ((deckComplex (E := E) R).toSingle₀Equiv _).symm ⟨deckAug R, deckAug_comp R⟩

private theorem deckToSingle_f_zero :
    (deckToSingle (G := G) (E := E) R).f 0 = deckAug R :=
  ChainComplex.toSingle₀Equiv_symm_apply_f_zero _ _

private def deckCoinvariantIsoAt (n : ℕ) :
    (Rep.coinvariantsFunctor R G).obj (deckRep R E n) ≅
      (concreteSingularChainComplex R X).X n := by
  let q := deckProject hp n
  let l := (deckProject_surjective hp n).hasRightInverse.choose
  have hl : Function.RightInverse l q :=
    (deckProject_surjective hp n).hasRightInverse.choose_spec
  exact (LinearEquiv.ofBijective (coinvariantBasisMap R q (deckProject_invariant hp n))
    (coinvariantBasisMap_bijective R q l hl (deckProject_invariant hp n) fun s ↦
      (deckProject_orbit hp n (l (q s)) s (hl _)).exists)).toModuleIso

private theorem deckCoinvariantIsoAt_mk (n : ℕ) (s : DeckSimplex E n) (r : R) :
    (deckCoinvariantIsoAt hp R n).hom
      (Representation.Coinvariants.mk _ (Finsupp.single s r)) =
      Finsupp.single (deckProject hp n s) r := by
  change coinvariantBasisMap R _ (deckProject_invariant hp n)
    (Representation.Coinvariants.mk _ (Finsupp.single s r)) = _
  rw [coinvariantBasisMap, Representation.Coinvariants.lift_mk, basisMap_single]

private def deckCoinvariantComplexIso :
    ((Rep.coinvariantsFunctor R G).mapHomologicalComplex _).obj
      (deckComplex (E := E) R) ≅ concreteSingularChainComplex R X :=
  HomologicalComplex.Hom.isoOfComponents (deckCoinvariantIsoAt hp R) (fun i j h ↦ by
    change j + 1 = i at h
    subst i
    change (deckCoinvariantIsoAt hp R (j + 1)).hom ≫
        (concreteSingularChainComplex R X).d (j + 1) j =
      (Rep.coinvariantsFunctor R G).map ((deckComplex (E := E) R).d (j + 1) j) ≫
        (deckCoinvariantIsoAt hp R j).hom
    rw [deckComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    apply Representation.Coinvariants.hom_ext
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
    change concreteBoundary R X j ((deckCoinvariantIsoAt hp R (j + 1)).hom
        (Representation.Coinvariants.mk _ (Finsupp.single s r))) =
      (deckCoinvariantIsoAt hp R j).hom
        (Representation.Coinvariants.mk _ (concreteBoundary R E j (Finsupp.single s r)))
    rw [deckCoinvariantIsoAt_mk]
    simp only [concreteBoundary_single, map_sum, map_smul]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    congr 1
    rw [deckCoinvariantIsoAt_mk]
    rfl)


private theorem deckToSingle_quasiIsoAtZero [PathConnectedSpace E] [IsNoetherianRing R] :
    QuasiIsoAt (deckToSingle (G := G) (E := E) R) 0 := by
  let F := forget₂ (Rep.{u} R G) (ModuleCat.{u} R)
  let K := (F.mapHomologicalComplex (ComplexShape.down ℕ)).obj (deckComplex (E := E) R)
  let L := (ChainComplex.single₀ (ModuleCat.{u} R)).obj (ModuleCat.of R (ULift.{u} R))
  let e := HomologicalComplex.singleMapHomologicalComplex F (ComplexShape.down ℕ) 0
  let π : K ⟶ L := (F.mapHomologicalComplex _).map (deckToSingle (G := G) (E := E) R) ≫ e.hom.app _
  have hπ : QuasiIsoAt π 0 := by
    rw [quasiIsoAt_iff_isIso_homologyMap]
    let e₀ := HomologicalComplex.homologyMapIso (deckComplexForgetIso (G := G) (E := E) R) 0
    let h₀ : K.homology 0 ≃ₗ[R] ULift.{u} R :=
      e₀.toLinearEquiv.trans
        (((singularHomologyIsoConcrete R E 0).symm.toLinearEquiv.trans
          (pathConnectedSingularHomologyZeroEquiv R)).trans ULift.moduleEquiv.symm)
    let j := HomologicalComplex.singleObjHomologySelfIso (ComplexShape.down ℕ) 0
      (ModuleCat.of R (ULift.{u} R))
    have hs : Function.Surjective (HomologicalComplex.homologyMap π 0 ≫ j.hom) := by
      intro r
      obtain ⟨x⟩ := (inferInstance : Nonempty E)
      let s : DeckSimplex E 0 := ContinuousMap.const _ x
      refine ⟨K.homologyπ 0 ((ChainComplex.cycles₀Iso K).inv (Finsupp.single s r.down)), ?_⟩
      have hcomp : (ChainComplex.cycles₀Iso K).inv ≫ K.homologyπ 0 ≫
          HomologicalComplex.homologyMap π 0 ≫ j.hom = π.f 0 := by
        rw [HomologicalComplex.homologyπ_naturality_assoc,
          HomologicalComplex.homologyπ_singleObjHomologySelfIso_hom,
          HomologicalComplex.singleObjCyclesSelfIso_hom, HomologicalComplex.cyclesMap_i_assoc]
        simp only [ChainComplex.single₀ObjXSelf, Iso.refl_hom]
        rw [← Category.assoc, HomologicalComplex.iCyclesIso_inv_hom_id, Category.id_comp,
          Category.comp_id]
      change ((ChainComplex.cycles₀Iso K).inv ≫ K.homologyπ 0 ≫
          HomologicalComplex.homologyMap π 0 ≫ j.hom) (Finsupp.single s r.down) = r
      rw [hcomp]
      change (deckAug (G := G) R).hom (Finsupp.single s r.down) = r
      exact deckAug_single R s r.down
    let f : ULift.{u} R →ₗ[R] ULift.{u} R :=
      (HomologicalComplex.homologyMap π 0 ≫ j.hom).hom ∘ₗ h₀.symm.toLinearMap
    have hsurj : Function.Surjective f := hs.comp h₀.symm.surjective
    have hinj := IsNoetherian.injective_of_surjective_endomorphism f hsurj
    have hmono : Function.Injective (HomologicalComplex.homologyMap π 0 ≫ j.hom) := by
      intro a b hab
      apply h₀.injective
      apply hinj
      simpa [f] using hab
    have : IsIso (HomologicalComplex.homologyMap π 0 ≫ j.hom) :=
      (ConcreteCategory.isIso_iff_bijective _).2 ⟨hmono, hs⟩
    exact IsIso.of_isIso_comp_right (HomologicalComplex.homologyMap π 0) j.hom
  rw [← HomologicalComplex.quasiIsoAt_map_iff_of_preservesHomology _ F]
  exact quasiIsoAt_of_comp_right _ _ 0 (hφφ' := hπ)

private theorem deckToSingle_quasiIsoAtSucc (n : ℕ)
    (hE : IsZero (SingularHomology R E (n + 1))) :
    QuasiIsoAt (deckToSingle (G := G) (E := E) R) (n + 1) := by
  let F := forget₂ (Rep.{u} R G) (ModuleCat.{u} R)
  rw [← HomologicalComplex.quasiIsoAt_map_iff_of_preservesHomology _ F]
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have hK := hE.of_iso
    (HomologicalComplex.homologyMapIso (deckComplexForgetIso (G := G) (E := E) R) (n + 1) ≪≫
      (singularHomologyIsoConcrete R E (n + 1)).symm)
  let e := HomologicalComplex.singleMapHomologicalComplex F (ComplexShape.down ℕ) 0
  let N := Rep.trivial R G (ULift.{u} R)
  have hL₀ := HomologicalComplex.isZero_single_obj_homology (ComplexShape.down ℕ) 0
    (F.obj N) (n + 1) (Nat.succ_ne_zero n)
  have hL := hL₀.of_iso (HomologicalComplex.homologyMapIso (e.app N) (n + 1))
  exact hK.isIso hL _

private theorem deckToSingle_quasiIso [PathConnectedSpace E] [IsNoetherianRing R]
    (hacyclic : ∀ n, IsZero (SingularHomology R E (n + 1))) :
    QuasiIso (deckToSingle (G := G) (E := E) R) :=
  ⟨fun | 0 => deckToSingle_quasiIsoAtZero R
       | n + 1 => deckToSingle_quasiIsoAtSucc R n (hacyclic n)⟩

include hp in
private theorem deckComplex_projective (n : ℕ) :
    Projective ((deckComplex (G := G) (E := E) R).X n) := by
  let l := (deckProject_surjective hp n).hasRightInverse.choose
  have hl : Function.RightInverse l (deckProject hp n) :=
    (deckProject_surjective hp n).hasRightInverse.choose_spec
  exact deckPermutation_projective R (deckProject hp n) l (deckProject_invariant hp n)
    fun s ↦ deckProject_orbit hp n (l (deckProject hp n s)) s (hl _)

/-- The acyclic total space gives a projective resolution of the trivial representation. -/
def deckResolution [PathConnectedSpace E] [IsNoetherianRing R]
    (hacyclic : ∀ n, IsZero (SingularHomology R E (n + 1))) :
    ProjectiveResolution (Rep.trivial R G (ULift.{u} R)) where
  complex := deckComplex R
  π := deckToSingle R
  quasiIso := deckToSingle_quasiIso R hacyclic
  projective := deckComplex_projective hp R

/-- The singular homology of a regular quotient of an acyclic space is the homology of the
coinvariants of any projective resolution of the trivial representation. -/
def singularHomologyIsoCoinvariantsOfCover [PathConnectedSpace E] [IsNoetherianRing R]
    (hacyclic : ∀ n, IsZero (SingularHomology R E (n + 1)))
    (P : ProjectiveResolution (Rep.trivial R G (ULift.{u} R))) (n : ℕ) :
    SingularHomology R X n ≅
      (((Rep.coinvariantsFunctor R G).mapHomologicalComplex _).obj P.complex).homology n :=
  singularHomologyIsoConcrete R X n ≪≫
    (HomologicalComplex.homologyMapIso (deckCoinvariantComplexIso hp R) n).symm ≪≫
    isoOfQuasiIsoAt ((Rep.coinvariantsFunctor R G).mapHomotopyEquiv
      ((deckResolution hp R hacyclic).homotopyEquiv P)).hom n

include hp in
/-- If the total space has zero first homology, the quotient's second homology maps onto
the second homology of the coinvariants of a projective resolution. -/
theorem exists_epi_secondHomologyCoinvariantsOfCover
    [PathConnectedSpace E] [IsNoetherianRing R] (hE : IsZero (SingularHomology R E 1))
    (P : ProjectiveResolution (Rep.trivial R G (ULift.{u} R))) :
    ∃ f : SingularHomology R X 2 ⟶
        (((Rep.coinvariantsFunctor R G).mapHomologicalComplex _).obj P.complex).homology 2,
      Epi f := by
  let K := deckComplex (G := G) (E := E) R
  let aug := deckAug (G := G) (E := E) R
  have comp : K.d 1 0 ≫ aug = 0 := deckAug_comp R
  have haug := deckToSingle_quasiIsoAtZero (G := G) (E := E) R
  rw [ChainComplex.quasiIsoAt₀_iff, ShortComplex.quasiIso_iff_of_zeros'] at haug
  · have h₀ : (ShortComplex.mk _ _ comp).Exact ∧ Epi aug := by
      simpa only [HomologicalComplex.shortComplexFunctor', deckToSingle_f_zero,
        ChainComplex.single₀ObjXSelf, K, aug] using haug
    have := h₀.2
    have hz : K.ExactAt 1 :=
      (quasiIsoAt_iff_exactAt' _ _ (ChainComplex.exactAt_succ_single_obj _ 0)).mp
        (deckToSingle_quasiIsoAtSucc R 0 hE)
    have : EnoughProjectives (Rep.{u} R G) :=
      Rep.equivalenceModuleMonoidAlgebra.enoughProjectives_iff.2
        ModuleCat.enoughProjectives.{u}
    obtain ⟨f, hf⟩ := exists_epi_secondHomology_of_partial_resolution
      (Rep.coinvariantsFunctor R G) K (deckComplex_projective hp R) aug comp h₀.1 hz P
    let e := singularHomologyIsoConcrete R X 2 ≪≫
      (HomologicalComplex.homologyMapIso (deckCoinvariantComplexIso hp R) 2).symm
    exact ⟨e.hom ≫ f, inferInstance⟩
  all_goals rfl

end Cover

/-- Reindexing the deck action along a group isomorphism gives a regular covering
with the new deck group. -/
theorem isQuotientCoveringMap_compMulEquiv {E X G H : Type*}
    [TopologicalSpace E] [TopologicalSpace X] [Group G] [Group H] [MulAction G E]
    {p : E → X} (hp : IsQuotientCoveringMap p G) (e : H ≃* G) :
    letI := MulAction.compHom E e.toMonoidHom
    IsQuotientCoveringMap p H := by
  let := MulAction.compHom E e.toMonoidHom
  refine ⟨hp.toIsQuotientMap, ⟨fun h ↦ hp.continuous_const_smul (e h)⟩, ?_, ?_⟩
  · intro x y
    rw [hp.apply_eq_iff_mem_orbit]
    constructor
    · rintro ⟨g, rfl⟩
      exact ⟨e.symm g, show e (e.symm g) • y = g • y by rw [e.apply_symm_apply]⟩
    · rintro ⟨h, rfl⟩
      exact ⟨e h, rfl⟩
  · intro x
    obtain ⟨U, hU, h⟩ := hp.disjoint x
    exact ⟨U, hU, fun g hg ↦ e.injective (by simpa only [map_one] using h (e g) hg)⟩

/-- Any two regular quotients of acyclic spaces with the same deck group have isomorphic
singular homology. -/
def singularHomologyIsoOfAcyclicRegularCovers {E X F Y G : Type u}
    [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace Y]
    [Group G] [MulAction G E] [MulAction G F] [PathConnectedSpace E] [PathConnectedSpace F]
    {p : E → X} {q : F → Y} (hp : IsQuotientCoveringMap p G) (hq : IsQuotientCoveringMap q G)
    (R : Type) [CommRing R] [IsNoetherianRing R]
    (he : ∀ n, IsZero (SingularHomology R E (n + 1)))
    (hf : ∀ n, IsZero (SingularHomology R F (n + 1))) (n : ℕ) :
    SingularHomology R X n ≅ SingularHomology R Y n := by
  letI := hp.toContinuousConstSMul
  letI := hq.toContinuousConstSMul
  let P := deckResolution hq R hf
  exact singularHomologyIsoCoinvariantsOfCover hp R he P n ≪≫
    (HomologicalComplex.homologyMapIso (deckCoinvariantComplexIso hq R) n
      ≪≫ (singularHomologyIsoConcrete R Y n).symm)

end TopologyByExample
