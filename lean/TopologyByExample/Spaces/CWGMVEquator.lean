/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGBundleBase
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Normed.Module.Ball.RadialEquiv
public import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# The equator in the twice punctured sphere

Stereographic projection from the pole sends its antipode to the origin
and the equator to the sphere of radius two. In polar coordinates the
equator inclusion is therefore the section at constant radius two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open Set Metric CWGBundle
open scoped RealInnerProductSpace

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem punctured (p : S E) : ContractibleSpace (↥({p}ᶜ : Set (S E))) :=
  ((stereographic (norm_eq_of_mem_sphere p)).toHomeomorphSourceTarget.trans
    (Homeomorph.Set.univ _)).contractibleSpace

/-- Include the section at a constant positive radius. -/
def atTwo (X : Type) [TopologicalSpace X] :
    ContinuousMap.HomotopyEquiv X (X × Ioi (0 : ℝ)) where
  toFun := ⟨fun x ↦ (x, ⟨2, by norm_num⟩), continuous_id.prodMk continuous_const⟩
  invFun := ContinuousMap.fst
  left_inv := .refl _
  right_inv := by
    have h : ContinuousMap.Homotopic (ContinuousMap.id (Ioi (0 : ℝ)))
        (ContinuousMap.const _ ⟨2, by norm_num⟩) := by
      refine ⟨⟨⟨fun p ↦ ⟨p.1.val • (2 : ℝ) + (1 - p.1.val) • p.2.val, ?_⟩,
        ?_⟩, fun _ ↦ by simp, fun _ ↦ by simp⟩⟩
      · exact convex_Ioi (𝕜 := ℝ) 0 (by norm_num) p.2.property p.1.property.1
          (sub_nonneg.mpr p.1.property.2) (add_sub_cancel _ _)
      · fun_prop
    exact (ContinuousMap.Homotopic.refl (ContinuousMap.fst : C(X × Ioi (0 : ℝ), X))).prodMk
      (h.symm.comp (.refl ContinuousMap.snd))

variable {G : Type} [Group G] [TopologicalSpace G] [MulAction G (S E)] (d : Data G E)

theorem cover : d.U ∪ d.V = univ := by
  apply eq_univ_of_forall
  intro x
  by_cases h : x = d.pole
  · exact Or.inl (h ▸ ne_neg_of_mem_unit_sphere ℝ d.pole)
  · exact Or.inr h

/-- Stereographic projection with both poles removed. -/
def stereo : ↥(d.U ∩ d.V) ≃ₜ ↥({0}ᶜ : Set d.Perp) := by
  let e := stereographic (norm_eq_of_mem_sphere d.pole)
  have h : e (-d.pole) = 0 := stereographic_apply_neg d.pole
  refine e.homeomorphOfImageSubsetSource inter_subset_right ?_
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩ he
    exact hx.1 (e.injOn hx.2 (ne_neg_of_mem_unit_sphere ℝ d.pole).symm
      (Eq.trans he h.symm))
  · intro hy
    have hs := e.map_target (show y ∈ e.target from trivial)
    have he := e.right_inv (show y ∈ e.target from trivial)
    refine ⟨e.symm y, ⟨?_, hs⟩, he⟩
    intro hx
    exact hy (he.symm.trans ((congrArg e hx).trans h))

/-- Adjoining an equatorial point to the overlap gives a homotopy equivalence. -/
def equatorEquiv : ContinuousMap.HomotopyEquiv d.Equator ↥(d.U ∩ d.V) :=
  (atTwo _).trans (((stereo d).trans (homeomorphUnitSphereProd d.Perp)).symm.toHomotopyEquiv)

theorem equatorEquiv_apply (x : d.Equator) :
    ((equatorEquiv d).toFun x).val = d.equator x := by
  let y : ↥(d.U ∩ d.V) := ⟨d.equator x, d.equator_ne_neg x, d.equator_ne x⟩
  suffices h : (equatorEquiv d).toFun x = y from congrArg Subtype.val h
  apply (stereo d).injective
  change (stereo d) ((stereo d).symm ((homeomorphUnitSphereProd d.Perp).symm
    (x, ⟨2, by norm_num⟩))) = _
  rw [Homeomorph.apply_symm_apply]
  apply Subtype.ext
  change (2 : ℝ) • x.val = stereographic (norm_eq_of_mem_sphere d.pole) (d.equator x)
  rw [stereographic_apply, d.equator_inner, sub_zero, div_one]
  exact congrArg ((2 : ℝ) • ·)
    (Submodule.orthogonalProjectionOnto_mem_subspace_eq_self x.val).symm

end TopologyByExample.CWGMV
