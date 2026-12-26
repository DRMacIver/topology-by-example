/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointSymmetry
public import TopologyByExample.Spaces.CofiniteLineSums
import TopologyByExample.Operators.DiscreteProductTransfers

/-!
# Homeomorphisms of sums of lines with two cofinite points

There are two orbits, and the lines still admit arbitrary permutations
and simultaneous translations. A translation followed by the exchange
of the two cofinite points has no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set

namespace TopologyByExample.CofiniteLineSums

open CofinitePoint HomeoGroups.Copies

variable {D : Type*} [TopologicalSpace D]

private theorem move (z : D × ℝ) :
    ((Homeomorph.refl D).prodCongr (Homeomorph.addRight (1 : ℝ))) z ≠ z := by
  intro h
  exact one_ne_zero (show (1 : ℝ) = 0 from add_left_cancel
    (show z.2 + 1 = z.2 + 0 from (congrArg Prod.snd h).trans (add_zero _).symm))

/-- Translate the lines and exchange the two extra points. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty (Space D) := by
  intro h
  obtain ⟨z, hz⟩ := (Double.reflects_homeomorphismFixedPointProperty h).out
    ((Homeomorph.refl D).prodCongr (Homeomorph.addRight (1 : ℝ)))
  exact move z hz

/-- An exchange fixes the old points, and a translation can fix both extra points. -/
theorem nontrivial_point_stabilizers [Nonempty D] (x : Space D) :
    ∃ e : Space D ≃ₜ Space D, e x = x ∧ e ≠ Homeomorph.refl _ := by
  let f := (Homeomorph.refl D).prodCongr (Homeomorph.addRight (1 : ℝ))
  have hn : extendHomeo (extendHomeo f) ≠ Homeomorph.refl _ := by
    intro h
    let z : D × ℝ := (Classical.arbitrary D, 0)
    exact move z (base_injective (base_injective (DFunLike.congr_fun h (base (base z)))))
  rcases x with _ | _ | x
  · exact ⟨_, rfl, hn⟩
  · exact ⟨_, rfl, hn⟩
  refine ⟨Double.swap, rfl, fun h ↦ ?_⟩
  have : base point = (point : Space D) := DFunLike.congr_fun h point
  cases this

variable [DiscreteTopology D] [Infinite D]

omit [Infinite D] in
private theorem homogeneous_sum : HomogeneousSpace (D × ℝ) := by
  classical
  constructor
  rintro ⟨a, x⟩ ⟨b, y⟩
  refine ⟨(permHomeo (Equiv.swap a b)).trans
    ((Homeomorph.refl D).prodCongr (Homeomorph.addRight (y - x))), ?_⟩
  exact Prod.ext (Equiv.swap_apply_left a b) (show x + (y - x) = y by abel)

/-- The two extra points form one orbit, and the ordinary points form the other. -/
theorem finite_orbits : FinitelyManyOrbitsSpace (Space D) := by
  have := homogeneous_sum (D := D)
  exact Double.finite_orbits

/-- The orbit of an extra point cannot be open. -/
theorem not_openOrbits : ¬OpenOrbitsSpace (Space D) := by
  intro h
  have hf := (h.out point).2 ⟨Homeomorph.refl _, rfl⟩
  obtain ⟨z, hz⟩ := (hf.preimage (base_injective.comp base_injective).injOn).exists_notMem
  obtain ⟨e, he⟩ := not_not.mp hz
  have ht (y : Space D) : ∃ f : Space D ≃ₜ Space D, f point = y := by
    rcases y with _ | _ | y
    · exact ⟨Homeomorph.refl _, rfl⟩
    · exact ⟨Double.swap, rfl⟩
    obtain ⟨f, hf⟩ := (homogeneous_sum (D := D)).out z y
    refine ⟨e.trans (extendHomeo (extendHomeo f)), ?_⟩
    rw [Homeomorph.trans_apply, he]
    exact congrArg base (congrArg base hf)
  apply Double.not_homogeneous (X := D × ℝ)
  constructor
  intro x y
  obtain ⟨f, hf⟩ := ht x
  obtain ⟨g, hg⟩ := ht y
  exact ⟨f.symm.trans g, by rw [Homeomorph.trans_apply, ← hf, f.symm_apply_apply, hg]⟩

/-- Permutations of the lines act faithfully. -/
theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup (Space D) := by
  intro h
  have := countableHomeomorphismGroup_of_extension (hE := h)
  exact HomeoGroups.Copies.not_countableHomeomorphismGroup (D := D) (X := ℝ)
    countableHomeomorphismGroup_of_extension

/-- A shift on countably many lines extends to the whole space. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup (Space D) := by
  intro h
  have := torsionHomeomorphismGroup_of_extension (hE := h)
  exact HomeoGroups.Copies.not_torsionHomeomorphismGroup (D := D) (X := ℝ)
    torsionHomeomorphismGroup_of_extension

/-- Transposing lines need not commute with a translation on a single line. -/
theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup (Space D) := by
  intro h
  have := abelianHomeomorphismGroup_of_extension (hE := h)
  have : AbelianHomeomorphismGroup (D × ℝ) := abelianHomeomorphismGroup_of_extension
  have hrig := rigidSpace_of_abelian (D := D) (X := ℝ)
  have he := hrig.out (Homeomorph.addRight (1 : ℝ))
  exact one_ne_zero (show (1 : ℝ) = 0 from
    (zero_add (1 : ℝ)).symm.trans (DFunLike.congr_fun he 0))

end TopologyByExample.CofiniteLineSums
