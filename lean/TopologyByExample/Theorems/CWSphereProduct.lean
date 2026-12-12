/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Künneth splitting for products with spheres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set CategoryTheory

namespace TopologyByExample.CWComplexes.SphereProd

variable (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y]

/-- Homology of the second factor shifted up by the dimension of the sphere. -/
def Extra : ℕ → ℕ → ModuleCat.{0} R
  | 0, n => SingularHomology R Y n
  | _ + 1, 0 => ModuleCat.of R PUnit.{1}
  | k + 1, n + 1 => Extra k n

/-- A splitting with projection given by the second coordinate of the product. -/
def Splitting (k n : ℕ) :=
  ∃ e : (SingularHomology R Y n × Extra R Y k n) ≃ₗ[R]
      SingularHomology R (EuclSphere k × Y) n,
    ∀ a b, singularHomologyMap R ContinuousMap.snd n (e (a, b)) = a

private theorem step (k n : ℕ) (ih : ∀ m, Splitting R Y k m) :
    Splitting R Y (k + 1) (n + 1) := by
  classical
  choose E hE using ih
  let X := EuclSphere (k + 1) × Y
  let U : Set X := euclSphereLower k ×ˢ Set.univ
  let V : Set X := euclSphereUpper k ×ˢ Set.univ
  have hU : IsOpen U := (isOpen_euclSphereLower k).prod isOpen_univ
  have hV : IsOpen V := (isOpen_euclSphereUpper k).prod isOpen_univ
  have hUV : U ∪ V = Set.univ := by
    ext ⟨x, y⟩
    have hx : x ∈ euclSphereLower k ∪ euclSphereUpper k := by
      rw [euclSphereLower_union_upper k]; trivial
    rcases hx with h1 | h2
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨h1, trivial⟩⟩
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨h2, trivial⟩⟩
  have : ContractibleSpace (euclSphereLower k : Set (EuclSphere (k + 1))) :=
    euclSphereLower_contractible k
  have : ContractibleSpace (euclSphereUpper k : Set (EuclSphere (k + 1))) :=
    euclSphereUpper_contractible k
  let hEqU : ContinuousMap.HomotopyEquiv (U : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) (euclSphereLower k)).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (euclSphereLower k : Set (EuclSphere (k + 1))) Y)
  let hEqV : ContinuousMap.HomotopyEquiv (V : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) (euclSphereUpper k)).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (euclSphereUpper k : Set (EuclSphere (k + 1))) Y)
  let eU : ∀ m : ℕ, SingularHomology R (U : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqU m
  let eV : ∀ m : ℕ, SingularHomology R (V : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqV m
  let homeoUV : (U ∩ V : Set X) ≃ₜ
      ((euclSphereLower k ∩ euclSphereUpper k : Set (EuclSphere (k + 1))) × Y) :=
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
  let hUVEq : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (EuclSphere k × Y) :=
    homeoUV.toHomotopyEquiv.trans (homotopyEquivProdRight (euclSphereInterHomotopyEquiv k))
  let eUV : ∀ m : ℕ,
      (SingularHomology R Y m × Extra R Y k m) ≃ₗ[R]
        SingularHomology R (U ∩ V : Set X) m :=
    fun m ↦ (E m).trans (homotopyEquivSingularHomologyEquiv R hUVEq.symm m)
  have hpU_eq : hEqU.toFun = ContinuousMap.snd.comp (mvInclUToX U) := rfl
  have hpV_eq : hEqV.toFun = ContinuousMap.snd.comp (mvInclVToX V) := rfl
  have hmvIn_fst : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : Extra R Y k m),
      eU m (mayerVietorisIn R U V m (eUV m (a, b))).1 = a := by
    intro m a b
    have hcomp : (hEqU.toFun.comp (mvInclUVToU U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToU U V) m ≫ singularHomologyMap R hEqU.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (E m (a, b))) hm
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToU U V) m ≫
      singularHomologyMap R hEqU.toFun m) (E m (a, b)) = a
    rw [hval]
    exact hE m a b
  have hmvIn_snd : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : Extra R Y k m),
      eV m (mayerVietorisIn R U V m (eUV m (a, b))).2 = -a := by
    intro m a b
    have hcomp : (hEqV.toFun.comp (mvInclUVToV U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToV U V) m ≫ singularHomologyMap R hEqV.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f (E m (a, b))) hm
    change eV m (-singularHomologyMap R (mvInclUVToV U V) m
      (singularHomologyMap R hUVEq.invFun m (E m (a, b)))) =
      -a
    rw [map_neg]
    congr 1
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToV U V) m ≫
      singularHomologyMap R hEqV.toFun m) (E m (a, b)) = a
    rw [hval]
    exact hE m a b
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
  let qMap : SingularHomology R X (n + 1) →ₗ[R] Extra R Y k n :=
    ((LinearMap.snd R (SingularHomology R Y n) (Extra R Y k n)).comp
      (eUV n).symm.toLinearMap).comp (mayerVietorisBoundary R hU hV hUV n)
  let Φ : SingularHomology R X (n + 1) →ₗ[R]
      SingularHomology R Y (n + 1) × Extra R Y k n :=
    pMap.prod qMap
  suffices hφ : Function.Bijective Φ by
    let f := LinearEquiv.ofBijective Φ hφ
    refine ⟨f.symm, fun a b ↦ ?_⟩
    exact congrArg Prod.fst (f.apply_symm_apply (a, b))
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

