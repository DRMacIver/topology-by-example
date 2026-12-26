/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionCategory
public import TopologyByExample.Spaces.Circle

/-!
# Two open orbits on the circle with an isolated point

Rotations act transitively on the circle, while every homeomorphism fixes
the added point. This provides a disconnected factor with open orbits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open Sum

/-- The disjoint sum of a circle and an isolated point. -/
abbrev AugmentedCircle := Circle ⊕ Unit

/-- Its isolated point. -/
def extra : AugmentedCircle := inr ()

/-- Rotations of the circle extend across the disjoint point. -/
theorem same_circle (x y : Circle) :
    orbit (inl x : AugmentedCircle) = orbit (inl y : AugmentedCircle) := by
  refine orbit_eq_iff.mpr
    ⟨(Homeomorph.mulLeft (y * x⁻¹)).sumCongr (Homeomorph.refl Unit), ?_⟩
  change (inl (y * x⁻¹ * x) : AugmentedCircle) = inl y
  rw [mul_assoc, inv_mul_cancel, mul_one]

theorem isOpen_extra : IsOpen ({extra} : Set AugmentedCircle) := by
  rw [show ({extra} : Set AugmentedCircle) = range inr from by
    ext x
    cases x <;> simp [extra]]
  exact isOpen_range_inr

/-- Homeomorphisms preserve the unique isolated point. -/
theorem fixes_extra (e : AugmentedCircle ≃ₜ AugmentedCircle) : e extra = extra := by
  have ho : IsOpen ({e extra} : Set AugmentedCircle) := by
    rw [← image_singleton]
    exact e.isOpenMap _ isOpen_extra
  cases he : e extra with
  | inr u => rfl
  | inl x =>
    rw [he] at ho
    have hx : IsOpen ({x} : Set Circle) := by
      have hp : (inl : Circle → AugmentedCircle) ⁻¹' {inl x} = {x} := by
        ext y
        simp
      exact hp ▸ ho.preimage continuous_inl
    have hu := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
    have := Circle.nontrivial
    obtain ⟨y, hy⟩ := exists_ne x
    exact (hy (show y ∈ ({x} : Set Circle) from hu.symm ▸ mem_univ y)).elim

/-- There are just two orbits. -/
instance augmentedCircle_countableOrbits : Countable (Orbit AugmentedCircle) := by
  let f (b : Bool) := if b then orbit extra else orbit (inl 1 : AugmentedCircle)
  have hs : Function.Surjective f := by
    intro q
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    cases x with
    | inl x => exact ⟨false, same_circle 1 x⟩
    | inr u => exact ⟨true, rfl⟩
  exact hs.countable

/-- Each orbit is open. -/
theorem augmentedCircle_openOrbits : OpenOrbitsSpace AugmentedCircle := by
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y ⟨e, he⟩
  have hxy := orbit_eq_iff.mpr ⟨e, he⟩
  cases y with
  | inl y =>
    apply mem_of_superset (isOpen_range_inl.mem_nhds (mem_range_self y))
    rintro _ ⟨z, rfl⟩
    exact orbit_eq_iff.mp (hxy.trans (same_circle y z))
  | inr u =>
    exact mem_of_superset (isOpen_extra.mem_nhds (mem_singleton extra))
      (singleton_subset_iff.mpr ⟨e, he⟩)

theorem augmentedCircle_disconnected : ¬PreconnectedSpace AugmentedCircle := by
  intro h
  have hu := IsClopen.eq_univ ⟨isClosed_singleton, isOpen_extra⟩ (singleton_nonempty extra)
  have he : (inl 1 : AugmentedCircle) = extra :=
    show inl 1 ∈ ({extra} : Set AugmentedCircle) from hu.symm ▸ mem_univ _
  cases he

theorem augmentedCircle_not_totallyDisconnected : ¬TotallyDisconnectedSpace AugmentedCircle := by
  intro h
  have hc : IsPreconnected (range (inl : Circle → AugmentedCircle)) :=
    isPreconnected_range continuous_inl
  exact Circle.one_ne_neg_one (inl_injective <|
    hc.subsingleton (mem_range_self 1) (mem_range_self (-1)))

theorem augmentedCircle_not_homogeneous : ¬HomogeneousSpace AugmentedCircle :=
  not_homogeneous_of_fixed fixes_extra

end TopologyByExample.OrbitRepetition
