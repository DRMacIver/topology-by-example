/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.MapConsequences

/-!
# Spaces with fewer than continuum many points

A continuous map from a space with fewer than continuum many points to the unit interval misses a
value, and the two sides of a missed value form a clopen partition of the space. Hence:

* `TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum`: a functionally Hausdorff space
  with fewer than continuum many points is totally separated;
* `TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum`: a Hausdorff space with
  fewer than continuum many points is totally path disconnected, since a nonconstant path in a
  Hausdorff space contains an arc.

Under the continuum hypothesis a type with fewer than continuum many elements is countable
(`TopologyByExample.countable_of_mk_lt_continuum_of_continuum_eq_aleph_one`).

These are standard counting arguments.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample

universe u

/-- A map from a type with fewer than continuum many elements to the unit interval misses a
value. -/
theorem exists_notMem_range_of_mk_lt_continuum {X : Type u} (h : #X < 𝔠) (f : X → unitInterval) :
    ∃ t : unitInterval, t ∉ range f := by
  by_contra hc
  push Not at hc
  have hle : lift.{u} #unitInterval ≤ lift.{0} #X :=
    lift_mk_le'.2 ⟨Function.Embedding.ofSurjective f hc⟩
  rw [mk_unitInterval, lift_continuum, lift_uzero] at hle
  exact hle.not_gt h

variable {X : Type u} [TopologicalSpace X]

/-- A functionally Hausdorff space with fewer than continuum many points is totally separated. -/
theorem totallySeparatedSpace_of_mk_lt_continuum [FunctionallyHausdorffSpace X] (h : #X < 𝔠) :
    TotallySeparatedSpace X := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  obtain ⟨f, hx, hy⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hxy
  obtain ⟨t, ht⟩ := exists_notMem_range_of_mk_lt_continuum h f
  have hne : ∀ z, f z ≠ t := fun z hz ↦ ht ⟨z, hz⟩
  have hxt : f x < t := lt_of_le_of_ne (hx ▸ unitInterval.nonneg') (hne x)
  have hyt : t < f y := lt_of_le_of_ne (hy ▸ unitInterval.le_one') (hne y).symm
  refine ⟨f ⁻¹' Iio t, f ⁻¹' Ioi t, isOpen_Iio.preimage f.continuous,
    isOpen_Ioi.preimage f.continuous, hxt, hyt, ?_, ?_⟩
  · intro z _
    rcases lt_or_gt_of_ne (hne z) with hz | hz
    · exact Or.inl hz
    · exact Or.inr hz
  · exact Disjoint.preimage f
      (disjoint_left.2 fun a ha hb ↦ lt_asymm (mem_Iio.1 ha) (mem_Ioi.1 hb))

/-- A countable functionally Hausdorff space is totally separated. -/
theorem totallySeparatedSpace_of_countable [Countable X] [FunctionallyHausdorffSpace X] :
    TotallySeparatedSpace X :=
  totallySeparatedSpace_of_mk_lt_continuum (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- A Hausdorff space with fewer than continuum many points is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_mk_lt_continuum [T2Space X] (h : #X < 𝔠) :
    TotallyPathDisconnectedSpace X := by
  by_contra hn
  obtain ⟨g, hg⟩ := MapConsequences.closedArc hn
  have hle : lift.{u} #unitInterval ≤ lift.{0} #X := lift_mk_le'.2 ⟨⟨g, hg.injective⟩⟩
  rw [mk_unitInterval, lift_continuum, lift_uzero] at hle
  exact hle.not_gt h

/-- Under the continuum hypothesis, a type with fewer than continuum many elements is
countable. -/
theorem countable_of_mk_lt_continuum_of_continuum_eq_aleph_one {X : Type}
    (hch : continuum.{0} = ℵ₁) (h : #X < 𝔠) : Countable X :=
  mk_le_aleph0_iff.1 (lt_aleph_one_iff.1 (hch ▸ h))

end TopologyByExample
