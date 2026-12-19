/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CWAcyclicProducts

/-!
# Rational acyclicity of products with `ℝP²` and with suspensions

* **Mayer–Vietoris.** A space covered by two open rationally acyclic sets whose intersection is
  rationally acyclic is rationally acyclic.
* **Products with the projective plane.** If `Y` is rationally acyclic, so is `ℝP² × Y`. Cover
  `ℝP²` by an open disc and an open Möbius band meeting in an annulus, and multiply by `Y`. The
  homology of a product with a circle splits, so the first rational homology of the band and of
  the annulus (times `Y`) is one-dimensional, and the inclusion of the annulus in the band induces
  multiplication by two on it, which is invertible over `ℚ`.
* **Products with a suspension.** If `Y` and `X × Y` are rationally acyclic, so is `ΣX × Y`: the
  two cones times `Y` are homotopy equivalent to `Y`, and they meet in a space homotopy
  equivalent to `X × Y`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory Function

namespace TopologyByExample.RationalProducts

open CWComplexes CWManifolds AcyclicProducts

/-! ### Mayer–Vietoris -/

/-- Two open rationally acyclic pieces with rationally acyclic intersection cover a rationally
acyclic space. -/
theorem rationallyAcyclic_of_cover {T : Type} [TopologicalSpace T] [PathConnectedSpace T]
    {U V : Set T} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hU : RationallyAcyclicSpace U) (hV : RationallyAcyclicSpace V)
    (hUV : RationallyAcyclicSpace (U ∩ V : Set T)) : RationallyAcyclicSpace T := by
  have := hUV.pathConnected
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have hs : Surjective (mayerVietorisOut ℚ U V n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    cases m with
    | zero => exact mvOut_one_surjective ℚ hu hv hc
    | succ m =>
      intro z
      have := hUV.vanish (m + 1) (by omega)
      exact (mayerVietoris_exact_right ℚ hu hv hc (m + 1) z).mp (Subsingleton.elim _ _)
  have := hU.vanish n hn
  have := hV.vanish n hn
  exact hs.subsingleton

/-! ### Linear algebra in dimension one -/

section OneDim

variable {A B C D : Type} [AddCommGroup A] [Module ℚ A] [AddCommGroup B] [Module ℚ B]
  [AddCommGroup C] [Module ℚ C] [AddCommGroup D] [Module ℚ D]

/-- A linear map between two spaces isomorphic to `ℚ` is injective iff it is surjective. -/
theorem injective_iff_surjective_of_equiv (eA : A ≃ₗ[ℚ] ℚ) (eB : B ≃ₗ[ℚ] ℚ) (f : A →ₗ[ℚ] B) :
    Injective f ↔ Surjective f := by
  have := eA.symm.finiteDimensional
  have := eB.symm.finiteDimensional
  exact LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (eA.finrank_eq.trans eB.finrank_eq.symm)

/-- If a composite `h ∘ g ∘ f` of linear maps between spaces isomorphic to `ℚ` is bijective,
then so is the middle map `g`. -/
theorem bijective_middle (eA : A ≃ₗ[ℚ] ℚ) (eB : B ≃ₗ[ℚ] ℚ) (eC : C ≃ₗ[ℚ] ℚ) (eD : D ≃ₗ[ℚ] ℚ)
    (f : A →ₗ[ℚ] B) (g : B →ₗ[ℚ] C) (h : C →ₗ[ℚ] D) (hb : Bijective (h ∘ g ∘ f)) :
    Bijective g := by
  have hf : Surjective f :=
    (injective_iff_surjective_of_equiv eA eB f).mp fun a b e ↦ hb.1 (by simp [e])
  have hh : Injective h := (injective_iff_surjective_of_equiv eC eD h).mpr fun d ↦ by
    obtain ⟨a, rfl⟩ := hb.2 d
    exact ⟨g (f a), rfl⟩
  refine ⟨fun x y e ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨a, rfl⟩ := hf x
    obtain ⟨b, rfl⟩ := hf y
    exact congrArg f (hb.1 (by simp [e]))
  · obtain ⟨a, ha⟩ := hb.2 (h z)
    exact ⟨f a, hh ha⟩

end OneDim

/-! ### Products with a circle -/

section Circle

variable (Y : Type) [TopologicalSpace Y] [RationallyAcyclicSpace Y]

/-- `H₁(S¹ × Y; ℚ) ≅ ℚ` for rationally acyclic `Y`. -/
def circleProdEquiv : SingularHomology ℚ (Circle × Y) 1 ≃ₗ[ℚ] ℚ :=
  have := RationallyAcyclicSpace.pathConnected (X := Y)
  have := RationallyAcyclicSpace.vanish (X := Y) 1 le_rfl
  (singularHomologyCircleProdSuccEquiv ℚ Y 0).trans
    ((LinearEquiv.ofBijective (LinearMap.snd ℚ _ _)
      ⟨fun _ _ e ↦ Prod.ext (Subsingleton.elim _ _) e, fun b ↦ ⟨(0, b), rfl⟩⟩).trans
      (pathConnectedSingularHomologyZeroEquiv ℚ))

/-- `H_n(S¹ × Y; ℚ) = 0` for `n ≥ 2` and rationally acyclic `Y`. -/
theorem circleProd_vanish (n : ℕ) (hn : 2 ≤ n) :
    Subsingleton (SingularHomology ℚ (Circle × Y) n) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have := RationallyAcyclicSpace.vanish (X := Y) (m + 2) (by omega)
  have := RationallyAcyclicSpace.vanish (X := Y) (m + 1) (by omega)
  exact (singularHomologyCircleProdSuccEquiv ℚ Y (m + 1)).toEquiv.subsingleton

end Circle

/-! ### Products with the real projective plane -/

section Projective

variable (Y : Type) [TopologicalSpace Y] [RationallyAcyclicSpace Y]

/-- **`ℝP² × Y` is rationally acyclic when `Y` is.** -/
theorem rp2_prod_rationallyAcyclic : RationallyAcyclicSpace (RealProjectivePlane × Y) := by
  have hY := (inferInstance : RationallyAcyclicSpace Y)
  have := hY.pathConnected
  have : PathConnectedSpace RealProjectivePlane :=
    realProjectivePlane_rationallyAcyclic.pathConnected
  have : ContractibleSpace (rp2OpenU : Set RealProjectivePlane) :=
    rp2OpenUHomeomorph.toHomotopyEquiv.contractibleSpace
  have : PathConnectedSpace (rp2OpenU ∩ rp2OpenV : Set RealProjectivePlane) :=
    have : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
    have : PathConnectedSpace Circle :=
      pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv
    pathConnectedSpace_of_homotopyEquiv rp2InterHomotopyEquivCircle
  let U : Set (RealProjectivePlane × Y) := rp2OpenU ×ˢ univ
  let V : Set (RealProjectivePlane × Y) := rp2OpenV ×ˢ univ
  have hu : IsOpen U := isOpen_rp2OpenU.prod isOpen_univ
  have hv : IsOpen V := isOpen_rp2OpenV.prod isOpen_univ
  have hc : U ∪ V = univ := prod_univ_cover rp2OpenU_union_rp2OpenV
  let eU : ContinuousMap.HomotopyEquiv U Y :=
    (prodSetUnivHomeomorph (B := Y) _).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv _ Y)
  let eV : ContinuousMap.HomotopyEquiv V (Circle × Y) :=
    (prodSetUnivHomeomorph (B := Y) _).toHomotopyEquiv.trans
      (homotopyEquivProdRight rp2OpenVHomotopyEquivCircle)
  let eI : ContinuousMap.HomotopyEquiv (U ∩ V : Set (RealProjectivePlane × Y)) (Circle × Y) :=
    (interProdHomeomorph (B := Y) _ _).toHomotopyEquiv.trans
      (homotopyEquivProdRight rp2InterHomotopyEquivCircle)
  have : PathConnectedSpace (U ∩ V : Set (RealProjectivePlane × Y)) :=
    (interProdHomeomorph (B := Y) _ _).symm.pathConnectedSpace
  have hUn : ∀ n, 1 ≤ n → Subsingleton (SingularHomology ℚ U n) := fun n hn ↦
    have := hY.vanish n hn
    (homotopyEquivSingularHomologyEquiv ℚ eU n).toEquiv.subsingleton
  have hVn : ∀ n, 2 ≤ n → Subsingleton (SingularHomology ℚ V n) := fun n hn ↦
    have := circleProd_vanish Y n hn
    (homotopyEquivSingularHomologyEquiv ℚ eV n).toEquiv.subsingleton
  have hIn : ∀ n, 2 ≤ n →
      Subsingleton (SingularHomology ℚ (U ∩ V : Set (RealProjectivePlane × Y)) n) := fun n hn ↦
    have := circleProd_vanish Y n hn
    (homotopyEquivSingularHomologyEquiv ℚ eI n).toEquiv.subsingleton
  -- the inclusion of the annulus in the band is bijective on `H₁`
  let y₀ : Y := Classical.arbitrary Y
  let s : C(Circle, (U ∩ V : Set (RealProjectivePlane × Y))) :=
    ⟨fun c ↦ ⟨((circleToRP2Inter c).val, y₀), ⟨(circleToRP2Inter c).property.1, trivial⟩,
      ⟨(circleToRP2Inter c).property.2, trivial⟩⟩, by fun_prop⟩
  let pV : C((V : Set (RealProjectivePlane × Y)), Circle) :=
    rp2OpenVToCircle.comp ⟨fun x ↦ ⟨x.val.1, x.property.1⟩, by fun_prop⟩
  have hcomp : (pV.comp (mvInclUVToV U V)).comp s = circleSq := by
    ext c
    exact congrArg (fun f : C(Circle, Circle) ↦ (f c : ℂ)) rp2_incl_comp_eq_circleSq
  let j := (singularHomologyMap ℚ (mvInclUVToV U V) 1).hom
  have hj : Bijective j := by
    refine bijective_middle (singularHomologyCircleEquiv ℚ).2.1
      ((homotopyEquivSingularHomologyEquiv ℚ eI 1).trans (circleProdEquiv Y))
      ((homotopyEquivSingularHomologyEquiv ℚ eV 1).trans (circleProdEquiv Y))
      (singularHomologyCircleEquiv ℚ).2.1 (singularHomologyMap ℚ s 1).hom j
      (singularHomologyMap ℚ pV 1).hom ?_
    have he : ∀ x, (singularHomologyMap ℚ pV 1).hom (j ((singularHomologyMap ℚ s 1).hom x)) =
        (2 : ℚ) • x := fun x ↦ by
      have h1 := singularHomologyMap_comp ℚ (pV.comp (mvInclUVToV U V)) s 1
      have h2 := singularHomologyMap_comp ℚ pV (mvInclUVToV U V) 1
      rw [hcomp, h2] at h1
      rw [← singularHomologyMap_circleSq_rat, h1]
      rfl
    refine ⟨fun a b e ↦ ?_, fun b ↦ ⟨(1 / 2 : ℚ) • b, ?_⟩⟩
    · have := (he a).symm.trans (e.trans (he b))
      exact smul_right_injective _ (two_ne_zero) this
    · change (singularHomologyMap ℚ pV 1).hom (j ((singularHomologyMap ℚ s 1).hom _)) = b
      rw [he, smul_smul]
      norm_num
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  match n, hn with
  | 1, _ =>
    have := hUn 1 le_rfl
    refine ⟨fun a b ↦ ?_⟩
    suffices h0 : ∀ z : SingularHomology ℚ (RealProjectivePlane × Y) 1, z = 0 by rw [h0 a, h0 b]
    intro z
    obtain ⟨⟨u, v⟩, huv⟩ := mvOut_one_surjective ℚ hu hv hc z
    obtain ⟨w, hw⟩ := hj.2 (-v)
    rw [← huv]
    apply (mayerVietoris_exact_mid ℚ hu hv hc 1 (u, v)).mpr
    refine ⟨w, Prod.ext (Subsingleton.elim _ _) ?_⟩
    change -j w = v
    rw [hw, neg_neg]
  | 2, _ =>
    have := hUn 2 (by omega)
    have := hVn 2 le_rfl
    refine ⟨fun a b ↦ ?_⟩
    suffices h0 : ∀ z : SingularHomology ℚ (RealProjectivePlane × Y) 2, z = 0 by rw [h0 a, h0 b]
    intro z
    set c := mayerVietorisBoundary ℚ hu hv hc 1 z
    have hin : mayerVietorisIn ℚ U V 1 c = 0 :=
      (mayerVietoris_exact_left ℚ hu hv hc 1 c).mpr ⟨z, rfl⟩
    have hc0 : c = 0 := by
      have h := congrArg Prod.snd hin
      rw [mayerVietorisIn_apply] at h
      exact hj.1 ((neg_eq_zero.mp h).trans (map_zero j).symm)
    obtain ⟨x, hx⟩ := (mayerVietoris_exact_right ℚ hu hv hc 1 z).mp hc0
    rw [← hx, Subsingleton.elim x 0, map_zero]
  | n + 3, _ =>
    have := hUn (n + 3) (by omega)
    have := hVn (n + 3) (by omega)
    have := hIn (n + 2) (by omega)
    have hs : Surjective (mayerVietorisOut ℚ U V (n + 3)) := fun z ↦
      (mayerVietoris_exact_right ℚ hu hv hc (n + 2) z).mp (Subsingleton.elim _ _)
    exact hs.subsingleton

