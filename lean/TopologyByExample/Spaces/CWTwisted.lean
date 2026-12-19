/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTwistedCover
import TopologyByExample.Spaces.CWDihedralRational
import all TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.RationalProducts
import TopologyByExample.Theorems.CwManifoldClasses
import TopologyByExample.Theorems.CwManifoldCoefficients

/-!
# Torsion in the twisted sphere bundle

The simultaneous antipode is homotopic to the antipode on the sphere alone.
The latter has quotient the product of a circle and a projective plane, so
transfer shows that both involutions act as negation on rational homology
in degrees at least two. Thus the twisted quotient has zero rational homology
in those degrees. Its mod-two fundamental class forces integral torsion.

The argument clearing denominators adapts the proof of
`rationallyAcyclic_homology_torsion` in `CWManifoldBase` by Gemini (Google's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.CWComplexes.CoverTransfer

open CWDihedral (G flip_ne casesG)

/-- Transfer of the projection of a rational class in a double cover is the sum
of the class and its translate. In degrees with trivial base homology this is zero. -/
private theorem double_zero {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [MulAction G X] [ContinuousConstSMul G X] {r : X → Y} (hr : IsQuotientCoveringMap r G)
    (n : ℕ) [Subsingleton (SingularHomology ℚ Y n)] :
    𝟙 _ + singularHomologyMap ℚ (action (E := X) CWDihedral.flip) n = 0 := by
  let H := HomologicalComplex.homologyFunctor (ModuleCat ℚ) (ComplexShape.down ℕ) n
  have : Subsingleton (H.obj (concreteSingularChainComplex ℚ Y)) :=
    (singularHomologyIsoConcrete ℚ Y n).toLinearEquiv.symm.toEquiv.subsingleton
  have hz : H.map (concreteSingularChainMap ℚ (projection hr)) = 0 := by
    ext
    exact Subsingleton.elim _ _
  have e := congrArg H.map (project_transfer hr)
  have hu : (Finset.univ : Finset G) = {1, CWDihedral.flip} := by
    ext g
    simp [casesG g]
  have h1 : H.map (concreteSingularChainMap ℚ (action (E := X) (1 : G))) = 𝟙 _ :=
    action_homology _ (by
      rw [show action (E := X) (1 : G) = ContinuousMap.id X from
        ContinuousMap.ext fun _ ↦ one_smul G _]) n
  rw [H.map_comp, hz, Limits.zero_comp, H.map_sum, hu, Finset.sum_pair flip_ne.symm, h1] at e
  rw [← cancel_mono (singularHomologyIsoConcrete ℚ X n).hom, Preadditive.add_comp,
    Limits.zero_comp]
  have hnat := singularHomologyIsoConcrete_naturality ℚ (action (E := X) CWDihedral.flip) n
  change singularHomologyMap ℚ (action (E := X) CWDihedral.flip) n ≫ _ = _ at hnat
  rw [hnat, Category.id_comp]
  have h := congrArg ((singularHomologyIsoConcrete ℚ X n).hom ≫ ·) e.symm
  erw [Preadditive.comp_add, Category.comp_id, Limits.comp_zero] at h
  exact h

end TopologyByExample.CWComplexes.CoverTransfer

namespace TopologyByExample.CWTwisted

open CWComplexes CWManifolds Topology
open CWDihedral (S G R antipode continuous_antipode)
open scoped unitInterval HSpaces

private def a : C(E, E) := ⟨vertical, continuous_vertical⟩
private def d : C(E, E) := ⟨twist, continuous_twist⟩

private theorem vertical_zero (n : ℕ) (hn : 2 ≤ n) :
    𝟙 _ + singularHomologyMap ℚ a n = 0 := by
  let : MulAction G S := antipodalAction 2
  have : ContinuousConstSMul G S := isQuotientCoveringMap_ofSphere.toContinuousConstSMul
  have : IsCancelSMul G S := isQuotientCoveringMap_ofSphere.isCancelSMul
  let : MulAction G E :=
    { smul := fun g e ↦ (e.1, g • e.2)
      one_smul := fun e ↦ Prod.ext rfl (one_smul G e.2)
      mul_smul := fun g h e ↦ Prod.ext rfl (mul_smul g h e.2) }
  have : ContinuousConstSMul G E := ⟨fun g ↦ continuous_fst.prodMk (continuous_snd.const_smul g)⟩
  have : IsCancelSMul G E := by
    apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
    intro g e h
    exact IsCancelSMul.eq_one_of_smul (show g • e.2 = e.2 from congrArg Prod.snd h)
  have : ProperlyDiscontinuousSMul G E := ⟨fun _ _ ↦ Set.toFinite _⟩
  let r : E → Circle × R := fun e ↦ (e.1, RealProjectivePlane.ofSphere e.2)
  have hq : IsQuotientMap r :=
    (IsOpenQuotientMap.id.prodMap isQuotientCoveringMap_ofSphere.isOpenQuotientMap).isQuotientMap
  have hr : IsQuotientCoveringMap r G := by
    apply hq.isQuotientCoveringMap_of_properlyDiscontinuousSMul
    intro u v
    simp only [r, Prod.mk.injEq, isQuotientCoveringMap_ofSphere.apply_eq_iff_mem_orbit]
    constructor
    · rintro ⟨h, g, hg⟩
      exact ⟨g, Prod.ext h.symm hg⟩
    · rintro ⟨g, rfl⟩
      exact ⟨rfl, g, rfl⟩
  have := realProjectivePlane_rationallyAcyclic
  have := RationalProducts.circleProd_vanish R n hn
  exact CoverTransfer.double_zero hr n

private theorem circlePathConnected : PathConnectedSpace Circle := by
  have : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0
  exact pathConnectedSpace_of_homotopyEquiv circleHomeomorphEuclSphereOne.toHomotopyEquiv

private theorem twist_homotopic : d.Homotopic a := by
  have := circlePathConnected
  let γ := PathConnectedSpace.somePath (-1 : Circle) 1
  refine ⟨{
    toFun := fun p ↦ (γ p.1 * p.2.1, antipode p.2.2)
    continuous_toFun := ((γ.continuous.comp continuous_fst).mul continuous_snd.fst).prodMk
      (continuous_antipode.comp continuous_snd.snd)
    map_zero_left := fun e ↦ Prod.ext ?_ rfl
    map_one_left := fun e ↦ Prod.ext ?_ rfl }⟩
  · change γ 0 * e.1 = -e.1
    rw [γ.source]
    apply Subtype.ext
    simp
  · change γ 1 * e.1 = e.1
    rw [γ.target, one_mul]

private theorem twist_zero (n : ℕ) (hn : 2 ≤ n) :
    𝟙 _ + singularHomologyMap ℚ d n = 0 := by
  rw [singularHomologyMap_congr_homotopic ℚ twist_homotopic]
  exact vertical_zero n hn

private theorem two_cancel {X Y : ModuleCat ℚ} {f : X ⟶ Y} (h : f + f = 0) : f = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  have he : f x + f x = 0 := congrArg (fun g : X ⟶ Y ↦ g x) h
  apply smul_right_injective _ (two_ne_zero : (2 : ℚ) ≠ 0)
  change (2 : ℚ) • f x = (2 : ℚ) • (0 : Y)
  rw [two_smul, smul_zero, he]

private theorem deck (e : E) : q (d e) = q e := (q_eq _ _).mpr (Or.inr rfl)

/-- The covering projection is surjective on rational homology, and kills
the image of the identity minus the deck transformation. -/
theorem rational_vanish (n : ℕ) (hn : 2 ≤ n) :
    Subsingleton (SingularHomology ℚ B n) := by
  let f : C(E, B) := ⟨q, continuous_q⟩
  apply CoverTransfer.subsingleton_of_zero cover n
  apply two_cancel
  have h := congrArg (· ≫ singularHomologyMap ℚ f n) (twist_zero n hn)
  rw [Preadditive.add_comp, Category.id_comp, ← singularHomologyMap_comp,
    show f.comp d = f from ContinuousMap.ext deck, Limits.zero_comp] at h
  exact h

/-- The deck involution of a path-connected cover of an H-space is homotopic
to the identity. Here it acts as negation on a nonzero rational vector space. -/
theorem not_hSpace : ¬AdmitsHSpaceStructure B := by
  have := circlePathConnected
  have := sphere_simplyConnected
  intro h
  obtain ⟨hB⟩ := h.out
  obtain ⟨e, he⟩ := cover.surjective HSpace.e
  have hh := hSpace_deck_homotopic cover.isCoveringMap e he d deck
  have hzero := twist_zero 2 le_rfl
  rw [singularHomologyMap_congr_homotopic ℚ hh, singularHomologyMap_id] at hzero
  have hId := two_cancel hzero
  have : Subsingleton (SingularHomology ℚ E 2) := by
    refine ⟨fun x y ↦ ?_⟩
    have hz (t : SingularHomology ℚ E 2) : t = 0 := congrArg
      (fun g : SingularHomology ℚ E 2 ⟶ SingularHomology ℚ E 2 ↦ g t) hId
    exact (hz x).trans (hz y).symm
  have := (singularHomologyCircleProdSuccEquiv ℚ S 1).symm.toEquiv.subsingleton
  have : Subsingleton (SingularHomology ℚ S 2) :=
    Function.Injective.subsingleton (f := fun x ↦ (x, (0 : SingularHomology ℚ S 1)))
      (fun _ _ h ↦ congrArg Prod.fst h)
  have : Subsingleton ℚ := (singularHomologySphereEquiv ℚ).2.2.1.symm.toEquiv.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℚ) 1)

