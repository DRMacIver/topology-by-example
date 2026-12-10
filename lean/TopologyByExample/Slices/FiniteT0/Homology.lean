/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.FiniteT0
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.RingTheory.Noetherian.Basic
public import TopologyByExample.Slices.FiniteT0.DimensionGroup

/-!
# First homology and components of finite spaces

We apply the degree-one Hurewicz theorem on the clopen path components of a
finite space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open CategoryTheory Convexity Set Topology
open scoped unitInterval

namespace TopologyByExample.FiniteT0

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The inclusion of a subset as a continuous map. -/
private def incl (U : Set X) : C(U, X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

/-- A nonempty clopen subset is a retract, by mapping its complement to a point. -/
private noncomputable def clopenRetraction {U : Set X} (hU : IsClopen U) (x : U) :
    C(X, U) := by
  classical
  refine ⟨fun y ↦ if h : y ∈ U then ⟨y, h⟩ else x, ?_⟩
  apply IsInducing.subtypeVal.continuous_iff.mpr
  have hEq : (Subtype.val ∘ fun y ↦ if h : y ∈ U then (⟨y, h⟩ : U) else x) =
      fun y ↦ if y ∈ U then y else x.val := by
    funext y
    by_cases hy : y ∈ U <;> simp [Function.comp_apply, hy]
  rw [hEq]
  apply Continuous.if _ continuous_id continuous_const
  have hf : frontier U = ∅ := hU.frontier_eq
  intro y hy
  change y ∈ frontier U at hy
  rw [hf] at hy
  exact hy.elim

private theorem clopenRetraction_apply_incl {U : Set X} (hU : IsClopen U) (x y : U) :
    clopenRetraction hU x (incl U y) = y := by
  classical
  change (if h : y.val ∈ U then (⟨y.val, h⟩ : U) else x) = y
  rw [dite_eq_left y.property]

private theorem clopenRetraction_comp_incl {U : Set X} (hU : IsClopen U) (x : U) :
    (clopenRetraction hU x).comp (incl U) = ContinuousMap.id U := by
  apply ContinuousMap.ext
  intro y
  exact clopenRetraction_apply_incl hU x y

/-- The integral homology of a nonempty clopen subset injects into the homology of the space. -/
private theorem clopen_homology_injective (R : Type) [CommRing R] {U : Set X}
    (hU : IsClopen U) (x : U) (n : ℕ) :
    Function.Injective (singularHomologyMap R (incl U) n) := by
  have he : singularHomologyMap R (incl U) n ≫
      singularHomologyMap R (clopenRetraction hU x) n = 𝟙 _ := by
    rw [← singularHomologyMap_comp, clopenRetraction_comp_incl, singularHomologyMap_id]
  intro a b hab
  have h := congrArg (singularHomologyMap R (clopenRetraction hU x) n) hab
  change (singularHomologyMap R (incl U) n ≫
      singularHomologyMap R (clopenRetraction hU x) n) a =
    (singularHomologyMap R (incl U) n ≫ singularHomologyMap R (clopenRetraction hU x) n) b at h
  simpa [he] using h

/-- Inclusion of a clopen subset is injective on the fundamental group. -/
private theorem clopen_fundamentalGroup_injective {U : Set X} (hU : IsClopen U) (x : U) :
    Function.Injective (FundamentalGroup.map (incl U) x) := by
  let r := clopenRetraction hU x
  let hr : r (incl U x) = x := clopenRetraction_apply_incl hU x x
  apply Function.LeftInverse.injective (g := FundamentalGroup.mapOfEq r hr)
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  rw [FundamentalGroup.mapOfEq_apply]
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast
    (by apply Path.ext; funext t; exact (clopenRetraction_apply_incl hU x (γ t)).symm) rfl⟩

/-- A loop at a point is contained in its path component, and inclusion induces an
isomorphism of fundamental groups for clopen path components. -/
noncomputable def pathComponentFundamentalGroupEquiv [LocallyPathConnectedSpace X] (x : X) :
    FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩ ≃*
      FundamentalGroup X x := by
  refine MulEquiv.ofBijective (FundamentalGroup.map (incl (pathComponent x))
    ⟨x, mem_pathComponent_self x⟩) ⟨clopen_fundamentalGroup_injective (IsClopen.pathComponent x) _,
      ?_⟩
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  let : PathConnectedSpace (↑unitInterval : Type) :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  let lifted : Path (⟨x, mem_pathComponent_self x⟩ : pathComponent x)
      ⟨x, mem_pathComponent_self x⟩ :=
    ⟨⟨fun t ↦ ⟨γ t, (isPathConnected_range γ.continuous).mem_pathComponent
      ⟨0, γ.source⟩ ⟨t, rfl⟩⟩, γ.continuous.subtype_mk _⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩
  refine ⟨FundamentalGroup.fromPath ⟦lifted⟧, ?_⟩
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext; rfl) rfl⟩

