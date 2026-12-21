/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Disk
public import Mathlib.Topology.UrysohnsLemma

/-!
# Two cones joined at their base centres

Use radius zero at the tip and radius one at the base. Multiplying each
continuous real coordinate of the disk by the radius gives a Hausdorff
model of the cone. The two cones form the axes in the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.TwinCone

/-- Record the radius and the correspondingly scaled values of all continuous
functions on the disk. -/
def coordinates (z : Disk × I) : I × (C(Disk, ℝ) → ℝ) :=
  (z.2, fun f ↦ (z.2 : ℝ) * f z.1)

/-- One cone on the disk. -/
abbrev Arm := ↥(range coordinates)

/-- The quotient of the cylinder by its end at radius zero. -/
def q : Disk × I → Arm := rangeFactorization coordinates

/-- The parametrisation is continuous. -/
theorem continuous_q : Continuous q := by
  have h : Continuous coordinates := continuous_snd.prodMk (continuous_pi fun f ↦
    (continuous_subtypeVal.comp continuous_snd).mul (f.continuous.comp continuous_fst))
  exact h.subtype_mk _

/-- The whole cone is parametrised. -/
theorem onto_q : Function.Surjective q := rangeFactorization_surjective

/-- Compactness gives the quotient topology. -/
theorem quotient_q : IsQuotientMap q :=
  continuous_q.isClosedMap.isQuotientMap continuous_q onto_q

instance : CompactSpace Arm := onto_q.compactSpace continuous_q

/-- Radius on a single cone. -/
def radius (y : Arm) : I := y.val.1

/-- The first coordinate records the radius. -/
theorem continuous_radius : Continuous radius := continuous_subtypeVal.fst

/-- The radius of a parametrised point. -/
@[simp] theorem radius_q (z : Disk × I) : radius (q z) = z.2 := rfl

/-- At positive radius the continuous real coordinates still separate points. -/
theorem q_eq (z w : Disk × I) : q z = q w ↔ z = w ∨ z.2 = 0 ∧ w.2 = 0 := by
  rcases z with ⟨x, t⟩
  rcases w with ⟨y, u⟩
  change q (x, t) = q (y, u) ↔ (x, t) = (y, u) ∨ t = 0 ∧ u = 0
  constructor
  · intro h
    have htu : t = u := congrArg radius h
    subst u
    by_cases ht : t = 0
    · exact .inr ⟨ht, ht⟩
    refine .inl (Prod.ext ?_ rfl)
    change x = y
    by_contra hxy
    obtain ⟨f, hx, hy, _⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
      (by simpa using hxy)
    have he : (t : ℝ) * f x = (t : ℝ) * f y :=
      congrArg (fun p : Arm ↦ p.val.2 f) h
    rw [show f x = 0 from hx rfl, show f y = 1 from hy rfl, mul_zero, mul_one] at he
    exact ht (Subtype.ext he.symm)
  · rintro (h | ⟨rfl, rfl⟩)
    · exact congrArg q h
    · exact Subtype.ext (Prod.ext rfl (funext fun f ↦ by
        change ((0 : I) : ℝ) * f x = ((0 : I) : ℝ) * f y
        simp))

/-- The tip of a cone. -/
def tip : Arm := q (origin, 0)

/-- Every point at radius zero represents the tip. -/
@[simp] theorem q_zero (x : Disk) : q (x, 0) = tip := (q_eq _ _).mpr (.inr ⟨rfl, rfl⟩)

/-- The radius detects the tip. -/
theorem radius_zero {y : Arm} : radius y = 0 ↔ y = tip := by
  obtain ⟨⟨x, t⟩, rfl⟩ := onto_q y
  exact ⟨fun h ↦ by rw [show t = 0 from h, q_zero], fun h ↦ congrArg radius h⟩

/-- The radial segment over the centre of the disk. -/
def axis (t : I) := q (origin, t)

/-- This radius is an arc. -/
theorem continuous_axis : Continuous axis :=
  continuous_q.comp (continuous_const.prodMk continuous_id)

/-- The point at which the bases meet. -/
def foot := axis 1

/-- The two cones with their base centres identified. -/
abbrev Space := {y : Arm × Arm // y.1 = foot ∨ y.2 = foot}

/-- The defining union of two axes is closed. -/
theorem closed_axes : IsClosed {y : Arm × Arm | y.1 = foot ∨ y.2 = foot} :=
  (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)

instance : CompactSpace Space := isCompact_iff_compactSpace.mp closed_axes.isCompact

/-- Common point of the two cones. -/
def centre : Space := ⟨(foot, foot), Or.inl rfl⟩

instance : Nonempty Space := ⟨centre⟩

end TopologyByExample.TwinCone
