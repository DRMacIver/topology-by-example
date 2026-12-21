/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Operators.WedgeAtHomeomorph
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.LeafBundle017

/-!
# Homeomorphism orbits in a wedge with the interval

The stabilizer of the attachment point on the interval has finitely many
orbits. It acts on the wedge by fixing the second summand pointwise, so
a finite second summand adds at most finitely many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set unitInterval

namespace TopologyByExample

open HomeoGroups

private theorem interval_piece_reps {a b p : I} (hp : p ∉ Ioo a b) :
    ∃ S : Set I, S.Finite ∧ ∀ x ∈ Ioo a b, ∃ s ∈ S, ∃ e : I ≃ₜ I, e p = p ∧ e s = x := by
  by_cases h : (Ioo a b).Nonempty
  · obtain ⟨s, hs⟩ := h
    refine ⟨{s}, finite_singleton s, fun x hx ↦ ?_⟩
    obtain ⟨f, hf, hfix⟩ := move_in_interval
      (show s.val ∈ Ioo a.val b.val from hs) (show x.val ∈ Ioo a.val b.val from hx)
    have outside (z : ℝ) (hz : z ∉ unitInterval) : f z = z :=
      hfix z (fun h ↦ hz ⟨a.property.1.trans h.1.le, h.2.le.trans b.property.2⟩)
    have hmem (z : ℝ) : z ∈ unitInterval ↔ f z ∈ unitInterval := by
      constructor
      · intro hz
        by_contra hn
        exact hn ((f.injective (outside _ hn)).symm ▸ hz)
      · intro hz
        by_contra hn
        exact hn ((outside _ hn) ▸ hz)
    exact ⟨s, rfl, f.subtype hmem, Subtype.ext (hfix _ hp), Subtype.ext hf⟩
  exact ⟨∅, finite_empty, fun x hx ↦ (h ⟨x, hx⟩).elim⟩

/-- The stabilizer of any point of the unit interval has finitely many orbits. -/
theorem unitInterval_stabilizer_reps (p : I) :
    ∃ S : Set I, S.Finite ∧ ∀ x : I, ∃ s ∈ S, ∃ e : I ≃ₜ I, e p = p ∧ e s = x := by
  obtain ⟨L, hL, hl⟩ := interval_piece_reps (show p ∉ Ioo 0 p by simp)
  obtain ⟨R, hR, hr⟩ := interval_piece_reps (show p ∉ Ioo p 1 by simp)
  refine ⟨({0, p, 1} : Set I) ∪ (L ∪ R), (toFinite _).union (hL.union hR), fun x ↦ ?_⟩
  by_cases hx : x ∈ ({0, p, 1} : Set I)
  · exact ⟨x, .inl hx, Homeomorph.refl _, rfl, rfl⟩
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hx
  rcases lt_or_gt_of_ne hx.2.1 with h | h
  · obtain ⟨s, hs, he⟩ := hl x ⟨lt_of_le_of_ne nonneg' (Ne.symm hx.1), h⟩
    exact ⟨s, .inr (.inl hs), he⟩
  · obtain ⟨s, hs, he⟩ := hr x ⟨h, lt_of_le_of_ne le_one' hx.2.2⟩
    exact ⟨s, .inr (.inr hs), he⟩

namespace WedgeAt

/-- Wedging the unit interval with a finite space at arbitrary points
gives only finitely many homeomorphism orbits. -/
theorem unitInterval_finitelyManyOrbits {Y : Type*} [TopologicalSpace Y] [Finite Y]
    (p : I) (q : Y) : FinitelyManyOrbitsSpace (WedgeAt I Y p q) := by
  obtain ⟨S, hS, hs⟩ := unitInterval_stabilizer_reps p
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨inl '' S ∪ range inr, (hS.image _).union (finite_range _), fun z ↦ ?_⟩
  rcases exists_inl_or_inr z with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · obtain ⟨s, h, e, hp, rfl⟩ := hs x
    exact ⟨inl s, .inl (mem_image_of_mem _ h), extendLeft e hp, extendLeft_inl e hp s⟩
  exact ⟨inr y, .inr (mem_range_self y), Homeomorph.refl _, rfl⟩

end WedgeAt

/-- The closed-point wedge of the interval and Sierpiński space has finitely many orbits. -/
theorem interval_sierpinski_finitelyManyOrbits :
    FinitelyManyOrbitsSpace (ClosedPointWedge I Prop) := by
  let : HasClosedPoint I := hasClosedPoint_of_t1Space
  let : HasClosedPoint Prop := hasClosedPoint_of_compactSpace_t0Space
  exact (Homeomorph.finitelyManyOrbitsSpace_iff ClosedPointWedge.equivWedgeAt).mpr
    (WedgeAt.unitInterval_finitelyManyOrbits _ _)

/-- The product action gives finitely many orbits on the wedge cylinder. -/
theorem wedgeCylinder_finitelyManyOrbits :
    FinitelyManyOrbitsSpace (ClosedPointWedge I Prop × I) := by
  have := interval_sierpinski_finitelyManyOrbits
  have := HomeoGroups.unitInterval_finitelyManyOrbits
  exact prod_finitelyManyOrbits

end TopologyByExample
