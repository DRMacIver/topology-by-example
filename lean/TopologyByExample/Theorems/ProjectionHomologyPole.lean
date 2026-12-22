/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle001

/-!
# A cylinder retraction at the bottom of a suspension

For a point at height `h` in the suspension and time `t`, decrease the height
by `t (1 - h)` and decrease the time by `2h`, clipping both at zero. At least
one coordinate then vanishes. The map fixes both the bottom of the cylinder
and the cylinder on the chosen pole. The same formula contracts the open
lower half of the suspension to its pole.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection

/-- The data used to move an attachment point while deforming the attached space. -/
structure CylinderRetraction {X : Type} [TopologicalSpace X] (b : X) where
  /-- A retraction onto the union of the two faces. -/
  map : C(I × X, I × X)
  /-- At least one coordinate has reached its basepoint. -/
  image : ∀ p, (map p).1 = 0 ∨ (map p).2 = b
  /-- Initial positions stay unchanged. -/
  start : ∀ x, map (0, x) = (0, x)
  /-- The basepoint moves for the full time. -/
  fixed : ∀ t, map (t, b) = (t, b)

namespace Pole

open CWSuspension

private def lower (t h : I) : I :=
  ⟨max 0 ((h : ℝ) - t * (1 - h)), le_max_left _ _,
    max_le zero_le_one ((sub_le_self _ (mul_nonneg t.property.1
      (sub_nonneg.mpr h.property.2))).trans h.property.2)⟩

private theorem lower_zero (t : I) : lower t 0 = 0 := by
  apply Subtype.ext
  change max 0 ((0 : ℝ) - t * (1 - 0)) = 0
  rw [max_eq_left (by linarith [t.property.1])]

private theorem lower_one (t : I) : lower t 1 = 1 := by
  apply Subtype.ext
  change max 0 ((1 : ℝ) - t * (1 - 1)) = 1
  simp

private theorem lower_start (h : I) : lower 0 h = h := by
  apply Subtype.ext
  change max 0 ((h : ℝ) - 0 * (1 - h)) = h
  simp [max_eq_right h.property.1]

variable {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B]

private def slide (t : I) (z : CWSuspension B) : CWSuspension B :=
  q (base z, lower t (ht z))

private theorem slide_q (t : I) (x : B) (h : I) : slide t (q (x, h)) = q (x, lower t h) := by
  unfold slide
  rw [ht_q]
  by_cases h0 : h = 0
  · subst h
    rw [lower_zero]
    exact bottom _ _
  by_cases h1 : h = 1
  · subst h
    rw [lower_one]
    exact top _ _
  rw [base_q h0 h1]

private theorem continuous_slide : Continuous (fun p : I × CWSuspension B ↦ slide p.1 p.2) := by
  apply CWSuspension.quotient.continuous_lift_prod_right
  change Continuous (fun p : I × (B × I) ↦ slide p.1 (q (p.2.1, p.2.2)))
  simp only [slide_q]
  unfold lower
  fun_prop

omit [CompactSpace B] [T2Space B] in
private theorem slide_start (z : CWSuspension B) : slide 0 z = z := by
  rw [slide, lower_start, base_spec]

private theorem slide_bottom (t : I) (x : B) : slide t (q (x, 0)) = q (x, 0) := by
  rw [slide_q, lower_zero]

private def elapsed (t h : I) : I :=
  ⟨max 0 ((t : ℝ) - 2 * h), le_max_left _ _, max_le zero_le_one
    ((sub_le_self _ (mul_nonneg (by norm_num) h.property.1)).trans t.property.2)⟩

/-- A cylinder retraction at the bottom pole, independent of the choice of representative. -/
def retraction (x : B) : CylinderRetraction (q (x, 0)) where
  map := ⟨fun p ↦ (elapsed p.1 (ht p.2), slide p.1 p.2), by
    refine Continuous.prodMk ?_ continuous_slide
    unfold elapsed
    fun_prop⟩
  image := by
    rintro ⟨t, z⟩
    change elapsed t (ht z) = 0 ∨ slide t z = q (x, 0)
    by_cases h : (t : ℝ) ≤ 2 * ht z
    · exact Or.inl (Subtype.ext (max_eq_left (sub_nonpos.mpr h)))
    have hh : lower t (ht z) = 0 := by
      apply Subtype.ext
      change max 0 ((ht z : ℝ) - t * (1 - ht z)) = 0
      exact max_eq_left (by nlinarith [t.property.2, (ht z).property.1])
    right
    rw [slide, hh]
    exact bottom _ _
  start := by
    intro z
    refine Prod.ext (Subtype.ext ?_) (slide_start z)
    change max 0 ((0 : ℝ) - 2 * ht z) = 0
    exact max_eq_left (by linarith [(ht z).property.1])
  fixed := by
    intro t
    refine Prod.ext (Subtype.ext ?_) (slide_bottom t x)
    change max 0 ((t : ℝ) - 2 * 0) = t
    simp [max_eq_right t.property.1]

/-- The lower half of the suspension contracts to the bottom pole while fixing it. -/
def goodBasepoint (x : B) : CountableWedge.GoodBasepoint (CWSuspension B) (q (x, 0)) where
  nbhd := {z | (ht z : ℝ) < 1 / 2}
  isOpen := isOpen_lt (continuous_subtypeVal.comp continuous_ht) continuous_const
  mem := by change (0 : ℝ) < 1 / 2; norm_num
  homotopy := fun p ↦ ⟨slide p.1 p.2.val, by
    change (lower p.1 (ht p.2.val) : ℝ) < 1 / 2
    exact max_lt (by norm_num) (lt_of_le_of_lt
      (sub_le_self _ (mul_nonneg p.1.property.1 (sub_nonneg.mpr (ht p.2.val).property.2)))
      p.2.property)⟩
  continuous_homotopy := by
    apply Continuous.subtype_mk
    exact continuous_slide.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
  map_zero := fun z ↦ Subtype.ext (slide_start z.val)
  map_one := by
    intro z
    have hh : lower 1 (ht z.val) = 0 := by
      apply Subtype.ext
      change max 0 ((ht z.val : ℝ) - 1 * (1 - ht z.val)) = 0
      exact max_eq_left (by linarith [show (ht z.val : ℝ) < 1 / 2 from z.property])
    apply Subtype.ext
    change slide 1 z.val = q (x, 0)
    rw [slide, hh]
    exact bottom _ _
  fixes_base := fun t ↦ Subtype.ext (slide_bottom t x)

end Pole

end TopologyByExample.IndependentProjection
