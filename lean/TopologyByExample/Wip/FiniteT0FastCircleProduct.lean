/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Products with circle models

Adapt the Mayer–Vietoris proof of `singularHomologyCircleProdSuccEquiv` to
an arbitrary two-set cover with the same homotopy data.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set CategoryTheory

noncomputable section

namespace TopologyByExample

/-- Product splitting for a circle model covered by two contractible open arcs. -/
def circleModelProdSuccEquiv (R : Type) [CommRing R] {T : Type} [TopologicalSpace T]
    {A B : Set T} (ha : IsOpen A) (hb : IsOpen B) (hab : A ∪ B = univ)
    [ContractibleSpace A] [ContractibleSpace B]
    (e : ContinuousMap.HomotopyEquiv (A ∩ B : Set T) Bool)
    (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    SingularHomology R (T × Y) (n + 1) ≃ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n := by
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
  let hUVEq : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (Bool × Y) :=
    homeoUV.toHomotopyEquiv.trans
      (homotopyEquivProdRight
        e)
  let eUV : ∀ m : ℕ,
      (SingularHomology R Y m × SingularHomology R Y m) ≃ₗ[R]
        SingularHomology R (U ∩ V : Set X) m :=
    fun m ↦ (boolProdSingularHomologyEquiv R Y m).trans
      (homotopyEquivSingularHomologyEquiv R hUVEq.symm m)
  have hpU_eq : hEqU.toFun = ContinuousMap.snd.comp (mvInclUToX U) := rfl
  have hpV_eq : hEqV.toFun = ContinuousMap.snd.comp (mvInclVToX V) := rfl
  have hmvIn_fst : ∀ (m : ℕ) (a b : SingularHomology R Y m),
      eU m (mayerVietorisIn R U V m (eUV m (a, b))).1 = a + b := by
    intro m a b
    have hcomp : (hEqU.toFun.comp (mvInclUVToU U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToU U V) m ≫ singularHomologyMap R hEqU.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (boolProdSingularHomologyEquiv R Y m (a, b))) hm
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToU U V) m ≫
      singularHomologyMap R hEqU.toFun m) (boolProdSingularHomologyEquiv R Y m (a, b)) = a + b
    rw [hval]
    exact singularHomologyMap_snd_boolProd_equiv R Y m a b
  have hmvIn_snd : ∀ (m : ℕ) (a b : SingularHomology R Y m),
      eV m (mayerVietorisIn R U V m (eUV m (a, b))).2 = -(a + b) := by
    intro m a b
    have hcomp : (hEqV.toFun.comp (mvInclUVToV U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToV U V) m ≫ singularHomologyMap R hEqV.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (boolProdSingularHomologyEquiv R Y m (a, b))) hm
    change eV m (-singularHomologyMap R (mvInclUVToV U V) m
      (singularHomologyMap R hUVEq.invFun m (boolProdSingularHomologyEquiv R Y m (a, b)))) =
      -(a + b)
    rw [map_neg]
    congr 1
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToV U V) m ≫
      singularHomologyMap R hEqV.toFun m) (boolProdSingularHomologyEquiv R Y m (a, b)) = a + b
    rw [hval]
    exact singularHomologyMap_snd_boolProd_equiv R Y m a b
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
  let qMap : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R Y n :=
    ((LinearMap.fst R (SingularHomology R Y n) (SingularHomology R Y n)).comp
      (eUV n).symm.toLinearMap).comp (mayerVietorisBoundary R hU hV hUV n)
  let Φ : SingularHomology R X (n + 1) →ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n :=
    pMap.prod qMap
  refine LinearEquiv.ofBijective Φ ⟨?_, ?_⟩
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
      have ha0 : a = 0 := by
        have hq : qMap z = a := by simp [qMap, hab]
        rw [← hq, hq0]
      have hin0 : mayerVietorisIn R U V n (eUV n (a, b)) = 0 := by
        rw [← hδeq]
        exact (mayerVietoris_exact_left R hU hV hUV n _).mpr ⟨z, rfl⟩
      have hsum : a + b = 0 := by
        have hf := congrArg (fun p ↦ eU n p.1) hin0
        rw [hmvIn_fst n a b] at hf
        simpa using hf
      have hb0 : b = 0 := by rw [ha0, zero_add] at hsum; exact hsum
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
        rw [hmvIn_fst (n + 1) (eU (n + 1) u) 0, add_zero]
      · apply (eV (n + 1)).injective
        rw [hmvIn_snd (n + 1) (eU (n + 1) u) 0, add_zero]
        exact (eq_neg_of_add_eq_zero_right hsum).symm
    rw [← huv]
    exact (mayerVietoris_exact_mid R hU hV hUV (n + 1) (u, v)).mpr
      ⟨eUV (n + 1) (eU (n + 1) u, 0), heq⟩
  · -- Surjectivity of `Φ`.
    rintro ⟨y₁, y₀⟩
    have hin0 : mayerVietorisIn R U V n (eUV n (y₀, -y₀)) = 0 := by
      apply Prod.ext
      · apply (eU n).injective
        rw [hmvIn_fst n y₀ (-y₀), add_neg_cancel, Prod.fst_zero, map_zero]
      · apply (eV n).injective
        rw [hmvIn_snd n y₀ (-y₀), add_neg_cancel, neg_zero, Prod.snd_zero, map_zero]
    obtain ⟨z₀, hz₀⟩ :=
      (mayerVietoris_exact_left R hU hV hUV n (eUV n (y₀, -y₀))).mp hin0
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
        map_zero, add_zero, hz₀, LinearEquiv.symm_apply_apply, LinearMap.fst_apply]

end TopologyByExample