private noncomputable def abelianizationEquiv {G H : Type*} [Group G] [Group H] (e : G ≃* H) :
    Group.Abelianization G ≃* Group.Abelianization H :=
  { Group.Abelianization.map (e : G →* H) with
    invFun := Group.Abelianization.map (e.symm : H →* G)
    left_inv := by
      intro x
      obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of G x
      simp
    right_inv := by
      intro x
      obtain ⟨h, rfl⟩ := Group.Abelianization.surjective_of H x
      simp }

/-- The abelianization of the fundamental group at a point is the first homology of its
path component. -/
noncomputable def hurewiczH1PathComponent [LocallyPathConnectedSpace X] (x : X) :
    Group.Abelianization (FundamentalGroup X x) ≃*
      Multiplicative (SingularHomology ℤ (pathComponent x) 1) := by
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  exact (abelianizationEquiv (pathComponentFundamentalGroupEquiv x).symm).trans
    (hurewiczH1 (⟨x, mem_pathComponent_self x⟩ : pathComponent x))

/-- Trivial first homology implies that the fundamental group of each component has trivial
abelianization. -/
theorem abelianization_subsingleton_of_trivialFirstHomology (X : Type u)
    [TopologicalSpace X] [LocallyPathConnectedSpace X] [TrivialFirstHomologySpace X] (x : X) :
    Subsingleton (Group.Abelianization (FundamentalGroup X x)) := by
  let : Subsingleton (SingularHomology ℤ X 1) := TrivialFirstHomologySpace.out (X := X)
  let : Subsingleton (SingularHomology ℤ (pathComponent x) 1) :=
    (clopen_homology_injective ℤ (IsClopen.pathComponent x)
      ⟨x, mem_pathComponent_self x⟩ 1).subsingleton
  exact (hurewiczH1PathComponent x).toEquiv.subsingleton

