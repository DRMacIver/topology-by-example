/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableWedgeRealProjectivePlanes
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Theorems.CWAspherical

/-!
# Countable CW wedge of Moore spaces `M(ℤ/2, 2)`

The unreduced suspension `SuspendedPlane` of the real projective plane is a model of the Moore
space `M(ℤ/2, 2) = S² ∪_2 e³`. We form its countable CW wedge `CountableWedgeMooreZ2` at the
bottom pole and establish that it is simply connected (hence has trivial first homology) and
rationally acyclic, yet neither aspherical nor of finitely generated total homology.

## Main results

* `TopologyByExample.CountableWedgeMooreZ2.nonempty`
* `TopologyByExample.CountableWedgeMooreZ2.simplyConnectedSpace`
* `TopologyByExample.CountableWedgeMooreZ2.rationallyAcyclicSpace`
* `TopologyByExample.CountableWedgeMooreZ2.not_asphericalSpace`
* `TopologyByExample.CountableWedgeMooreZ2.not_finitelyGeneratedHomologySpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- The bottom pole of the Moore space `M(ℤ/2, 2) = Σ ℝP²`. -/
def mooreZ2Basepoint : SuspendedPlane :=
  CWSuspension.q (rp2Basepoint, 0)

/-- The countable CW wedge of Moore spaces `⋁_{n ∈ ℕ} M(ℤ/2, 2)`. -/
abbrev CountableWedgeMooreZ2 : Type :=
  CountableWedge SuspendedPlane mooreZ2Basepoint

namespace CountableWedgeMooreZ2

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  SuspendedPlane.compact SuspendedPlane.cwComplexSpace SuspendedPlane.simply
  SuspendedPlane.rational

local instance : PathConnectedSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_rationallyAcyclic.pathConnected

local instance : T2Space SuspendedPlane := inferInstance

lemma unitMulNeOne (s t : I) (h : t ≠ 1) : s * t ≠ 1 := by
  intro he
  exact h (le_antisymm t.prop.2 (he ▸ unitInterval.mul_le_right (x := s) (y := t)))

/-- Strong deformation retraction of the lower cone `away 1` of `SuspendedPlane` onto the bottom
pole `mooreZ2Basepoint`. -/
def goodBasepointMooreZ2 : CountableWedge.GoodBasepoint SuspendedPlane mooreZ2Basepoint where
  nbhd := CWSuspension.away 1
  isOpen := CWSuspension.open_away 1
  mem := zero_ne_one
  homotopy := fun p ↦
    ⟨CWSuspension.q (CWSuspension.base p.2.val, unitInterval.symm p.1 * CWSuspension.ht p.2.val),
      unitMulNeOne _ _ p.2.property⟩
  continuous_homotopy := by
    let F : I × (CWSuspension.away (X := RealProjectivePlane) 1) →
        (CWSuspension.away (X := RealProjectivePlane) 1) :=
      fun p ↦
        ⟨CWSuspension.q (CWSuspension.base p.2.val,
          unitInterval.symm p.1 * CWSuspension.ht p.2.val),
          unitMulNeOne _ _ p.2.property⟩
    have hq_open : IsQuotientMap
        (fun p : (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
          (⟨CWSuspension.q p.val, p.property⟩ :
            CWSuspension.away (X := RealProjectivePlane) 1)) :=
      CWSuspension.quotient.restrictPreimage_isOpen (CWSuspension.open_away 1)
    have hF_lift : Continuous (fun p :
        I × (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
        F (p.1, ⟨CWSuspension.q p.2.val, p.2.property⟩)) := by
      have heq : (fun p :
          I × (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
          F (p.1, ⟨CWSuspension.q p.2.val, p.2.property⟩)) =
          fun p ↦ ⟨CWSuspension.q (p.2.val.1, unitInterval.symm p.1 * p.2.val.2),
            unitMulNeOne _ _ p.2.property⟩ := by
        funext ⟨t, ⟨⟨x, s⟩, hs⟩⟩
        apply Subtype.ext
        change CWSuspension.q (CWSuspension.base (CWSuspension.q (x, s)),
          unitInterval.symm t * s) = CWSuspension.q (x, unitInterval.symm t * s)
        by_cases hs0 : s = 0
        · subst hs0
          simp only [mul_zero]
          exact CWSuspension.bottom _ _
        · rw [CWSuspension.base_q hs0 hs]
      rw [heq]
      refine Continuous.subtype_mk ?_ _
      exact CWSuspension.continuous_q.comp
        ((continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)).prodMk
          ((unitInterval.continuous_symm.comp continuous_fst).mul
            (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))
    -- Descend along the quotient map `q` using compactness of `I`
    have hcurry : ∀ z : CWSuspension.away (X := RealProjectivePlane) 1,
        Continuous (fun t : I ↦ F (t, z)) := by
      intro z
      obtain ⟨p, hp⟩ := hq_open.surjective z
      rw [← hp]
      exact hF_lift.comp (continuous_id.prodMk continuous_const)
    let g : CWSuspension.away (X := RealProjectivePlane) 1 →
        C(I, CWSuspension.away (X := RealProjectivePlane) 1) :=
      fun z ↦ ⟨fun t ↦ F (t, z), hcurry z⟩
    have hg : Continuous g := by
      rw [hq_open.continuous_iff]
      refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
      exact hF_lift.comp continuous_swap
    exact (ContinuousMap.continuous_uncurry_of_continuous
      (ContinuousMap.mk g hg)).comp continuous_swap
  map_zero := fun ⟨z, hz⟩ ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base z, unitInterval.symm 0 * CWSuspension.ht z) = z
    simp only [unitInterval.symm_zero, one_mul]
    exact CWSuspension.base_spec z
  map_one := fun ⟨z, hz⟩ ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base z, unitInterval.symm 1 * CWSuspension.ht z) =
      mooreZ2Basepoint
    simp only [unitInterval.symm_one, zero_mul]
    exact CWSuspension.bottom _ _
  fixes_base := fun t ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base mooreZ2Basepoint,
      unitInterval.symm t * CWSuspension.ht mooreZ2Basepoint) = mooreZ2Basepoint
    change CWSuspension.q (CWSuspension.base mooreZ2Basepoint, unitInterval.symm t * 0) =
      mooreZ2Basepoint
    simp only [mul_zero]
    exact CWSuspension.bottom _ _

theorem nonempty : Nonempty CountableWedgeMooreZ2 := inferInstance

theorem simplyConnectedSpace : SimplyConnectedSpace CountableWedgeMooreZ2 :=
  CountableWedge.simplyConnectedSpace goodBasepointMooreZ2

theorem rationallyAcyclicSpace : RationallyAcyclicSpace CountableWedgeMooreZ2 :=
  CountableWedge.rationallyAcyclicSpace goodBasepointMooreZ2

/-- The suspension `M(ℤ/2, 2) = Σ ℝP²` is not aspherical. -/
private theorem suspendedPlane_not_aspherical : ¬ AsphericalSpace SuspendedPlane := by
  intro hasph
  have : ContractibleSpace SuspendedPlane :=
    CWComplexes.cw_simplyConnected_aspherical_contractible
  have : TorsionFreeHomologySpace SuspendedPlane := by
    refine ⟨fun n x k hk hkx ↦ ?_⟩
    cases n with
    | zero =>
      let e : SingularHomology ℤ SuspendedPlane 0 ≃ₗ[ℤ] ℤ :=
        pathConnectedSingularHomologyZeroEquiv ℤ
      have hs := congrArg e hkx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
      apply e.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
    | succ m =>
      have : Subsingleton (SingularHomology ℤ SuspendedPlane (m + 1)) :=
        contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
      exact Subsingleton.elim x 0
  exact SuspendedPlane.torsion this

theorem not_asphericalSpace : ¬ AsphericalSpace CountableWedgeMooreZ2 :=
  CountableWedge.not_asphericalSpace suspendedPlane_not_aspherical

theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace CountableWedgeMooreZ2 := by
  have hnt : ∃ m : ℕ, Nontrivial (SingularHomology ℤ SuspendedPlane (m + 1)) := by
    by_contra h
    push Not at h
    apply SuspendedPlane.torsion
    refine ⟨fun n x k hk hkx ↦ ?_⟩
    cases n with
    | zero =>
      let e : SingularHomology ℤ SuspendedPlane 0 ≃ₗ[ℤ] ℤ :=
        pathConnectedSingularHomologyZeroEquiv ℤ
      have hs := congrArg e hkx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
      apply e.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
    | succ m =>
      have : Subsingleton (SingularHomology ℤ SuspendedPlane (m + 1)) := h m
      exact Subsingleton.elim x 0
  obtain ⟨m, hm⟩ := hnt
  exact CountableWedge.not_finitelyGeneratedHomologySpace hm

end CountableWedgeMooreZ2

end TopologyByExample
