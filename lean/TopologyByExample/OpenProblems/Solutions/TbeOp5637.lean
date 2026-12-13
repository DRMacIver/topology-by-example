/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
import TopologyByExample.OpenProblems.Solutions.RationalInterpolation
import TopologyByExample.Spaces.IrrationalCoordinatePlane
import Mathlib.Tactic.Linarith

/-!
# Interchanging two points of the plane with rational pairs removed

A rational linear shear gives the two points distinct irrational first coordinates.
Two more shears, each preserving the rational grid, take them to opposite points on
the vertical axis. Conjugating central reflection interchanges the original points.

OpenAI Codex (GPT-6) wrote this formalization under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.IrrationalPlaneSymmetry

private def bad (p : ℝ × ℝ) : Set ℚ := {k | ¬ Irrational (p.1 + (k : ℝ) * p.2)}

private theorem bad_finite (p : IrrationalCoordinatePlane) : (bad p).Finite := by
  apply Set.Subsingleton.finite
  intro k hk l hl
  by_contra hkl
  obtain ⟨s, hs⟩ := exists_rat_of_not_irrational hk
  obtain ⟨t, ht⟩ := exists_rat_of_not_irrational hl
  have hne : (k : ℝ) - l ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hkl)
  let b := (s - t) / (k - l)
  have hb : p.val.2 = (b : ℝ) := by
    dsimp [b]
    push_cast
    apply (eq_div_iff hne).mpr
    linarith
  have ha : p.val.1 = ((s - k * b : ℚ) : ℝ) := by
    push_cast
    rw [← hb]
    linarith
  rcases p.property with hx | hy
  · exact hx ⟨_,ha.symm⟩
  · exact hy ⟨_,hb.symm⟩

private theorem choose_slope (p q : IrrationalCoordinatePlane) (hne : p ≠ q) :
    ∃ k : ℚ, Irrational (p.val.1 + k * p.val.2) ∧ Irrational (q.val.1 + k * q.val.2) ∧
      p.val.1 + k * p.val.2 ≠ q.val.1 + k * q.val.2 := by
  let ties : Set ℚ := {k | p.val.1 + k * p.val.2 = q.val.1 + k * q.val.2}
  have ht : ties.Subsingleton := by
    intro k hk l hl
    by_contra hkl
    change p.val.1 + k * p.val.2 = q.val.1 + k * q.val.2 at hk
    change p.val.1 + l * p.val.2 = q.val.1 + l * q.val.2 at hl
    have prod : ((k:ℝ)-l)*(p.val.2-q.val.2) = 0 := by linarith
    have hb := sub_eq_zero.mp ((mul_eq_zero.mp prod).resolve_left
      (sub_ne_zero.mpr (by exact_mod_cast hkl)))
    exact hne (Subtype.ext (Prod.ext (by rw [hb] at hk; linarith) hb))
  obtain ⟨k,hk⟩ := (((bad_finite p).union (bad_finite q)).union ht.finite).exists_notMem
  exact ⟨k,not_not.mp (fun h ↦ hk (.inl (.inl h))),
    not_not.mp (fun h ↦ hk (.inl (.inr h))),fun h ↦ hk (.inr h)⟩

private noncomputable def horizontal (f : ℝ → ℝ) (hf : Continuous f)
    (hr : ∀ q : ℚ, ∃ r : ℚ, f q = r) :
    IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane := by
  let H : ℝ × ℝ ≃ₜ ℝ × ℝ :=
    { toFun := fun p ↦ (p.1 + f p.2, p.2)
      invFun := fun p ↦ (p.1 - f p.2, p.2)
      left_inv := fun _ ↦ by simp
      right_inv := fun _ ↦ by simp
      continuous_toFun := (continuous_fst.add (hf.comp continuous_snd)).prodMk continuous_snd
      continuous_invFun := (continuous_fst.sub (hf.comp continuous_snd)).prodMk continuous_snd }
  apply H.subtype
  rintro ⟨x, y⟩
  change (Irrational x ∨ Irrational y) ↔ (Irrational (x + f y) ∨ Irrational y)
  by_cases hy : Irrational y
  · simp [hy]
  obtain ⟨q,rfl⟩ := exists_rat_of_not_irrational hy
  obtain ⟨r,hr⟩ := hr q
  simp [hr]

private noncomputable def swapAxes : IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane :=
  (Homeomorph.prodComm ℝ ℝ).subtype fun _ ↦ or_comm

private noncomputable def reflect : IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane :=
  ((Homeomorph.neg ℝ).prodCongr (Homeomorph.neg ℝ)).subtype
    fun p ↦ by change _ ↔ Irrational (-p.1) ∨ Irrational (-p.2); simp [irrationalCoordinateSet]

private theorem swap_distinct
    (p q : IrrationalCoordinatePlane) (hpq : p ≠ q) :
    ∃ h : IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane, h p = q ∧ h q = p := by
  obtain ⟨k, hp, hq, hne⟩ := choose_slope p q hpq
  let h₀ := horizontal (fun y ↦ (k : ℝ) * y) (continuous_const.mul continuous_id)
    (fun t ↦ ⟨k*t, (Rat.cast_mul ..).symm⟩)
  let a := (h₀ p).val.1
  let b := (h₀ q).val.1
  let c := Real.sqrt 2
  have hc : Irrational c := irrational_sqrt_two
  have hnc : c ≠ -c := by dsimp [c]; have := Real.sqrt_pos.mpr (by norm_num : (0:ℝ)<2); linarith
  obtain ⟨f,hf,hr,fa,fb⟩ := RationalInterpolation.exists_pair hp hq hne (c-p.val.2) (-c-q.val.2)
  change f a = _ at fa
  change f b = _ at fb
  obtain ⟨g,hg,hs,gc,gn⟩ := RationalInterpolation.exists_pair hc hc.neg hnc (-a) (-b)
  let H := ((h₀.trans swapAxes).trans (horizontal f hf hr)).trans
    (swapAxes.trans (horizontal g hg hs))
  have hHp : (H p).val = (0,c) := by
    change (a + g (p.val.2 + f a),p.val.2 + f a) = _
    rw [fa,add_sub_cancel, gc,add_neg_cancel]
  have hHq : (H q).val = (0,-c) := by
    change (b + g (q.val.2 + f b),q.val.2 + f b) = _
    rw [fb,add_sub_cancel, gn,add_neg_cancel]
  refine ⟨(H.trans reflect).trans H.symm, ?_, ?_⟩
  · apply H.injective
    simp only [Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
    apply Subtype.ext
    change (-((H p).val.1),-((H p).val.2)) = (H q).val
    simp [hHp,hHq]
  · apply H.injective
    simp only [Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
    apply Subtype.ext
    change (-((H q).val.1),-((H q).val.2)) = (H p).val
    simp [hHp,hHq]

/-- Any two points of the plane outside the rational grid can be interchanged. -/
theorem bihomogeneous : FrontierMined.PartialMatchIrrationalCoordinatePlaneHasBihomogeneous := by
  constructor
  intro p q
  by_cases heq : p = q
  · subst q
    exact ⟨Homeomorph.refl _, rfl, rfl⟩
  exact swap_distinct p q heq

/-- The homeomorphism group acts transitively on the complement of the rational grid. -/
theorem homogeneous : FrontierMined.PartialMatchIrrationalCoordinatePlaneHasHomogeneous := by
  have : BihomogeneousSpace IrrationalCoordinatePlane := bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

end TopologyByExample.OpenProblems.Solutions.IrrationalPlaneSymmetry
