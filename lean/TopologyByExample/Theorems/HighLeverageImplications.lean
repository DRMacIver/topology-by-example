/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SingularHomologyHurewicz
import Mathlib.Tactic.TypeStar

/-!
# High-leverage ZFC and conditional topological implications

This file proves high-leverage missing implications across four domains:

1. **Generalized Continuum Hypothesis cardinal collapse:** Under `GCH`, every space of
   cardinality strictly less than `2 ^ 𝔠` has cardinality at most `𝔠`.
2. **Path-componentwise Hurewicz implications (ZFC, no path-connectedness required):**
   Decomposing `H₁(X; ℤ)` via chain retractions onto each path component `pathComponent x`
   yields:
   * `AbelianFundamentalGroupSpace ∧ TorsionFreeHomologySpace → TorsionFreeFundamentalGroupSpace`
   * `AbelianFundamentalGroupSpace ∧ FinitelyGeneratedHomologySpace →`
     `FinitelyGeneratedFundamentalGroupSpace`
   * `AbelianFundamentalGroupSpace ∧ TrivialFirstHomologySpace → FiniteFundamentalGroupSpace`
   * `AbelianFundamentalGroupSpace ∧ TrivialFirstHomologySpace → TorsionFreeFundamentalGroupSpace`
   * `AbelianFundamentalGroupSpace ∧ TrivialFirstHomologySpace →`
     `FinitelyGeneratedFundamentalGroupSpace`
   * `FiniteFundamentalGroupSpace ∧ TorsionFreeHomologySpace → TrivialFirstHomologySpace`
   * `FiniteFundamentalGroupSpace ∧ TorsionFreeFundamentalGroupSpace → TrivialFirstHomologySpace`
3. **Covering implications from countable spread and countable extent (ZFC):**
   Via a Zorn's lemma maximal-discrete-selector construction:
   * `CountableSpread X ∧ SubmetacompactSpace X → LindelofSpace X`
   * `CountableSpread X ∧ MetaLindelofSpace X → LindelofSpace X`
   * `CountableExtent X ∧ T1Space X ∧ SubmetacompactSpace X → LindelofSpace X`
   * `CountableExtent X ∧ T1Space X ∧ MetaLindelofSpace X → LindelofSpace X`
4. **Jones's lemma under `2 ^ ℵ₁ > 𝔠`:**
   Every separable normal space has countable extent whenever `2 ^ ℵ₁ ≠ 𝔠`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Convexity
open scoped unitInterval Cardinal

namespace TopologyByExample.HighLeverage

universe u

/-! ### 1. Generalized Continuum Hypothesis cardinal collapse -/

section GCHCardinal

/-- Under the Generalized Continuum Hypothesis, every space of cardinality strictly less than
`2 ^ 𝔠` has cardinality at most `𝔠`. -/
theorem gch_cardinalityLessThanTwoToContinuum_implies_cardinalityAtMostContinuum
    {X : Type u} (hgch : Cardinals.GCH.{u})
    (h : Cardinal.mk X < 2 ^ Cardinal.continuum.{u}) :
    Cardinal.mk X ≤ Cardinal.continuum.{u} := by
  by_contra hnot
  have hgt : Cardinal.continuum.{u} < Cardinal.mk X := lt_of_not_ge hnot
  exact Cardinals.not_strict_between_of_gch hgch
    (le_of_lt Cardinal.aleph0_lt_continuum) hgt h

end GCHCardinal

/-! ### 2. Path-componentwise Hurewicz implications -/

section PathComponentHurewicz

variable {X : Type u} [TopologicalSpace X]

/-- Every point in the image of a standard simplex lies in the same path component as its base
vertex `0`. -/
private theorem simplex_mem_pathComponent {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (t : StdSimplex ℝ (Fin (n + 1))) :
    s t ∈ pathComponent (s (StdSimplex.single 0)) := by
  have hjoined : Joined (s (StdSimplex.single 0)) (s t) :=
    ⟨(PathConnectedSpace.somePath (StdSimplex.single (R := ℝ) (0 : Fin (n + 1))) t).map
      s.continuous⟩
  exact hjoined

/-- A simplex whose base vertex lies in `pathComponent x` has its entire image in
`pathComponent x`. -/
private theorem simplex_range_subset_pathComponent {x : X} {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), X))
    (hs : s (StdSimplex.single 0) ∈ pathComponent x) :
    ∀ t, s t ∈ pathComponent x := fun t ↦ by
  have h1 : Joined x (s (StdSimplex.single 0)) := hs
  have h2 : Joined (s (StdSimplex.single 0)) (s t) := simplex_mem_pathComponent s t
  exact h1.trans h2

/-- Lift a simplex landing in `pathComponent x` to a simplex in the subtype `pathComponent x`. -/
private def liftSimplex {x : X} {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), X))
    (hs : s (StdSimplex.single 0) ∈ pathComponent x) :
    C(StdSimplex ℝ (Fin (n + 1)), pathComponent x) :=
  ⟨fun t ↦ ⟨s t, simplex_range_subset_pathComponent s hs t⟩, s.continuous.subtype_mk _⟩

/-- The continuous inclusion `pathComponent x → X`. -/
private def pathComponentIncl (x : X) : C(pathComponent x, X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

/-- Chain inclusion `C_n(pathComponent x; ℤ) →ₗ[ℤ] C_n(X; ℤ)`. -/
private noncomputable def chainIncl (x : X) (n : ℕ) :
    ConcreteChain ℤ (pathComponent x) n →ₗ[ℤ] ConcreteChain ℤ X n :=
  concreteMapChain ℤ (pathComponentIncl x) n

/-- Chain projection `C_n(X; ℤ) →ₗ[ℤ] C_n(pathComponent x; ℤ)` sending simplices in
`pathComponent x` to themselves and simplices in other path components to `0`. -/
private noncomputable def chainProj (x : X) (n : ℕ) :
    ConcreteChain ℤ X n →ₗ[ℤ] ConcreteChain ℤ (pathComponent x) n := by
  classical
  exact Finsupp.lsum ℤ fun s ↦
    if hs : s (StdSimplex.single 0) ∈ pathComponent x then
      LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ))
        (Finsupp.single (liftSimplex s hs) (1 : ℤ))
    else
      0

private theorem chainProj_single_of_mem {x : X} {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), X))
    (hs : s (StdSimplex.single 0) ∈ pathComponent x) (r : ℤ) :
    chainProj x n (Finsupp.single s r) = Finsupp.single (liftSimplex s hs) r := by
  classical
  simp only [chainProj, Finsupp.lsum_single, hs, ↓reduceDIte, LinearMap.smulRight_apply,
    LinearMap.id_apply, Finsupp.smul_single, smul_eq_mul, mul_one]