/-- If the fundamental groups are abelian and integral homology is torsion-free, then
the fundamental groups are torsion-free. -/
theorem torsionFreeFundamentalGroup_of_abelian_of_torsionFreeHomology
    [LocallyPathConnectedSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [hTF : TorsionFreeHomologySpace X] : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let e := hurewiczH1PathComponent x
  let v := e (Group.Abelianization.of g)
  have hv : v ^ n = 1 := by
    rw [← map_pow, ← map_pow, hg, map_one, map_one]
  have hz : n • v.toAdd = 0 := congrArg Multiplicative.toAdd hv
  let i := singularHomologyMap ℤ (incl (pathComponent x)) 1
  have hi := clopen_homology_injective ℤ (IsClopen.pathComponent x) ⟨x, mem_pathComponent_self x⟩ 1
  have hz' : n • i v.toAdd = 0 := by
    change n • i.hom v.toAdd = 0
    rw [← map_nsmul, hz, map_zero]
  have hv₀ : v.toAdd = 0 := hi (by
    rw [show i 0 = 0 from i.hom.map_zero]
    exact hTF.out 1 (i v.toAdd) n hn hz')
  have hg₁ : Group.Abelianization.of g = 1 := e.injective (by
    rw [map_one]
    exact hv₀)
  let f : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  simpa [f] using congrArg f hg₁

/-- In a locally path-connected space, an abelian fundamental group with trivial first
homology is trivial on every path component. -/
theorem fundamentalGroup_subsingleton_of_abelian_of_trivialFirstHomology
    [LocallyPathConnectedSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [TrivialFirstHomologySpace X] (x : X) : Subsingleton (FundamentalGroup X x) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let : Subsingleton (Group.Abelianization (FundamentalGroup X x)) :=
    abelianization_subsingleton_of_trivialFirstHomology X x
  let f : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  have hf : Function.Surjective f := fun g ↦ ⟨Group.Abelianization.of g, by simp [f]⟩
  exact hf.subsingleton

/-- Abelian fundamental groups with vanishing first homology are finite. -/
theorem finiteFundamentalGroup_of_abelian_of_trivialFirstHomology
    [LocallyPathConnectedSpace X] [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ let _ := fundamentalGroup_subsingleton_of_abelian_of_trivialFirstHomology x
           inferInstance⟩

/-- Abelian fundamental groups with vanishing first homology are torsion-free. -/
theorem torsionFreeFundamentalGroup_of_abelian_of_trivialFirstHomology
    [LocallyPathConnectedSpace X] [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x g _ _ _ ↦
    (fundamentalGroup_subsingleton_of_abelian_of_trivialFirstHomology x).elim g 1⟩

private theorem clopen_finiteFundamentalGroup [h : FiniteFundamentalGroupSpace X]
    {U : Set X} (hU : IsClopen U) : FiniteFundamentalGroupSpace U :=
  ⟨fun x ↦ let : Finite (FundamentalGroup X (incl U x)) := h.out x.val
    Finite.of_injective _ (clopen_fundamentalGroup_injective hU x)⟩

private theorem clopen_torsionFreeHomology [h : TorsionFreeHomologySpace X]
    {U : Set X} (hU : IsClopen U) (x : U) : TorsionFreeHomologySpace U := by
  refine ⟨fun n a k hk ha ↦ ?_⟩
  let i := singularHomologyMap ℤ (incl U) n
  have hinj := clopen_homology_injective ℤ hU x n
  apply hinj
  rw [show i 0 = 0 from i.hom.map_zero]
  apply h.out n (i a) k hk
  change k • i.hom a = 0
  rw [← map_nsmul, ha, map_zero]

private theorem pathConnected_trivialFirstHomology_of_finite_of_torsionFreeHomology
    [PathConnectedSpace X] [hFin : FiniteFundamentalGroupSpace X]
    [hTF : TorsionFreeHomologySpace X] : TrivialFirstHomologySpace X := by
  obtain ⟨x⟩ := (inferInstance : PathConnectedSpace X).nonempty
  let : Finite (FundamentalGroup X x) := hFin.out x
  let : Finite (Group.Abelianization (FundamentalGroup X x)) :=
    Finite.of_surjective _ (Group.Abelianization.surjective_of _)
  let : Finite (Multiplicative (SingularHomology ℤ X 1)) :=
    Finite.of_injective _ (hurewiczH1 x).symm.injective
  refine ⟨⟨fun a b ↦ ?_⟩⟩
  have zero_of (c : SingularHomology ℤ X 1) : c = 0 := by
    let m := Multiplicative.ofAdd c
    have hpow := pow_orderOf_eq_one m
    exact hTF.out 1 c (orderOf m) (ne_of_gt (orderOf_pos m))
      (congrArg Multiplicative.toAdd hpow)
  rw [zero_of a, zero_of b]

/-- A finite space with finite fundamental groups and torsion-free homology has trivial
first homology. Clopen path components reduce this to Hurewicz on a connected space. -/
theorem trivialFirstHomology_of_finiteFundamentalGroup_of_torsionFreeHomology
    [Finite X] [hFin : FiniteFundamentalGroupSpace X] [hTF : TorsionFreeHomologySpace X] :
    TrivialFirstHomologySpace X := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y],
    Nat.card Y = m → FiniteFundamentalGroupSpace Y → TorsionFreeHomologySpace Y →
      TrivialFirstHomologySpace Y
  suffices h : ∀ m, P m by exact h (Nat.card X) X rfl hFin hTF
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ hm hF hT
    let _ := hF
    let _ := hT
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      exact ⟨isEmpty_singularHomology_subsingleton ℤ 1⟩
    | inr hN =>
      obtain ⟨y⟩ := hN
      let U := pathComponent y
      let V := Uᶜ
      have hU : IsClopen U := IsClopen.pathComponent y
      have hV : IsClopen V := hU.compl
      have hy : y ∈ U := mem_pathComponent_self y
      have hUV : U ∪ V = univ := union_compl_self U
      have hyV : y ∉ V := by simpa [V] using hy
      have hUVEmpty : IsEmpty (U ∩ V : Set Y) := by
        constructor
        rintro ⟨z, hzU, hzV⟩
        exact hzV hzU
      have hUVH0 := @isEmpty_singularHomology_subsingleton ℤ _ (U ∩ V : Set Y) _ hUVEmpty 0
      have hU₁ : Subsingleton (SingularHomology ℤ U 1) := by
        have : PathConnectedSpace U := isPathConnected_iff_pathConnectedSpace.mp
          (isPathConnected_pathComponent (x := y))
        have := clopen_finiteFundamentalGroup hU
        have := clopen_torsionFreeHomology hU ⟨y, hy⟩
        exact pathConnected_trivialFirstHomology_of_finite_of_torsionFreeHomology.out
      have hV₁ : Subsingleton (SingularHomology ℤ V 1) := by
        cases isEmpty_or_nonempty V with
        | inl hE =>
          let _ := hE
          exact isEmpty_singularHomology_subsingleton ℤ 1
        | inr hN =>
          obtain ⟨v⟩ := hN
          have hCard : Nat.card V < m := by
            rw [← hm]
            let _ := Fintype.ofFinite Y
            let _ := Fintype.ofFinite V
            rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
            exact Fintype.card_subtype_lt hyV
          exact (ih (Nat.card V) hCard V rfl (clopen_finiteFundamentalGroup hV)
            (clopen_torsionFreeHomology hV v)).out
      refine ⟨⟨fun a b ↦ ?_⟩⟩
      have zero_of (c : SingularHomology ℤ Y 1) : c = 0 := by
        have hc : mayerVietorisBoundary ℤ hU.2 hV.2 hUV 0 c = 0 := hUVH0.elim _ _
        obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℤ hU.2 hV.2 hUV 0 c).mp hc
        have hp₀ : p = 0 := Prod.ext (hU₁.elim _ _) (hV₁.elim _ _)
        simpa [hp₀] using hp.symm
      rw [zero_of a, zero_of b]

section RationalCoefficients

/-- Coefficient inclusion on concrete singular chains. -/
private noncomputable def ratChain (n : ℕ) : ConcreteChain ℤ X n →+ ConcreteChain ℚ X n :=
  Finsupp.mapRange.addMonoidHom (Int.castAddHom ℚ)

private theorem ratChain_injective (n : ℕ) :
    Function.Injective (ratChain (X := X) n) :=
  Finsupp.mapRange_injective _ (Int.cast_zero : ((0 : ℤ) : ℚ) = 0) Int.cast_injective

private theorem ratChain_single (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), X)) (r : ℤ) :
    ratChain n (Finsupp.single s r) = Finsupp.single s (r : ℚ) := by
  change Finsupp.mapRange (Int.castAddHom ℚ) (map_zero _) (Finsupp.single s r) = _
  rw [Finsupp.mapRange_single]
  rfl

private theorem ratChain_concreteBoundary (n : ℕ) (z : ConcreteChain ℤ X (n + 1)) :
    ratChain n (concreteBoundary ℤ X n z) = concreteBoundary ℚ X n (ratChain (n + 1) z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | single s r =>
    rw [concreteBoundary_single, ratChain_single, concreteBoundary_single, map_sum]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    simp only [Finsupp.smul_single, smul_eq_mul, ratChain_single, Int.cast_mul, Int.cast_pow,
      Int.cast_neg, Int.cast_one]

/-- A rational chain becomes integral after multiplication by a nonzero natural number. -/
private theorem ratChain_clear_denominators (n : ℕ) (z : ConcreteChain ℚ X n) :
    ∃ k : ℕ, k ≠ 0 ∧ ∃ w : ConcreteChain ℤ X n, ratChain n w = k • z := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨1, one_ne_zero, 0, by simp only [map_zero, smul_zero]⟩
  | add a b ha hb =>
    obtain ⟨k, hk, u, hu⟩ := ha
    obtain ⟨l, hl, v, hv⟩ := hb
    refine ⟨k * l, mul_ne_zero hk hl, l • u + k • v, ?_⟩
    simp only [map_add, map_nsmul, hu, hv, smul_add, smul_smul, Nat.mul_comm l k]
  | single s q =>
    refine ⟨q.den, q.den_ne_zero, Finsupp.single s q.num, ?_⟩
    simp only [ratChain_single, Finsupp.smul_single, nsmul_eq_mul]
    congr 1
    have hden : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.den_ne_zero
    simpa only [mul_comm] using ((eq_div_iff hden).mp (Rat.num_div_den q).symm).symm

private theorem rationalBoundary_of_cycle [RationallyAcyclicSpace X]
    (z : ConcreteChain ℚ X 1) (hz : concreteBoundary ℚ X 0 z = 0) :
    ∃ w : ConcreteChain ℚ X 2, concreteBoundary ℚ X 1 w = z := by
  let K := concreteSingularChainComplex ℚ X
  let S := K.sc' 2 1 0
  let e : SingularHomology ℚ X 1 ≅ S.homology :=
    singularHomologyIsoConcrete ℚ X 1 ≪≫
      ShortComplex.homologyMapIso (K.isoSc' 2 1 0 (by simp) (by simp))
  let : Subsingleton (SingularHomology ℚ X 1) :=
    RationallyAcyclicSpace.vanish 1 (by simp)
  have hS : Limits.IsZero S.homology := ModuleCat.isZero_iff_subsingleton.mpr
    (e.toLinearEquiv.symm.toEquiv.subsingleton)
  have hExact : S.Exact := S.exact_iff_isZero_homology.mpr hS
  have hEx := (ShortComplex.ShortExact.moduleCat_exact_iff_function_exact S).mp hExact
  have hz' : S.g z = 0 := by
    change (K.d 1 0) z = 0
    rw [concreteSingularChainComplex_d_succ]
    exact hz
  obtain ⟨w, hw⟩ := (hEx z).mp hz'
  change (K.d 2 1) w = z at hw
  rw [concreteSingularChainComplex_d_succ] at hw
  exact ⟨w, hw⟩

/-- Rational acyclicity forces every class in first integral homology to be torsion. -/
theorem rationallyAcyclic_firstHomology_torsion [RationallyAcyclicSpace X]
    (a : SingularHomology ℤ X 1) : ∃ k : ℕ, k ≠ 0 ∧ k • a = 0 := by
  let e := singularHomologyOneEquivConcreteH1 X
  obtain ⟨z, hz⟩ := Submodule.Quotient.mk_surjective _ (e a)
  have hQz : concreteBoundary ℚ X 0 (ratChain 1 z.val) = 0 := by
    rw [← ratChain_concreteBoundary, LinearMap.mem_ker.mp z.property, map_zero]
  obtain ⟨b, hb⟩ := rationalBoundary_of_cycle _ hQz
  obtain ⟨k, hk, w, hw⟩ := ratChain_clear_denominators 2 b
  have hkw : concreteBoundary ℤ X 1 w = k • z.val := by
    apply ratChain_injective 1
    rw [ratChain_concreteBoundary, hw, map_nsmul, map_nsmul, hb]
  refine ⟨k, hk, e.injective ?_⟩
  rw [map_nsmul, map_zero, ← hz, ← Submodule.Quotient.mk_smul]
  rw [← Submodule.Quotient.mk_zero, concreteH1_mk_eq_iff]
  change k • z.val - 0 ∈ LinearMap.range (concreteBoundary ℤ X 1)
  rw [sub_zero]
  exact ⟨w, hkw⟩

/-- A rationally acyclic space with torsion-free homology has trivial integral first homology. -/
theorem trivialFirstHomology_of_rationallyAcyclic_of_torsionFreeHomology
    [RationallyAcyclicSpace X] [hTF : TorsionFreeHomologySpace X] : TrivialFirstHomologySpace X :=
  ⟨⟨fun a b ↦ by
    have zero_of (c : SingularHomology ℤ X 1) : c = 0 := by
      obtain ⟨k, hk, hc⟩ := rationallyAcyclic_firstHomology_torsion c
      exact hTF.out 1 c k hk hc
    rw [zero_of a, zero_of b]⟩⟩

private noncomputable def hurewiczAbelianOfPathConnected [PathConnectedSpace X]
    [hAb : AbelianFundamentalGroupSpace X] (x : X) :
    FundamentalGroup X x ≃* Multiplicative (SingularHomology ℤ X 1) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let lift : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  have hinj : Function.Injective (Group.Abelianization.of :
      FundamentalGroup X x →* Group.Abelianization (FundamentalGroup X x)) :=
    Function.LeftInverse.injective (g := lift) (by intro; simp [lift])
  exact (MulEquiv.ofBijective Group.Abelianization.of
    ⟨hinj, Group.Abelianization.surjective_of _⟩).trans (hurewiczH1 x)

/-- A rationally acyclic space with finitely generated abelian fundamental group has finite
fundamental group. -/
theorem finiteFundamentalGroup_of_rationallyAcyclic_of_abelian_of_fg
    [hR : RationallyAcyclicSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [hFG : FinitelyGeneratedFundamentalGroupSpace X] : FiniteFundamentalGroupSpace X := by
  let _ := hR.pathConnected
  refine ⟨fun x ↦ ?_⟩
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let _ := hFG.out x
  let e := hurewiczAbelianOfPathConnected x
  refine CommGroup.finite_of_fg_isMulTorsion _ fun g ↦ isOfFinOrder_iff_pow_eq_one.mpr ?_
  obtain ⟨k, hk, h₀⟩ := rationallyAcyclic_firstHomology_torsion (e g).toAdd
  refine ⟨k, Nat.pos_of_ne_zero hk, e.injective ?_⟩
  rw [map_pow, map_one]
  exact h₀

end RationalCoefficients

section FiniteGeneration

private theorem moduleFinite_homology_zero [Finite X] :
    Module.Finite ℤ (SingularHomology ℤ X 0) := by
  let J := ZerothHomotopy (TopCat.of X)
  let : Finite J := Finite.of_surjective ZerothHomotopy.mk ZerothHomotopy.mk_surjective
  let e : SingularHomology ℤ X 0 ≅ ModuleCat.of ℤ (J →₀ ℤ) :=
    (TopCat.of X).singularHomology₀Iso (ModuleCat.of ℤ (ULift.{u} ℤ)) ≪≫ sigmaULiftIsoFinsupp ℤ J
  exact Module.Finite.equiv e.toLinearEquiv.symm

private theorem exists_minimal_openCover {Y : Type u} [TopologicalSpace Y]
    [PartialOrder Y] [Topology.IsUpperSet Y] [Finite Y] [Nonempty Y] :
    ∃ b : Y, IsOpen (Ici b) ∧ IsOpen ({b}ᶜ : Set Y) ∧ Ici b ∪ {b}ᶜ = univ := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal
    (α := Yᵒᵈ) (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  let b : Y := OrderDual.ofDual a
  have hb : IsMin b := fun _ h ↦ ha.2 trivial h
  refine ⟨b, Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici b),
    ((isClosed_singleton_iff_isMin b).2 hb).isOpen_compl, eq_univ_of_forall ?_⟩
  intro y
  by_cases h : y = b
  · subst y
    exact Or.inl (mem_Ici.mpr le_rfl)
  · exact Or.inr (by simpa using h)

/-- Every integral homology group of a finite T₀ space is finitely generated. Induct on the
number of points using Mayer–Vietoris for a minimal point's principal upset and the open
complement of its singleton. -/
theorem moduleFinite_singularHomology [Finite X] [T0Space X] (n : ℕ) :
    Module.Finite ℤ (SingularHomology ℤ X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, Module.Finite ℤ (SingularHomology ℤ Y k)
  suffices h : ∀ m, P m by exact h (Nat.card X) X rfl n
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm
    rintro (_ | k)
    · exact moduleFinite_homology_zero
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      let _ := isEmpty_singularHomology_subsingleton ℤ (X := Y) (k + 1)
      infer_instance
    | inr hN =>
      let _ := hN
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hU, hV, hUV⟩ := exists_minimal_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology ℤ U (k + 1)) :=
        contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      let _ := Fintype.ofFinite V
      let _ := Fintype.ofFinite (U ∩ V : Set Y)
      have hcard : Nat.card V < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ V by simp [V])
      have hcardUV : Nat.card (U ∩ V : Set Y) < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ (U ∩ V : Set Y) by simp [V])
      let _ := ih (Nat.card V) hcard V rfl (k + 1)
      let _ := ih (Nat.card (U ∩ V : Set Y)) hcardUV (U ∩ V : Set Y) rfl k
      let : Module ℤ (SingularHomology ℤ U (k + 1) × SingularHomology ℤ V (k + 1)) :=
        Prod.instModule
      let _ := isNoetherian_of_range_eq_ker (mayerVietorisOut ℤ U V (k + 1))
        (mayerVietorisBoundary ℤ hU hV hUV k)
        ((LinearMap.exact_iff.mp (mayerVietoris_exact_right ℤ hU hV hUV k)).symm)
      infer_instance

/-- The first integral homology of a finite T₀ space is finitely generated. -/
theorem moduleFinite_firstHomology [Finite X] [T0Space X] :
    Module.Finite ℤ (SingularHomology ℤ X 1) := moduleFinite_singularHomology 1

/-- Homology vanishes in degrees at least the number of points of the finite
space. The cardinal bound decreases on both the complement of a minimal
point and its overlap with the contractible principal upper set. -/
theorem singularHomology_subsingleton_of_card_le [Finite X] [T0Space X]
    (R : Type) [CommRing R] (n : ℕ) (hn : Nat.card X ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, m ≤ k → Subsingleton (SingularHomology R Y k)
  suffices h : ∀ m, P m by exact h _ X rfl n hn
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm k hk
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      exact isEmpty_singularHomology_subsingleton R k
    | inr hN =>
      let _ := hN
      have hm₀ : 0 < m := hm ▸ Nat.card_pos
      obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k ≠ 0)
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hU, hV, hUV⟩ := exists_minimal_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology R U (k + 1)) :=
        contractible_singularHomology_subsingleton R (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      have card_lt (S : Set Y) (hs : b ∉ S) : Nat.card S < m := by
        let _ := Fintype.ofFinite S
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt hs
      have hVcard := card_lt V (by simp [V])
      have hIcard := card_lt (U ∩ V) (by simp [V])
      let : Subsingleton (SingularHomology R V (k + 1)) :=
        ih _ hVcard V rfl _ (by omega)
      let : Subsingleton (SingularHomology R (U ∩ V : Set Y) k) :=
        ih _ hIcard (U ∩ V : Set Y) rfl _ (by omega)
      refine ⟨fun x y ↦ sub_eq_zero.mp ?_⟩
      obtain ⟨p, hp⟩ := (mayerVietoris_exact_right R hU hV hUV k (x - y)).mp
        (Subsingleton.elim _ _)
      rw [show p = 0 from Subsingleton.elim _ _, map_zero] at hp
      exact hp.symm

/-- An abelian torsion-free fundamental group of a finite space is a finite-rank
integer lattice. The rank comes from integral first homology on the path component. -/
theorem exists_fundamentalGroup_lattice [Finite X] [T0Space X]
    [LocallyPathConnectedSpace X] [hAb : AbelianFundamentalGroupSpace X]
    [hTF : TorsionFreeFundamentalGroupSpace X] (x : X) :
    ∃ r : ℕ, Nonempty (FundamentalGroup X x ≃* Multiplicative (Fin r → ℤ)) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let lift : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  have hinj : Function.Injective (Group.Abelianization.of :
      FundamentalGroup X x →* Group.Abelianization (FundamentalGroup X x)) :=
    Function.LeftInverse.injective (g := lift) (by intro; simp [lift])
  let e := (MulEquiv.ofBijective Group.Abelianization.of
    ⟨hinj, Group.Abelianization.surjective_of _⟩).trans (hurewiczH1PathComponent x)
  let H := SingularHomology ℤ (pathComponent x) 1
  let : Module.Finite ℤ H := moduleFinite_firstHomology
  let : Module.IsTorsionFree ℤ H := Module.IsTorsionFree.of_smul_eq_zero fun k h hk ↦ by
    by_cases hk₀ : k = 0
    · exact Or.inl hk₀
    right
    have hn : k.natAbs • h = 0 := natAbs_nsmul_eq_zero.mpr
      ((int_smul_eq_zsmul (inferInstance : Module ℤ H) k h).symm.trans hk)
    let g := e.symm (Multiplicative.ofAdd h)
    have hg : g ^ k.natAbs = 1 := by
      apply e.injective
      rw [map_pow, MulEquiv.apply_symm_apply, map_one]
      exact congrArg Multiplicative.ofAdd hn
    have h₁ := hTF.out x g k.natAbs (Int.natAbs_ne_zero.mpr hk₀) hg
    simpa [g] using congrArg (fun v ↦ (e v).toAdd) h₁
  let b := Module.finBasis ℤ H
  exact ⟨_, ⟨e.trans b.equivFun.toAddEquiv.toMultiplicative⟩⟩

/-- Rationally acyclic finite T₀ spaces with abelian fundamental group have finite
fundamental group. -/
theorem finiteFundamentalGroup_of_rationallyAcyclic_of_abelian [Finite X] [T0Space X]
    [hR : RationallyAcyclicSpace X] [AbelianFundamentalGroupSpace X] :
    FiniteFundamentalGroupSpace X := by
  let _ := hR.pathConnected
  let : AddGroup.FG (SingularHomology ℤ X 1) := by
    let H := SingularHomology ℤ X 1
    have hm : H.isModule = AddCommGroup.toIntModule (↑H : Type u) := Subsingleton.elim _ _
    have hf : @Module.Finite ℤ H _ _ H.isModule := moduleFinite_firstHomology
    have hf' : @Module.Finite ℤ H _ _ (AddCommGroup.toIntModule _) := hm ▸ hf
    exact Module.Finite.iff_addGroup_fg.mp hf'
  have hT : IsAddTorsion (SingularHomology ℤ X 1) := by
    intro a
    obtain ⟨k, hk, ha⟩ := rationallyAcyclic_firstHomology_torsion a
    exact isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨k, Nat.pos_of_ne_zero hk, ha⟩
  let _ := AddCommGroup.finite_of_fg_isAddTorsion _ hT
  exact ⟨fun x ↦ Finite.of_injective
    ((hurewiczAbelianOfPathConnected x).toEquiv.trans Multiplicative.toAdd).toFun
    ((hurewiczAbelianOfPathConnected x).toEquiv.trans Multiplicative.toAdd).injective⟩

end FiniteGeneration

end TopologyByExample.FiniteT0