private theorem base (n : ℕ) : Splitting R Y 0 n := by
  let H : Type := SingularHomology R Y n
  let idH := LinearEquiv.refl R H
  let e : (H × H) ≃ₗ[R] H × H :=
    (LinearEquiv.prodComm R H H).trans (idH.skewProd idH (-LinearMap.id))
  let f := (euclSphereZeroHomeomorphBool.symm.prodCongr (Homeomorph.refl Y)).toHomotopyEquiv
  let ind := homotopyEquivSingularHomologyEquiv R f n
  refine ⟨(e.trans (boolProdSingularHomologyEquiv R Y n)).trans ind, fun a b ↦ ?_⟩
  change SingularHomology R Y n at b
  let z := boolProdSingularHomologyEquiv R Y n (b, a + -b)
  have hf : singularHomologyMap R f.toFun n ≫ singularHomologyMap R ContinuousMap.snd n =
      singularHomologyMap R ContinuousMap.snd n := by
    rw [← singularHomologyMap_comp]
    rfl
  change (singularHomologyMap R f.toFun n ≫ singularHomologyMap R ContinuousMap.snd n) z = a
  rw [hf]
  dsimp only [z]
  rw [singularHomologyMap_snd_boolProd_equiv]
  abel

/-- Mayer–Vietoris over the two punctured spheres gives the splitting, with the
first coordinate induced by projection onto the second factor. -/
theorem splitting [PathConnectedSpace Y] (k n : ℕ) : Splitting R Y k n := by
  induction k generalizing n with
  | zero => exact base R Y n
  | succ k ih =>
    cases n with
    | succ n => exact step R Y k n ih
    | zero =>
      have : PathConnectedSpace (EuclSphere (k + 1)) := euclSphere_pathConnected k
      let e := (pathConnectedSingularHomologyZeroEquiv R (X := Y)).trans
        (pathConnectedSingularHomologyZeroEquiv R (X := EuclSphere (k + 1) × Y)).symm
      let : Unique (Extra R Y (k + 1) 0) := inferInstanceAs (Unique PUnit.{1})
      refine ⟨LinearEquiv.prodUnique.trans e, fun a b ↦ ?_⟩
      apply (pathConnectedSingularHomologyZeroEquiv R).injective
      rw [pathConnectedSingularHomologyZeroEquiv_apply, singularHomologyZeroAug_naturality]
      exact LinearEquiv.apply_symm_apply (pathConnectedSingularHomologyZeroEquiv R) _

theorem torsionFree [PathConnectedSpace Y] [h : TorsionFreeHomologySpace Y] (k : ℕ) :
    TorsionFreeHomologySpace (EuclSphere k × Y) := by
  have he (n : ℕ) (x : Extra ℤ Y k n) (r : ℕ) (hr : r ≠ 0) (hz : r • x = 0) : x = 0 := by
    induction k generalizing n with
    | zero => exact h.out n x r hr hz
    | succ k ih =>
      cases n with
      | zero => exact @Subsingleton.elim PUnit.{1} _ _ _
      | succ n => exact ih n x hz
  refine ⟨fun n x r hr hz ↦ ?_⟩
  obtain ⟨f, _⟩ := splitting ℤ Y k n
  have hp : r • f.symm x = 0 := by rw [← map_nsmul, hz, map_zero]
  apply f.symm.injective
  rw [map_zero]
  exact Prod.ext (h.out n _ r hr (congrArg Prod.fst hp)) (he n _ r hr (congrArg Prod.snd hp))

end TopologyByExample.CWComplexes.SphereProd