private theorem integral_vanish (h : TorsionFreeHomologySpace B) (m : ℕ) (hm : 1 ≤ m) :
    Subsingleton (SingularHomology ℤ B (m + 1)) := by
  have := rational_vanish (m + 1) (by omega)
  have := (singularHomologySuccEquivConcrete ℚ B m).symm.toEquiv.subsingleton
  let e := singularHomologySuccEquivConcrete ℤ B m
  suffices hz : ∀ a : SingularHomology ℤ B (m + 1), a = 0 from
    ⟨fun x y ↦ (hz x).trans (hz y).symm⟩
  intro a
  obtain ⟨⟨z, hz⟩, ha⟩ := Submodule.Quotient.mk_surjective _ (e a)
  have hc : concreteBoundary ℚ B m (castChainIntToRat (m + 1) z) = 0 := by
    rw [concreteBoundary_castChainIntToRat, LinearMap.mem_ker.mp hz, map_zero]
  have hb : (Submodule.Quotient.mk ⟨castChainIntToRat (m + 1) z, hc⟩ :
      ConcreteHSucc ℚ B m) = Submodule.Quotient.mk 0 := Subsingleton.elim _ _
  rw [concreteHSucc_mk_eq_iff, Submodule.coe_zero, sub_zero] at hb
  obtain ⟨k, hk, hkz⟩ := exists_pos_nsmul_mem_range_boundary_of_rat m z hb
  apply h.out _ a k hk
  apply e.injective
  rw [map_nsmul, map_zero, ← ha, ← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_zero,
    concreteHSucc_mk_eq_iff, Submodule.coe_zero, sub_zero]
  exact hkz

/-- If integral homology were torsion-free, it would vanish in degrees two
and three. This contradicts the mod-two fundamental class. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace B := by
  intro h
  have := compact
  have := t2
  have := pathConnected
  have := integral_vanish h 1 le_rfl
  have := integral_vanish h 2 (by decide)
  have := mod_vanish_of_integral_vanish (X := B) 2 1 (by decide)
  have := LocalModels.Fundamental.modTwo_top (n := 2) (by decide) chart
  exact not_nontrivial (SingularHomology (ZMod 2) B 3) this

end TopologyByExample.CWTwisted
