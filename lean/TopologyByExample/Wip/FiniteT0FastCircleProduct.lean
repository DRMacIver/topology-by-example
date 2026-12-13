/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Homology of products with spaces covered by two contractible sets

Adapt the Mayer–Vietoris proof of `singularHomologyCircleProdSuccEquiv` to
an arbitrary two-set cover with contractible pieces. Keeping the projection
in the statement lets us iterate the splitting for successive suspensions.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set CategoryTheory

noncomputable section

namespace TopologyByExample

/-- A splitting in which projection to the second space induces the first coordinate. -/
def ProductSplit (R : Type) [CommRing R] (T Y : Type) [TopologicalSpace T] [TopologicalSpace Y]
    (n : ℕ) (M : ModuleCat.{0} R) :=
  { e : (SingularHomology R Y n × M) ≃ₗ[R] SingularHomology R (T × Y) n //
    ∀ (a : SingularHomology R Y n) (b : M), singularHomologyMap R ContinuousMap.snd n
      (e (a, b)) = a }

/-- Splitting over two discrete points in sum and second coordinates. -/
def boolSplit (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    ProductSplit R Bool Y n (SingularHomology R Y n) := by
  let M := SingularHomology R Y n
  let e : (M × M) ≃ₗ[R] (M × M) :=
    { toFun := fun p ↦ (p.1 - p.2, p.2)
      invFun := fun p ↦ (p.1 + p.2, p.2)
      map_add' := fun p q ↦ Prod.ext (by simp; abel) rfl
      map_smul' := fun r p ↦ Prod.ext (by simp [smul_sub]) rfl
      left_inv := fun p ↦ Prod.ext (sub_add_cancel _ _) rfl
      right_inv := fun p ↦ Prod.ext (add_sub_cancel_right _ _) rfl }
  refine ⟨e.trans (boolProdSingularHomologyEquiv R Y n), fun a b ↦ ?_⟩
  exact (singularHomologyMap_snd_boolProd_equiv R Y n (a - b) b).trans (sub_add_cancel _ _)

/-- Passing from the intersection to a union of two contractible open sets shifts
the complementary summand by one degree, preserving the projection. -/
def coverProdSplit (R : Type) [CommRing R] {T Z : Type} [TopologicalSpace T]
    [TopologicalSpace Z] {A B : Set T} (ha : IsOpen A) (hb : IsOpen B) (hab : A ∪ B = univ)
    [ContractibleSpace A] [ContractibleSpace B]
    (e : ContinuousMap.HomotopyEquiv (A ∩ B : Set T) Z)
    (Y : Type) [TopologicalSpace Y] {M : ℕ → ModuleCat.{0} R}
    (split : ∀ n, ProductSplit R Z Y n (M n)) (n : ℕ) :
    ProductSplit R T Y (n + 1) (M n) := by
  let X := T × Y
  let U : Set X := A ×ˢ Set.univ
  let V : Set X := B ×ˢ Set.univ
  have hU : IsOpen U := ha.prod isOpen_univ
  have hV : IsOpen V := hb.prod isOpen_univ
  have hUV : U ∪ V = Set.univ := by
    ext ⟨x, y⟩
    have hx : x ∈ A ∪ B := by
      rw [hab]; trivial
    rcases hx with h1 | h2
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨h1, trivial⟩⟩
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨h2, trivial⟩⟩
  let hEqU : ContinuousMap.HomotopyEquiv (U : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) A).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (A : Set T) Y)
  let hEqV : ContinuousMap.HomotopyEquiv (V : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) B).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (B : Set T) Y)
  let eU : ∀ m : ℕ, SingularHomology R (U : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqU m
  let eV : ∀ m : ℕ, SingularHomology R (V : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqV m
  let homeoUV : (U ∩ V : Set X) ≃ₜ
      ((A ∩ B : Set T) × Y) :=
    { toFun := fun x ↦ (⟨x.val.1, x.property.1.1, x.property.2.1⟩, x.val.2)
      invFun := fun p ↦
        ⟨(p.1.val, p.2), ⟨p.1.property.1, trivial⟩, ⟨p.1.property.2, trivial⟩⟩
      left_inv := fun ⟨⟨_, _⟩, ⟨_, _⟩, ⟨_, _⟩⟩ ↦ rfl
      right_inv := fun ⟨⟨_, _, _⟩, _⟩ ↦ rfl
      continuous_toFun :=
        (Continuous.subtype_mk (continuous_fst.comp continuous_subtypeVal) _).prodMk
          (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun := Continuous.subtype_mk
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) _ }
  let hUVEq : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (Z × Y) :=
    homeoUV.toHomotopyEquiv.trans
      (homotopyEquivProdRight e)
  let eUV : ∀ m : ℕ,
      (SingularHomology R Y m × M m) ≃ₗ[R]
        SingularHomology R (U ∩ V : Set X) m :=
    fun m ↦ (split m).val.trans
      (homotopyEquivSingularHomologyEquiv R hUVEq.symm m)
  have hpU_eq : hEqU.toFun = ContinuousMap.snd.comp (mvInclUToX U) := rfl
  have hpV_eq : hEqV.toFun = ContinuousMap.snd.comp (mvInclVToX V) := rfl
  have hmvIn_fst : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : M m),
      eU m (mayerVietorisIn R U V m (eUV m (a, b))).1 = a := by
    intro m a b
    have hcomp : (hEqU.toFun.comp (mvInclUVToU U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToU U V) m ≫ singularHomologyMap R hEqU.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f ((split m).val (a, b))) hm
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToU U V) m ≫
      singularHomologyMap R hEqU.toFun m) ((split m).val (a, b)) = a
    rw [hval]
    exact (split m).property a b
  have hmvIn_snd : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : M m),
      eV m (mayerVietorisIn R U V m (eUV m (a, b))).2 = -a := by
    intro m a b
    have hcomp : (hEqV.toFun.comp (mvInclUVToV U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToV U V) m ≫ singularHomologyMap R hEqV.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f ((split m).val (a, b))) hm
    change eV m (-singularHomologyMap R (mvInclUVToV U V) m
      (singularHomologyMap R hUVEq.invFun m ((split m).val (a, b)))) =
      -a
    rw [map_neg]
    congr 1
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToV U V) m ≫
      singularHomologyMap R hEqV.toFun m) ((split m).val (a, b)) = a
    rw [hval]
    exact (split m).property a b
  have hsnd_out : ∀ (u : SingularHomology R (U : Set X) (n + 1))
      (v : SingularHomology R (V : Set X) (n + 1)),
      singularHomologyMap R ContinuousMap.snd (n + 1) (mayerVietorisOut R U V (n + 1) (u, v)) =
        eU (n + 1) u + eV (n + 1) v := by
    intro u v
    rw [mayerVietorisOut_apply, map_add]
    have h1 : singularHomologyMap R (mvInclUToX U) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqU.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpU_eq]
    have h2 : singularHomologyMap R (mvInclVToX V) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqV.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpV_eq]
    have hu := congrArg (fun f ↦ f u) h1
    have hv := congrArg (fun f ↦ f v) h2
    exact congrArg₂ (· + ·) hu hv
  let pMap : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R Y (n + 1) :=
    (singularHomologyMap R ContinuousMap.snd (n + 1)).hom
  let qMap : SingularHomology R X (n + 1) →ₗ[R] M n :=
    ((LinearMap.snd R (SingularHomology R Y n) (M n)).comp
      (eUV n).symm.toLinearMap).comp (mayerVietorisBoundary R hU hV hUV n)
  let Φ : SingularHomology R X (n + 1) →ₗ[R]
      SingularHomology R Y (n + 1) × M n :=
    pMap.prod qMap
  suffices h : Function.Bijective Φ by
    let E := LinearEquiv.ofBijective Φ h
    exact ⟨E.symm, fun a b ↦ congrArg Prod.fst (E.apply_symm_apply (a, b))⟩
  constructor
  · -- Injectivity of `Φ`.
    intro z₁ z₂ hz
    have h0 : Φ (z₁ - z₂) = 0 := by rw [map_sub, hz, sub_self]
    suffices hsub : z₁ - z₂ = 0 from sub_eq_zero.mp hsub
    set z := z₁ - z₂
    have hp0 : pMap z = 0 := congrArg Prod.fst h0
    have hq0 : qMap z = 0 := congrArg Prod.snd h0
    have hδ0 : mayerVietorisBoundary R hU hV hUV n z = 0 := by
      rcases hab : (eUV n).symm (mayerVietorisBoundary R hU hV hUV n z) with ⟨a, b⟩
      have hδeq : mayerVietorisBoundary R hU hV hUV n z = eUV n (a, b) := by
        rw [← hab, LinearEquiv.apply_symm_apply]
      have hb0 : b = 0 := by
        have hq : qMap z = b := by simp [qMap, hab]
        rw [← hq, hq0]
      have hin0 : mayerVietorisIn R U V n (eUV n (a, b)) = 0 := by
        rw [← hδeq]
        exact (mayerVietoris_exact_left R hU hV hUV n _).mpr ⟨z, rfl⟩
      have ha0 : a = 0 := by
        have hf := congrArg (fun p ↦ eU n p.1) hin0
        rw [hmvIn_fst n a b] at hf
        simpa using hf
      rw [hδeq, ha0, hb0]
      exact map_zero (eUV n)
    obtain ⟨⟨u, v⟩, huv⟩ := (mayerVietoris_exact_right R hU hV hUV n z).mp hδ0
    have hsum : eU (n + 1) u + eV (n + 1) v = 0 := by
      have hp := hsnd_out u v
      rw [huv] at hp
      exact hp.symm.trans hp0
    have heq : mayerVietorisIn R U V (n + 1) (eUV (n + 1) (eU (n + 1) u, 0)) = (u, v) := by
      apply Prod.ext
      · apply (eU (n + 1)).injective
        rw [hmvIn_fst (n + 1) (eU (n + 1) u) 0]
      · apply (eV (n + 1)).injective
        rw [hmvIn_snd (n + 1) (eU (n + 1) u) 0]
        exact (eq_neg_of_add_eq_zero_right hsum).symm
    rw [← huv]
    exact (mayerVietoris_exact_mid R hU hV hUV (n + 1) (u, v)).mpr
      ⟨eUV (n + 1) (eU (n + 1) u, 0), heq⟩
  · -- Surjectivity of `Φ`.
    rintro ⟨y₁, y₀⟩
    have hin0 : mayerVietorisIn R U V n (eUV n (0, y₀)) = 0 := by
      apply Prod.ext
      · apply (eU n).injective
        rw [hmvIn_fst n 0 y₀, Prod.fst_zero, map_zero]
      · apply (eV n).injective
        rw [hmvIn_snd n 0 y₀, neg_zero, Prod.snd_zero, map_zero]
    obtain ⟨z₀, hz₀⟩ :=
      (mayerVietoris_exact_left R hU hV hUV n (eUV n (0, y₀))).mp hin0
    let z := z₀ + mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)
    refine ⟨z, Prod.ext ?_ ?_⟩
    · change pMap z = y₁
      dsimp only [z, pMap]
      rw [map_add]
      change pMap z₀ + singularHomologyMap R ContinuousMap.snd (n + 1)
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = y₁
      rw [hsnd_out, LinearEquiv.apply_symm_apply, map_zero, add_zero, add_sub_cancel]
    · change qMap z = y₀
      have hδout : mayerVietorisBoundary R hU hV hUV n
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = 0 :=
        (mayerVietoris_exact_right R hU hV hUV n _).mpr ⟨_, rfl⟩
      simp only [z, qMap, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, map_add, hδout,
        map_zero, add_zero, hz₀, LinearEquiv.symm_apply_apply, LinearMap.snd_apply]

/-- Product splitting for a circle model covered by two contractible open arcs. -/
def circleModelProdSuccEquiv (R : Type) [CommRing R] {T : Type} [TopologicalSpace T]
    {A B : Set T} (ha : IsOpen A) (hb : IsOpen B) (hab : A ∪ B = univ)
    [ContractibleSpace A] [ContractibleSpace B]
    (e : ContinuousMap.HomotopyEquiv (A ∩ B : Set T) Bool)
    (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    SingularHomology R (T × Y) (n + 1) ≃ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n :=
  (coverProdSplit R ha hb hab e Y (M := SingularHomology R Y) (boolSplit R Y) n).val.symm

end TopologyByExample