private theorem chainProj_single_of_not_mem {x : X} {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), X))
    (hs : s (StdSimplex.single 0) ∉ pathComponent x) (r : ℤ) :
    chainProj x n (Finsupp.single s r) = 0 := by
  classical
  simp only [chainProj, Finsupp.lsum_single, hs, ↓reduceDIte, LinearMap.zero_apply]

/-- `chainProj` is a left inverse to `chainIncl`. -/
private theorem chainProj_comp_chainIncl (x : X) (n : ℕ) :
    (chainProj x n).comp (chainIncl x n) = LinearMap.id := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  have hs : ((pathComponentIncl x).comp s) (StdSimplex.single 0) ∈ pathComponent x :=
    (s (StdSimplex.single 0)).property
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, chainIncl, concreteMapChain_single,
    LinearMap.id_apply]
  rw [chainProj_single_of_mem _ hs r]
  congr 1

/-- `chainProj` commutes with `concreteBoundary`. -/
private theorem concreteBoundary_comp_chainProj (x : X) (n : ℕ) :
    (concreteBoundary ℤ (pathComponent x) n).comp (chainProj x (n + 1)) =
      (chainProj x n).comp (concreteBoundary ℤ X n) := by
  classical
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, concreteBoundary_single, map_sum,
    map_smul]
  by_cases hs : s (StdSimplex.single 0) ∈ pathComponent x
  · rw [chainProj_single_of_mem s hs r, concreteBoundary_single]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    have hfi : (s.comp (stdFaceMap i)) (StdSimplex.single 0) ∈ pathComponent x :=
      simplex_range_subset_pathComponent s hs (stdFaceMap i (StdSimplex.single 0))
    rw [chainProj_single_of_mem _ hfi r]
    congr 2
  · rw [chainProj_single_of_not_mem s hs r, map_zero]
    symm
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    have hfi : (s.comp (stdFaceMap i)) (StdSimplex.single 0) ∉ pathComponent x := by
      intro hmem
      have hjoined : Joined (s (StdSimplex.single 0))
          ((s.comp (stdFaceMap i)) (StdSimplex.single 0)) :=
        simplex_mem_pathComponent s (stdFaceMap i (StdSimplex.single 0))
      exact hs (hmem.trans hjoined.symm)
    rw [chainProj_single_of_not_mem _ hfi r, smul_zero]

/-- Induced map on `ConcreteH1`: inclusion `H₁(pathComponent x; ℤ) →ₗ[ℤ] H₁(X; ℤ)`. -/
private noncomputable def concreteH1Incl (x : X) :
    ConcreteH1 (pathComponent x) →ₗ[ℤ] ConcreteH1 X := by
  refine Submodule.mapQ (concreteB1 (pathComponent x)) (concreteB1 X) ?_ ?_
  · refine ((chainIncl x 1).comp (concreteZ1 (pathComponent x)).subtype).codRestrict
      (concreteZ1 X) fun z ↦ ?_
    rw [LinearMap.mem_ker]
    have hcomm := LinearMap.congr_fun
      (concreteBoundary_comp_mapChain ℤ (pathComponentIncl x) 0) z.val
    change (concreteBoundary ℤ X 0) (chainIncl x 1 z.val) = 0
    rw [chainIncl, show concreteBoundary ℤ X 0 (concreteMapChain ℤ (pathComponentIncl x) 1 z.val) =
        concreteMapChain ℤ (pathComponentIncl x) 0 (concreteBoundary ℤ (pathComponent x) 0 z.val)
      from hcomm]
    rw [LinearMap.mem_ker.mp z.property, map_zero]
  · rintro z ⟨c, rfl⟩
    refine ⟨chainIncl x 2 c, ?_⟩
    apply Subtype.ext
    exact LinearMap.congr_fun
      (concreteBoundary_comp_mapChain ℤ (pathComponentIncl x) 1) c

/-- Induced map on `ConcreteH1`: projection `H₁(X; ℤ) →ₗ[ℤ] H₁(pathComponent x; ℤ)`. -/
private noncomputable def concreteH1Proj (x : X) :
    ConcreteH1 X →ₗ[ℤ] ConcreteH1 (pathComponent x) := by
  refine Submodule.mapQ (concreteB1 X) (concreteB1 (pathComponent x)) ?_ ?_
  · refine ((chainProj x 1).comp (concreteZ1 X).subtype).codRestrict
      (concreteZ1 (pathComponent x)) fun z ↦ ?_
    rw [LinearMap.mem_ker]
    have hcomm := LinearMap.congr_fun (concreteBoundary_comp_chainProj x 0) z.val
    change concreteBoundary ℤ (pathComponent x) 0 (chainProj x 1 z.val) = 0
    rw [show concreteBoundary ℤ (pathComponent x) 0 (chainProj x 1 z.val) =
        chainProj x 0 (concreteBoundary ℤ X 0 z.val) from hcomm]
    rw [LinearMap.mem_ker.mp z.property, map_zero]
  · rintro z ⟨c, rfl⟩
    refine ⟨chainProj x 2 c, ?_⟩
    apply Subtype.ext
    exact LinearMap.congr_fun (concreteBoundary_comp_chainProj x 1) c

/-- `concreteH1Proj x` is a left inverse to `concreteH1Incl x`. -/
private theorem concreteH1Proj_comp_incl (x : X) :
    (concreteH1Proj x).comp (concreteH1Incl x) = LinearMap.id := by
  refine Submodule.linearMap_qext _ (LinearMap.ext fun z ↦ ?_)
  change Submodule.Quotient.mk _ = Submodule.Quotient.mk z
  congr 1
  apply Subtype.ext
  exact LinearMap.congr_fun (chainProj_comp_chainIncl x 1) z.val

/-- `concreteH1Incl x` is injective. -/
private theorem concreteH1Incl_injective (x : X) :
    Function.Injective (concreteH1Incl x) :=
  Function.HasLeftInverse.injective ⟨concreteH1Proj x,
    LinearMap.congr_fun (concreteH1Proj_comp_incl x)⟩

/-- `concreteH1Proj x` is surjective. -/
private theorem concreteH1Proj_surjective (x : X) :
    Function.Surjective (concreteH1Proj x) :=
  Function.HasRightInverse.surjective ⟨concreteH1Incl x,
    LinearMap.congr_fun (concreteH1Proj_comp_incl x)⟩

/-- Induced map `H₁(pathComponent x; ℤ) →ₗ[ℤ] H₁(X; ℤ)` on `SingularHomology`. -/
private noncomputable def singularH1Incl (x : X) :
    SingularHomology ℤ (pathComponent x) 1 →ₗ[ℤ] SingularHomology ℤ X 1 :=
  (singularHomologyOneEquivConcreteH1 X).symm.toLinearMap.comp
    ((concreteH1Incl x).comp (singularHomologyOneEquivConcreteH1 (pathComponent x)).toLinearMap)