end Projective

/-! ### Products with a suspension -/

section Suspension

variable (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X]
  [Nonempty X] [PathConnectedSpace X] [RationallyAcyclicSpace Y]

/-- **`ΣX × Y` is rationally acyclic when `Y` and `X × Y` are.** -/
theorem suspension_prod_rationallyAcyclic [RationallyAcyclicSpace (X × Y)] :
    RationallyAcyclicSpace (CWSuspension X × Y) := by
  have := RationallyAcyclicSpace.pathConnected (X := Y)
  have := CWSuspension.simplyConnected (X := X)
  let U : Set (CWSuspension X × Y) := CWSuspension.away 1 ×ˢ univ
  let V : Set (CWSuspension X × Y) := CWSuspension.away 0 ×ˢ univ
  have hu : IsOpen U := (CWSuspension.open_away 1).prod isOpen_univ
  have hv : IsOpen V := (CWSuspension.open_away 0).prod isOpen_univ
  have hc : U ∪ V = univ := prod_univ_cover CWSuspension.cover
  have := CWSuspension.lower_contractible (X := X)
  have := CWSuspension.upper_contractible (X := X)
  let eU : ContinuousMap.HomotopyEquiv U Y :=
    (prodSetUnivHomeomorph (B := Y) _).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv _ Y)
  let eV : ContinuousMap.HomotopyEquiv V Y :=
    (prodSetUnivHomeomorph (B := Y) _).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv _ Y)
  let eI : ContinuousMap.HomotopyEquiv (U ∩ V : Set (CWSuspension X × Y)) (X × Y) :=
    (interProdHomeomorph (B := Y) _ _).toHomotopyEquiv.trans
      (homotopyEquivProdRight CWSuspension.middleEquiv)
  exact rationallyAcyclic_of_cover hu hv hc
    ((rationallyAcyclicSpace_iff_of_homotopyEquiv eU).mpr inferInstance)
    ((rationallyAcyclicSpace_iff_of_homotopyEquiv eV).mpr inferInstance)
    ((rationallyAcyclicSpace_iff_of_homotopyEquiv eI).mpr inferInstance)

end Suspension

end TopologyByExample.RationalProducts