/-- Induced projection `H₁(X; ℤ) →ₗ[ℤ] H₁(pathComponent x; ℤ)` on `SingularHomology`. -/
private noncomputable def singularH1Proj (x : X) :
    SingularHomology ℤ X 1 →ₗ[ℤ] SingularHomology ℤ (pathComponent x) 1 :=
  (singularHomologyOneEquivConcreteH1 (pathComponent x)).symm.toLinearMap.comp
    ((concreteH1Proj x).comp (singularHomologyOneEquivConcreteH1 X).toLinearMap)

private theorem singularH1Incl_injective (x : X) :
    Function.Injective (singularH1Incl x) :=
  (singularHomologyOneEquivConcreteH1 X).symm.injective.comp
    ((concreteH1Incl_injective x).comp
      (singularHomologyOneEquivConcreteH1 (pathComponent x)).injective)

private theorem singularH1Proj_surjective (x : X) :
    Function.Surjective (singularH1Proj x) :=
  (singularHomologyOneEquivConcreteH1 (pathComponent x)).symm.surjective.comp
    ((concreteH1Proj_surjective x).comp
      (singularHomologyOneEquivConcreteH1 X).surjective)

/-- A `1`-cycle in `X` decomposes as a finite sum of `1`-cycles supported in distinct path
components. -/
private theorem concreteH1_eq_finset_sum (y : ConcreteH1 X) :
    ∃ (S : Finset X), y = ∑ x ∈ S, concreteH1Incl x (concreteH1Proj x y) := by
  classical
  refine Submodule.Quotient.induction_on _ y fun ⟨z, hz⟩ ↦ ?_
  let rep : ZerothHomotopy X → X := surjInv ZerothHomotopy.mk_surjective
  have hrep : ∀ c : ZerothHomotopy X, ZerothHomotopy.mk (rep c) = c :=
    fun c ↦ surjInv_eq ZerothHomotopy.mk_surjective c
  let C : Finset (ZerothHomotopy X) :=
    z.support.image fun s ↦ ZerothHomotopy.mk (s (StdSimplex.single 0))
  refine ⟨C.image rep, ?_⟩
  have hchain : z = ∑ x ∈ C.image rep, chainIncl x 1 (chainProj x 1 z) := by
    have hmem_rep : ∀ s ∈ z.support, ∃ x ∈ C.image rep,
        s (StdSimplex.single 0) ∈ pathComponent x := by
      intro s hs
      refine ⟨rep (ZerothHomotopy.mk (s (StdSimplex.single 0))),
        Finset.mem_image_of_mem rep (Finset.mem_image_of_mem _ hs), ?_⟩
      rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent]
      change ZerothHomotopy.mk (s (StdSimplex.single 0)) =
        ZerothHomotopy.mk (rep (ZerothHomotopy.mk (s (StdSimplex.single 0))))
      rw [hrep]
    have hdisj : ∀ x₁ ∈ C.image rep, ∀ x₂ ∈ C.image rep, x₁ ≠ x₂ →
        Disjoint (pathComponent x₁) (pathComponent x₂) := by
      intro x₁ hx₁ x₂ hx₂ hne
      rcases Finset.mem_image.mp hx₁ with ⟨c₁, _, rfl⟩
      rcases Finset.mem_image.mp hx₂ with ⟨c₂, _, rfl⟩
      rw [Set.disjoint_left]
      intro w hw₁ hw₂
      have hc : c₁ = c₂ := by
        have h1 : ZerothHomotopy.mk w = c₁ := by
          rw [← hrep c₁]
          exact ZerothHomotopy.sound hw₁.symm.somePath
        have h2 : ZerothHomotopy.mk w = c₂ := by
          rw [← hrep c₂]
          exact ZerothHomotopy.sound hw₂.symm.somePath
        exact h1.symm.trans h2
      exact hne (congrArg rep hc)
    have hdecomp : ∑ x ∈ C.image rep, chainIncl x 1 (chainProj x 1 z) =
        ∑ s ∈ z.support, ∑ x ∈ C.image rep,
          chainIncl x 1 (chainProj x 1 (Finsupp.single s (z s))) := by
      conv_lhs =>
        arg 2; ext x
        rw [← Finsupp.sum_single z, Finsupp.sum, map_sum, map_sum]
      exact Finset.sum_comm
    rw [hdecomp]
    conv_lhs => rw [← Finsupp.sum_single z, Finsupp.sum]
    refine Finset.sum_congr rfl fun s hs ↦ ?_
    obtain ⟨x₀, hx₀, hmem₀⟩ := hmem_rep s hs
    symm
    rw [Finset.sum_eq_single x₀]
    · rw [chainProj_single_of_mem s hmem₀ (z s), chainIncl, concreteMapChain_single]
      congr 1
    · intro x hx hne
      have hnot : s (StdSimplex.single 0) ∉ pathComponent x := fun hmem ↦
        Set.disjoint_left.mp (hdisj x₀ hx₀ x hx hne.symm) hmem₀ hmem
      rw [chainProj_single_of_not_mem s hnot (z s), map_zero]
    · intro hnot
      exact False.elim (hnot hx₀)
  have hmk_sum : ∀ (T : Finset X),
      (∑ x ∈ T, concreteH1Incl x (concreteH1Proj x (Submodule.Quotient.mk ⟨z, hz⟩))) =
        Submodule.Quotient.mk ⟨∑ x ∈ T, chainIncl x 1 (chainProj x 1 z), by
          rw [LinearMap.mem_ker, map_sum]
          refine Finset.sum_eq_zero fun x _ ↦ ?_
          have h1 := LinearMap.congr_fun
            (concreteBoundary_comp_mapChain ℤ (pathComponentIncl x) 0) (chainProj x 1 z)
          have h2 := LinearMap.congr_fun (concreteBoundary_comp_chainProj x 0) z
          change concreteBoundary ℤ X 0 (chainIncl x 1 (chainProj x 1 z)) = 0
          rw [chainIncl, show concreteBoundary ℤ X 0
              (concreteMapChain ℤ (pathComponentIncl x) 1 (chainProj x 1 z)) =
              concreteMapChain ℤ (pathComponentIncl x) 0
                (concreteBoundary ℤ (pathComponent x) 0 (chainProj x 1 z)) from h1,
            show concreteBoundary ℤ (pathComponent x) 0 (chainProj x 1 z) =
              chainProj x 0 (concreteBoundary ℤ X 0 z) from h2,
            LinearMap.mem_ker.mp hz, map_zero, map_zero]⟩ := by
    intro T
    induction T using Finset.induction_on with
    | empty =>
      simp only [Finset.sum_empty]
      rfl
    | @insert a T ha ih =>
      rw [Finset.sum_insert ha, ih]
      refine (Submodule.Quotient.mk_add _).symm.trans ?_
      congr 1
      apply Subtype.ext
      exact (Finset.sum_insert ha).symm
  rw [hmk_sum]
  congr 1
  exact Subtype.ext hchain

/-- The fundamental group of `pathComponent x` at `⟨x, _⟩` is isomorphic to
`FundamentalGroup X x`. -/
private noncomputable def fundamentalGroupPathComponentEquiv (x : X) :
    FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩ ≃* FundamentalGroup X x := by
  let x' : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  let toFun : FundamentalGroup (pathComponent x) x' →* FundamentalGroup X x :=
    FundamentalGroup.map (pathComponentIncl x) x'
  let liftLoop : Path x x → Path x' x' := fun γ ↦
    { toFun := fun t ↦ ⟨γ t, ⟨(γ.subpath 0 t).cast γ.source.symm rfl⟩⟩
      continuous_toFun := γ.continuous.subtype_mk _
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  have hlift_homotopy : ∀ {γ₁ γ₂ : Path x x}, Path.Homotopic γ₁ γ₂ →
      Path.Homotopic (liftLoop γ₁) (liftLoop γ₂) := by
    rintro γ₁ γ₂ ⟨H⟩
    have hmem : ∀ u : I × I, H u ∈ pathComponent x := fun u ↦ by
      let α := H.evalAt u.snd
      have h1 : Joined x (α 0) := by
        rw [show α 0 = γ₁ u.snd from H.apply_zero u.snd]
        exact ⟨(γ₁.subpath 0 u.snd).cast γ₁.source.symm rfl⟩
      have h2 : Joined (α 0) (α u.fst) := ⟨α.subpath 0 u.fst⟩
      exact h1.trans h2
    exact ⟨{
      toFun := fun u ↦ ⟨H u, hmem u⟩
      continuous_toFun := H.continuous.subtype_mk _
      map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
      map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
      prop' := fun s t ht ↦ by
        rcases ht with rfl | rfl
        · exact Subtype.ext (by simp [liftLoop])
        · exact Subtype.ext (by simp [liftLoop]) }⟩
  let invFun : FundamentalGroup X x → FundamentalGroup (pathComponent x) x' := fun g ↦
    FundamentalGroup.fromPath <|
      Quotient.liftOn (FundamentalGroup.toPath g) (fun γ ↦ ⟦liftLoop γ⟧)
        (fun _ _ h ↦ Quotient.sound (hlift_homotopy h))
  refine MulEquiv.ofBijective toFun ⟨?_, ?_⟩
  · intro a b hab
    have hli : ∀ g : FundamentalGroup (pathComponent x) x', invFun (toFun g) = g := by
      intro g
      have hg : FundamentalGroup.fromPath (FundamentalGroup.toPath g) = g := rfl
      rw [← hg]
      refine Quotient.inductionOn (FundamentalGroup.toPath g) fun γ ↦ ?_
      change FundamentalGroup.fromPath ⟦liftLoop (γ.map continuous_subtypeVal)⟧ =
        FundamentalGroup.fromPath ⟦γ⟧
      rfl
    rw [← hli a, ← hli b, hab]
  · intro g
    refine ⟨invFun g, ?_⟩
    have hg : FundamentalGroup.fromPath (FundamentalGroup.toPath g) = g := rfl
    rw [← hg]
    refine Quotient.inductionOn (FundamentalGroup.toPath g) fun γ ↦ ?_
    change FundamentalGroup.fromPath ⟦(liftLoop γ).map continuous_subtypeVal⟧ =
      FundamentalGroup.fromPath ⟦γ⟧
    rfl

/-- Functoriality of `Group.Abelianization` on group isomorphisms. -/
private noncomputable def abelianizationCongr {G H : Type*} [Group G] [Group H] (e : G ≃* H) :
    Group.Abelianization G ≃* Group.Abelianization H where
  toFun := Group.Abelianization.map e.toMonoidHom
  invFun := Group.Abelianization.map e.symm.toMonoidHom
  left_inv z := by
    obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of G z
    simp [Group.Abelianization.map_of]
  right_inv z := by
    obtain ⟨h, rfl⟩ := Group.Abelianization.surjective_of H z
    simp [Group.Abelianization.map_of]
  map_mul' := map_mul (Group.Abelianization.map e.toMonoidHom)

/-- Componentwise degree-1 Hurewicz isomorphism: for every `x : X`,
`Abelianization (FundamentalGroup X x) ≃* Multiplicative (H₁(pathComponent x; ℤ))`. -/
private noncomputable def hurewiczH1At (x : X) :
    Group.Abelianization (FundamentalGroup X x) ≃*
      Multiplicative (SingularHomology ℤ (pathComponent x) 1) := by
  haveI : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  exact (abelianizationCongr (fundamentalGroupPathComponentEquiv x).symm).trans
    (hurewiczH1 (X := pathComponent x) ⟨x, mem_pathComponent_self x⟩)

/-- For an abelian fundamental group at `x`, `FundamentalGroup X x` is isomorphic to
`Multiplicative (SingularHomology ℤ (pathComponent x) 1)`. -/
private noncomputable def abelianPi1EquivComponentH1 [hAb : AbelianFundamentalGroupSpace X]
    (x : X) :
    FundamentalGroup X x ≃* Multiplicative (SingularHomology ℤ (pathComponent x) 1) := by
  letI : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let eAb : FundamentalGroup X x ≃* Group.Abelianization (FundamentalGroup X x) :=
    { toFun := Group.Abelianization.of
      invFun := Group.Abelianization.lift (MonoidHom.id _)
      left_inv := fun g ↦ Group.Abelianization.lift_apply_of (MonoidHom.id _) g
      right_inv := fun z ↦ by
        obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of (FundamentalGroup X x) z
        exact congrArg Group.Abelianization.of
          (Group.Abelianization.lift_apply_of (MonoidHom.id _) g)
      map_mul' := map_mul Group.Abelianization.of }
  exact eAb.trans (hurewiczH1At x)

/-- Every space with abelian fundamental groups and torsion-free integral homology has
torsion-free fundamental groups. -/
theorem abelianFundamentalGroup_torsionFreeHomology_implies_torsionFreeFundamentalGroup
    [AbelianFundamentalGroupSpace X] [hTF : TorsionFreeHomologySpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  let e := abelianPi1EquivComponentH1 x
  let y : SingularHomology ℤ (pathComponent x) 1 := Multiplicative.toAdd (e g)
  have hny : n • y = 0 := by
    have hpow : e (g ^ n) = 1 := by rw [hgn, map_one]
    rw [map_pow] at hpow
    exact hpow
  have hnix : n • singularH1Incl x y = 0 := by rw [← map_nsmul, hny, map_zero]
  have hix0 : singularH1Incl x y = 0 := hTF.out 1 (singularH1Incl x y) n hn hnix
  have hy0 : y = 0 := singularH1Incl_injective x (hix0.trans (map_zero _).symm)
  apply e.injective
  rw [map_one]
  exact hy0

/-- Every space with abelian fundamental groups and finitely generated total homology has
finitely generated fundamental groups. -/
theorem abelianFundamentalGroup_finitelyGeneratedHomology_implies_finitelyGeneratedFundamentalGroup
    [AbelianFundamentalGroupSpace X] [hFG : FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedFundamentalGroupSpace X := by
  classical
  refine ⟨fun x ↦ ?_⟩
  have : Module.Finite ℤ (SingularHomology ℤ X 1) := hFG.fg 1
  have : Module.Finite ℤ (ConcreteH1 X) :=
    Module.Finite.equiv (singularHomologyOneEquivConcreteH1 X)
  have hfinC : Module.Finite ℤ (ConcreteH1 (pathComponent x)) :=
    Module.Finite.of_surjective (concreteH1Proj x) (concreteH1Proj_surjective x)
  obtain ⟨s, hs⟩ := hfinC.fg_top
  let e1 : ConcreteH1 (pathComponent x) ≃ₗ[ℤ] SingularHomology ℤ (pathComponent x) 1 :=
    (singularHomologyOneEquivConcreteH1 (pathComponent x)).symm
  let e : Multiplicative (ConcreteH1 (pathComponent x)) ≃* FundamentalGroup X x :=
    e1.toAddEquiv.toMultiplicative.trans (abelianPi1EquivComponentH1 x).symm
  let S : Set (FundamentalGroup X x) :=
    (s.image (fun a ↦ e (Multiplicative.ofAdd a)) : Set (FundamentalGroup X x))
  rw [Group.fg_iff]
  refine ⟨S, eq_top_iff.mpr fun g _ ↦ ?_, Finset.finite_toSet _⟩
  let y : ConcreteH1 (pathComponent x) := Multiplicative.toAdd (e.symm g)
  have hy : y ∈ Submodule.span ℤ (s : Set (ConcreteH1 (pathComponent x))) := by
    rw [hs]; trivial
  have hclosure : ∀ m ∈ Submodule.span ℤ (s : Set (ConcreteH1 (pathComponent x))),
      e (Multiplicative.ofAdd m) ∈ Subgroup.closure S := by
    intro m hm
    induction hm using Submodule.span_induction with
    | mem a ha =>
      exact Subgroup.subset_closure (Finset.mem_coe.mpr (Finset.mem_image_of_mem _ ha))
    | zero =>
      change e 1 ∈ Subgroup.closure S
      rw [map_one]
      exact Subgroup.one_mem _
    | add a b _ _ ha hb =>
      change e (Multiplicative.ofAdd a * Multiplicative.ofAdd b) ∈ Subgroup.closure S
      rw [map_mul]
      exact Subgroup.mul_mem _ ha hb
    | smul r a _ ha =>
      rw [ofAdd_zsmul, map_zpow]
      exact Subgroup.zpow_mem _ ha r
  have hg : e (Multiplicative.ofAdd y) = g := e.apply_symm_apply g
  rw [← hg]
  exact hclosure y hy

/-- Every space with abelian fundamental groups and trivial first integral homology has
trivial (hence finite) fundamental groups at every basepoint. -/
private theorem subsingleton_pi1_of_abelian_trivialH1
    [AbelianFundamentalGroupSpace X] [hH1 : TrivialFirstHomologySpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have : Subsingleton (SingularHomology ℤ X 1) := hH1.out
  have : Subsingleton (SingularHomology ℤ (pathComponent x) 1) :=
    (singularH1Incl_injective x).subsingleton
  have : Subsingleton (Multiplicative (SingularHomology ℤ (pathComponent x) 1)) :=
    Equiv.subsingleton Multiplicative.toAdd
  exact (abelianPi1EquivComponentH1 x).injective.subsingleton

/-- Every space with abelian fundamental groups and trivial first integral homology has
finite fundamental groups. -/
theorem abelianFundamentalGroup_trivialFirstHomology_implies_finiteFundamentalGroup
    [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by
    have := subsingleton_pi1_of_abelian_trivialH1 x
    infer_instance⟩

/-- Every space with abelian fundamental groups and trivial first integral homology has
torsion-free fundamental groups. -/
theorem abelianFundamentalGroup_trivialFirstHomology_implies_torsionFreeFundamentalGroup
    [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x g _ _ _ ↦ (subsingleton_pi1_of_abelian_trivialH1 x).elim g 1⟩

/-- Every space with abelian fundamental groups and trivial first integral homology has
finitely generated fundamental groups. -/
theorem abelianFundamentalGroup_trivialFirstHomology_implies_finitelyGeneratedFundamentalGroup
    [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    FinitelyGeneratedFundamentalGroupSpace X :=
  ⟨fun x ↦ Group.fg_iff.mpr ⟨∅, eq_top_iff.mpr fun g _ ↦ by
    rw [(subsingleton_pi1_of_abelian_trivialH1 x).elim g 1]
    exact Subgroup.one_mem (Subgroup.closure (∅ : Set (FundamentalGroup X x))), finite_empty⟩⟩

/-- Every space with finite fundamental groups and torsion-free integral homology has
trivial first integral homology. -/
theorem finiteFundamentalGroup_torsionFreeHomology_implies_trivialFirstHomology
    [hFin : FiniteFundamentalGroupSpace X] [hTF : TorsionFreeHomologySpace X] :
    TrivialFirstHomologySpace X := by
  refine ⟨⟨fun a b ↦ ?_⟩⟩
  suffices hzero : ∀ y : ConcreteH1 X, y = 0 by
    apply (singularHomologyOneEquivConcreteH1 X).injective
    rw [hzero (singularHomologyOneEquivConcreteH1 X a),
      hzero (singularHomologyOneEquivConcreteH1 X b)]
  intro y
  obtain ⟨S, hy⟩ := concreteH1_eq_finset_sum y
  rw [hy]
  refine Finset.sum_eq_zero fun x _ ↦ ?_
  have : Finite (FundamentalGroup X x) := hFin.out x
  have : Finite (Group.Abelianization (FundamentalGroup X x)) :=
    Finite.of_surjective _ (Group.Abelianization.surjective_of (FundamentalGroup X x))
  have : Finite (Multiplicative (SingularHomology ℤ (pathComponent x) 1)) :=
    Finite.of_equiv _ (hurewiczH1At x).toEquiv
  have : Finite (SingularHomology ℤ (pathComponent x) 1) :=
    Finite.of_equiv _ Multiplicative.toAdd
  have : Finite (ConcreteH1 (pathComponent x)) :=
    Finite.of_equiv _ (singularHomologyOneEquivConcreteH1 (pathComponent x)).toEquiv
  let z : ConcreteH1 (pathComponent x) := concreteH1Proj x y
  have hz_fin : IsOfFinAddOrder z := isOfFinAddOrder_of_finite z
  obtain ⟨k, hkpos, hkz⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp hz_fin
  let e := singularHomologyOneEquivConcreteH1 X
  let w : SingularHomology ℤ X 1 := e.symm (concreteH1Incl x z)
  have hkw : k • w = 0 := by
    apply e.injective
    rw [map_nsmul, map_zero]
    change k • e (e.symm (concreteH1Incl x z)) = 0
    rw [e.apply_symm_apply, ← map_nsmul, hkz, map_zero]
  have hw0 : w = 0 := hTF.out 1 w k hkpos.ne' hkw
  have hEq : concreteH1Incl x z = e w := (e.apply_symm_apply (concreteH1Incl x z)).symm
  rw [hEq, hw0, map_zero]

/-- Every space with finite torsion-free fundamental groups has trivial first integral homology. -/
theorem finiteFundamentalGroup_torsionFreeFundamentalGroup_implies_trivialFirstHomology
    [hFin : FiniteFundamentalGroupSpace X] [hTF : TorsionFreeFundamentalGroupSpace X] :
    TrivialFirstHomologySpace X := by
  refine ⟨⟨fun a b ↦ ?_⟩⟩
  suffices hzero : ∀ y : ConcreteH1 X, y = 0 by
    apply (singularHomologyOneEquivConcreteH1 X).injective
    rw [hzero (singularHomologyOneEquivConcreteH1 X a),
      hzero (singularHomologyOneEquivConcreteH1 X b)]
  intro y
  obtain ⟨S, hy⟩ := concreteH1_eq_finset_sum y
  rw [hy]
  refine Finset.sum_eq_zero fun x _ ↦ ?_
  have : Finite (FundamentalGroup X x) := hFin.out x
  have : Subsingleton (FundamentalGroup X x) := by
    have h1 (g : FundamentalGroup X x) : g = 1 :=
      hTF.out x g _ (orderOf_pos g).ne' (pow_orderOf_eq_one g)
    exact ⟨fun p q ↦ (h1 p).trans (h1 q).symm⟩
  have : Subsingleton (Group.Abelianization (FundamentalGroup X x)) :=
    (Group.Abelianization.surjective_of (FundamentalGroup X x)).subsingleton
  have : Subsingleton (Multiplicative (SingularHomology ℤ (pathComponent x) 1)) :=
    (hurewiczH1At x).symm.injective.subsingleton
  have : Subsingleton (SingularHomology ℤ (pathComponent x) 1) :=
    Equiv.subsingleton Multiplicative.ofAdd
  have : Subsingleton (ConcreteH1 (pathComponent x)) :=
    (singularHomologyOneEquivConcreteH1 (pathComponent x)).symm.injective.subsingleton
  rw [Subsingleton.elim (concreteH1Proj x y) 0, map_zero]

end PathComponentHurewicz

/-! ### 3. Covering implications from countable spread and countable extent -/

section SpreadExtentCovering

variable {X : Type*} [TopologicalSpace X]

/-- Maximal discrete selector inside `S` for an open cover `V`: a subset `C ⊆ S` meeting each
member of `V` in at most one point, such that `S` is covered by the star of `C` in `V`. -/
private theorem exists_maximal_selector {V : Set (Set X)} (hVo : ∀ v ∈ V, IsOpen v)
    (hVcov : ⋃₀ V = Set.univ) (S : Set X) :
    ∃ C ⊆ S,
      IsDiscrete C ∧
      (T1Space X → IsClosed C) ∧
      S ⊆ ⋃ c ∈ C, ⋃₀ {v ∈ V | c ∈ v} := by
  let P : Set (Set X) := {A | A ⊆ S ∧ ∀ v ∈ V, (v ∩ A).Subsingleton}
  have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ a ∈ c, a ⊆ ub := by
    intro c hc hch
    refine ⟨⋃₀ c, ⟨sUnion_subset fun a ha ↦ (hc ha).1, fun v hv x hx y hy ↦ ?_⟩,
      fun a ha ↦ subset_sUnion_of_mem ha⟩
    rcases hx with ⟨hxv, a, ha, hxa⟩
    rcases hy with ⟨hyv, b, hb, hyb⟩
    rcases hch.total ha hb with hab | hba
    · exact (hc hb).2 v hv ⟨hxv, hab hxa⟩ ⟨hyv, hyb⟩
    · exact (hc ha).2 v hv ⟨hxv, hxa⟩ ⟨hyv, hba hyb⟩
  obtain ⟨C, hCP, hCmax⟩ := zorn_subset P hchain
  refine ⟨C, hCP.1, ?_, ?_, ?_⟩
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    obtain ⟨v, hv, hxv⟩ := Refinements.member hVcov x
    refine ⟨v, hVo v hv, Subset.antisymm (fun y hy ↦ hCP.2 v hv hy ⟨hxv, hx⟩)
      (singleton_subset_iff.mpr ⟨hxv, hx⟩)⟩
  · intro hT1
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨v, hv, hzv⟩ := Refinements.member hVcov z
    by_cases hne : (v ∩ C).Nonempty
    · obtain ⟨c, hcv, hcC⟩ := hne
      have hcz : c ≠ z := fun h ↦ hz (h ▸ hcC)
      refine ⟨v \ {c}, fun y ⟨hyv, hyc⟩ hyC ↦ hyc (hCP.2 v hv ⟨hyv, hyC⟩ ⟨hcv, hcC⟩),
        (hVo v hv).sdiff isClosed_singleton, hzv, hcz.symm⟩
    · rw [not_nonempty_iff_eq_empty] at hne
      exact ⟨v, fun y hyv hyC ↦ (Set.eq_empty_iff_forall_notMem.mp hne y ⟨hyv, hyC⟩),
        hVo v hv, hzv⟩
  · intro x hxS
    by_cases hxC : x ∈ C
    · obtain ⟨v, hv, hxv⟩ := Refinements.member hVcov x
      exact mem_iUnion₂.mpr ⟨x, hxC, mem_sUnion.mpr ⟨v, ⟨hv, hxv⟩, hxv⟩⟩
    · have hnot : insert x C ∉ P := fun hmem ↦
        hxC (hCmax hmem (subset_insert x C) (mem_insert x C))
      have hsub : insert x C ⊆ S := insert_subset hxS hCP.1
      have hfail : ¬ ∀ v ∈ V, (v ∩ insert x C).Subsingleton := fun h ↦ hnot ⟨hsub, h⟩
      push Not at hfail
      obtain ⟨v, hv, a, ⟨hav, ha⟩, b, ⟨hbv, hb⟩, hab⟩ := hfail
      rcases ha with rfl | haC
      · rcases hb with rfl | hbC
        · exact False.elim (hab rfl)
        · exact mem_iUnion₂.mpr ⟨b, hbC, mem_sUnion.mpr ⟨v, ⟨hv, hbv⟩, hav⟩⟩
      · rcases hb with rfl | hbC
        · exact mem_iUnion₂.mpr ⟨a, haC, mem_sUnion.mpr ⟨v, ⟨hv, hav⟩, hbv⟩⟩
        · exact False.elim (hab (hCP.2 v hv ⟨hav, haC⟩ ⟨hbv, hbC⟩))

/-- Helper to deduce `LindelofSpace X` from a countable open refinement of every open cover. -/
private theorem lindelofSpace_of_countable_open_refinement
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = Set.univ →
      ∃ W : Set (Set X), W.Countable ∧ (∀ w ∈ W, ∃ u ∈ U, w ⊆ u) ∧ ⋃₀ W = Set.univ) :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨W, hWc, hWref, hWcov⟩ := h (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  have : Countable W := hWc.to_subtype
  have hpick : ∀ w : W, ∃ i, w.val ⊆ U i := fun w ↦ by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hWref w.val w.property
    exact ⟨i, hi⟩
  choose f hf using hpick
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨w, hw, hxw⟩ := Refinements.member hWcov x
  exact mem_iUnion₂.mpr ⟨f ⟨w, hw⟩, mem_range_self _, hf ⟨w, hw⟩ hxw⟩

/-- Every submetacompact space with countable spread is Lindelöf. -/
theorem countableSpread_submetacompact_implies_lindelof
    [hCS : CountableSpread X] [hSM : SubmetacompactSpace X] : LindelofSpace X := by
  refine lindelofSpace_of_countable_open_refinement fun U ho hc ↦ ?_
  obtain ⟨V, hVref, hVfin⟩ := hSM.refineCover U ho hc
  let S (n : ℕ) : Set X := {x | {v ∈ V n | x ∈ v}.Finite}
  have hsel : ∀ n, ∃ C ⊆ S n, IsDiscrete C ∧ S n ⊆ ⋃ c ∈ C, ⋃₀ {v ∈ V n | c ∈ v} := fun n ↦ by
    obtain ⟨C, hCSn, hCdisc, _, hCcov⟩ :=
      exists_maximal_selector (hVref n).isOpen (hVref n).cover (S n)
    exact ⟨C, hCSn, hCdisc, hCcov⟩
  choose C hCSn hCdisc hCcov using hsel
  let W : Set (Set X) := ⋃ n : ℕ, ⋃ c ∈ C n, {v ∈ V n | c ∈ v}
  refine ⟨W, countable_iUnion fun n ↦ (hCS.out (C n) (hCdisc n)).biUnion fun c hc ↦
      (hCSn n hc).countable, ?_, ?_⟩
  · intro w hw
    rcases mem_iUnion.mp hw with ⟨n, hn⟩
    rcases mem_iUnion₂.mp hn with ⟨_, _, hv, _⟩
    exact (hVref n).refines w hv
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hVfin x
    obtain ⟨c, hcC, hxc⟩ := mem_iUnion₂.mp (hCcov n hn)
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hxc
    exact mem_sUnion.mpr ⟨v, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨c, hcC, hv⟩⟩, hxv⟩

/-- Every meta-Lindelöf space with countable spread is Lindelöf. -/
theorem countableSpread_metaLindelof_implies_lindelof
    [hCS : CountableSpread X] [hML : MetaLindelofSpace X] : LindelofSpace X := by
  refine lindelofSpace_of_countable_open_refinement fun U ho hc ↦ ?_
  obtain ⟨V, hVref, hVcnt⟩ := hML.refineCover U ho hc
  obtain ⟨C, _, hCdisc, _, hCcov⟩ :=
    exists_maximal_selector (hVref 0).isOpen (hVref 0).cover Set.univ
  let W : Set (Set X) := ⋃ c ∈ C, {v ∈ V 0 | c ∈ v}
  refine ⟨W, (hCS.out C hCdisc).biUnion fun c _ ↦ hVcnt c, ?_, ?_⟩
  · intro w hw
    rcases mem_iUnion₂.mp hw with ⟨_, _, hv, _⟩
    exact (hVref 0).refines w hv
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨c, hcC, hxc⟩ := mem_iUnion₂.mp (hCcov (mem_univ x))
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hxc
    exact mem_sUnion.mpr ⟨v, mem_iUnion₂.mpr ⟨c, hcC, hv⟩, hxv⟩

/-- Every `T₁` submetacompact space with countable extent is Lindelöf. -/
theorem countableExtent_t1_submetacompact_implies_lindelof
    [T1Space X] [hSM : SubmetacompactSpace X]
    (hCE : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  have hclosed_disc : ∀ s : Set X, IsClosed s → IsDiscrete s → s.Countable :=
    countableExtent_iff.mp hCE
  refine lindelofSpace_of_countable_open_refinement fun U ho hc ↦ ?_
  obtain ⟨V, hVref, hVfin⟩ := hSM.refineCover U ho hc
  let S (n : ℕ) : Set X := {x | {v ∈ V n | x ∈ v}.Finite}
  have hsel : ∀ n, ∃ C ⊆ S n, IsDiscrete C ∧ IsClosed C ∧
      S n ⊆ ⋃ c ∈ C, ⋃₀ {v ∈ V n | c ∈ v} := fun n ↦ by
    obtain ⟨C, hCSn, hCdisc, hCcl, hCcov⟩ :=
      exists_maximal_selector (hVref n).isOpen (hVref n).cover (S n)
    exact ⟨C, hCSn, hCdisc, hCcl inferInstance, hCcov⟩
  choose C hCSn hCdisc hCcl hCcov using hsel
  let W : Set (Set X) := ⋃ n : ℕ, ⋃ c ∈ C n, {v ∈ V n | c ∈ v}
  refine ⟨W, countable_iUnion fun n ↦ (hclosed_disc (C n) (hCcl n) (hCdisc n)).biUnion fun c hc ↦
      (hCSn n hc).countable, ?_, ?_⟩
  · intro w hw
    rcases mem_iUnion.mp hw with ⟨n, hn⟩
    rcases mem_iUnion₂.mp hn with ⟨_, _, hv, _⟩
    exact (hVref n).refines w hv
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hVfin x
    obtain ⟨c, hcC, hxc⟩ := mem_iUnion₂.mp (hCcov n hn)
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hxc
    exact mem_sUnion.mpr ⟨v, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨c, hcC, hv⟩⟩, hxv⟩

/-- Every `T₁` meta-Lindelöf space with countable extent is Lindelöf. -/
theorem countableExtent_t1_metaLindelof_implies_lindelof
    [T1Space X] [hML : MetaLindelofSpace X]
    (hCE : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  have hclosed_disc : ∀ s : Set X, IsClosed s → IsDiscrete s → s.Countable :=
    countableExtent_iff.mp hCE
  refine lindelofSpace_of_countable_open_refinement fun U ho hc ↦ ?_
  obtain ⟨V, hVref, hVcnt⟩ := hML.refineCover U ho hc
  obtain ⟨C, _, hCdisc, hCcl, hCcov⟩ :=
    exists_maximal_selector (hVref 0).isOpen (hVref 0).cover Set.univ
  let W : Set (Set X) := ⋃ c ∈ C, {v ∈ V 0 | c ∈ v}
  refine ⟨W, (hclosed_disc C (hCcl inferInstance) hCdisc).biUnion fun c _ ↦ hVcnt c, ?_, ?_⟩
  · intro w hw
    rcases mem_iUnion₂.mp hw with ⟨_, _, hv, _⟩
    exact (hVref 0).refines w hv
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨c, hcC, hxc⟩ := mem_iUnion₂.mp (hCcov (mem_univ x))
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hxc
    exact mem_sUnion.mpr ⟨v, mem_iUnion₂.mpr ⟨c, hcC, hv⟩, hxv⟩

end SpreadExtentCovering

/-! ### 4. Jones's Lemma under `2 ^ ℵ₁ > 𝔠` -/

section JonesLemma

/-- Under `2 ^ ℵ₁ ≠ 𝔠` (equivalently `2 ^ ℵ₁ > 𝔠`), every separable normal space has countable
extent (Jones's lemma). -/
theorem not_two_pow_aleph1_eq_c_separable_normal_implies_countableExtent
    {X : Type u} [TopologicalSpace X] [SeparableSpace X] [NormalSpace X]
    (hax : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum.{0})) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.mpr
  intro s hsCl hsDisc
  by_contra hunc
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  have hsub_closed : ∀ A : Set s, IsClosed ((Subtype.val : s → X) '' A) := by
    intro A
    have hcl_sub : IsClosed A := by
      have : DiscreteTopology s := hsDisc.to_subtype
      exact isClosed_discrete A
    exact (IsClosed.isClosedEmbedding_subtypeVal hsCl).isClosed_iff_image_isClosed.mp hcl_sub
  have hsep : ∀ A : Set s, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧
      (Subtype.val '' A) ⊆ U ∧ (Subtype.val '' Aᶜ) ⊆ V ∧ Disjoint U V := fun A ↦ by
    have hdisj : Disjoint ((Subtype.val : s → X) '' A) ((Subtype.val : s → X) '' Aᶜ) :=
      (Set.disjoint_image_iff Subtype.val_injective).mpr disjoint_compl_right
    exact normal_separation (hsub_closed A) (hsub_closed Aᶜ) hdisj
  choose U V hUo hVo hAU hAV hUV using hsep
  let Φ : Set s → Set D := fun A ↦ {d : D | (d : X) ∈ U A}
  have hΦinj : Function.Injective Φ := by
    intro A B hAB
    ext x
    constructor
    · intro hxA
      by_contra hxB
      have hxU : (x : X) ∈ U A := hAU A (mem_image_of_mem Subtype.val hxA)
      have hxV : (x : X) ∈ V B := hAV B (mem_image_of_mem Subtype.val hxB)
      have hne : (U A ∩ V B).Nonempty := ⟨x, hxU, hxV⟩
      obtain ⟨d, ⟨hdU, hdV⟩, hdD⟩ := hDdense.inter_open_nonempty _ ((hUo A).inter (hVo B)) hne
      have hdUB : d ∈ U B := by
        have hmem : (⟨d, hdD⟩ : D) ∈ Φ A := hdU
        rw [hAB] at hmem
        exact hmem
      exact Set.disjoint_left.mp (hUV B) hdUB hdV
    · intro hxB
      by_contra hxA
      have hxU : (x : X) ∈ U B := hAU B (mem_image_of_mem Subtype.val hxB)
      have hxV : (x : X) ∈ V A := hAV A (mem_image_of_mem Subtype.val hxA)
      have hne : (U B ∩ V A).Nonempty := ⟨x, hxU, hxV⟩
      obtain ⟨d, ⟨hdU, hdV⟩, hdD⟩ := hDdense.inter_open_nonempty _ ((hUo B).inter (hVo A)) hne
      have hdUA : d ∈ U A := by
        have hmem : (⟨d, hdD⟩ : D) ∈ Φ B := hdU
        rw [← hAB] at hmem
        exact hmem
      exact Set.disjoint_left.mp (hUV A) hdUA hdV
  have hcard_le : (2 : Cardinal.{u}) ^ #s ≤ (2 : Cardinal.{u}) ^ #D := by
    simpa only [Cardinal.mk_set] using Cardinal.mk_le_of_injective hΦinj
  have hD_le : (#D : Cardinal.{u}) ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hDcnt
  have h2D_le : (2 : Cardinal.{u}) ^ #D ≤ Cardinal.continuum.{u} := by
    calc (2 : Cardinal.{u}) ^ #D
        ≤ (2 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) :=
          Cardinal.power_le_power_left (by norm_num) hD_le
      _ = Cardinal.continuum.{u} := Cardinal.two_power_aleph0
  have hale1_le : (Cardinal.aleph.{u} 1) ≤ #s := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (lt_of_not_ge fun h ↦
      hunc (Cardinal.le_aleph0_iff_set_countable.mp h))
  have h2a1_le : (2 : Cardinal.{u}) ^ (Cardinal.aleph.{u} 1) ≤ Cardinal.continuum.{u} :=
    (Cardinal.power_le_power_left (by norm_num) hale1_le).trans (hcard_le.trans h2D_le)
  have h2a1_ge : Cardinal.continuum.{u} ≤ (2 : Cardinal.{u}) ^ (Cardinal.aleph.{u} 1) := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num)
      (by rw [← Cardinal.aleph_zero]; exact Cardinal.aleph_le_aleph.mpr zero_le)
  have h2a1_eq_u : (2 : Cardinal.{u}) ^ (Cardinal.aleph.{u} 1) = Cardinal.continuum.{u} :=
    le_antisymm h2a1_le h2a1_ge
  apply hax
  have hlift : Cardinal.lift.{u, 0} ((2 : Cardinal.{0}) ^ Cardinal.aleph.{0} 1) =
      Cardinal.lift.{u, 0} Cardinal.continuum.{0} := by
    rw [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_aleph, Ordinal.lift_one,
      Cardinal.lift_continuum]
    exact h2a1_eq_u
  exact Cardinal.lift_inj.mp hlift

end JonesLemma

end TopologyByExample.HighLeverage
