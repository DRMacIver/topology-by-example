/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinal
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points on products with well-ordered chains

For a continuous self-map of a product, the second coordinate on each
vertical line has a least fixed point. These choices vary continuously
on an Alexandrov first factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.WellOrderedProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Select the least point sent below itself in each vertical line.
This is a continuous selection of fixed points in the second coordinate. -/
theorem least_fixed [AlexandrovDiscrete X] [HereditarilyConnectedSpace Y]
    [ScatteredSpace Y] [HasFocalPoint Y] {g : X × Y → Y} (hg : Continuous g) :
    ∃ a : X → Y, Continuous a ∧ ∀ x, g (x, a x) = a x := by
  obtain ⟨o, _, _⟩ := HereditarilyConnectedSpace.exists_wellOrder (X := Y)
  obtain ⟨t, ht⟩ := HasFocalPoint.out (X := Y)
  have mono (x x' : X) (hx : x ⤳ x') (y y' : Y) (hy : y ≤ y') : g (x, y) ≤ g (x', y') :=
    Topology.IsLowerSet.specializes_iff_le.mp
      ((specializes_prod.mpr ⟨hx, Topology.IsLowerSet.specializes_iff_le.mpr hy⟩).map hg)
  have least (x : X) : ∃ z : Y, g (x, z) ≤ z ∧ ∀ w, g (x, w) ≤ w → z ≤ w := by
    obtain ⟨z, hz, hm⟩ := wellFounded_lt.has_min {y : Y | g (x, y) ≤ y}
      ⟨t, Topology.IsLowerSet.specializes_iff_le.mp (ht _)⟩
    exact ⟨z, hz, fun w hw ↦ not_lt.mp (hm w hw)⟩
  choose a ha hm using least
  refine ⟨a, ?_, fun x ↦ le_antisymm (ha x) (hm x _ ?_)⟩
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_specializes.mpr fun x x' hx h ↦ ?_
    have hle : a x ≤ a x' :=
      hm x _ ((mono x x' hx _ _ le_rfl).trans (ha x'))
    exact (Topology.IsLowerSet.specializes_iff_le.mpr hle).mem_open hu h
  · exact mono x x specializes_rfl _ _ (ha x)

/-- Multiplication by a scattered hereditarily connected space with a focal
point preserves the fixed-point property for Alexandrov spaces. -/
theorem fixed [AlexandrovDiscrete X] [FixedPointProperty X]
    [HereditarilyConnectedSpace Y] [ScatteredSpace Y] [HasFocalPoint Y] :
    FixedPointProperty (X × Y) := by
  constructor
  intro f hf
  obtain ⟨a, ha, he⟩ := least_fixed hf.snd
  obtain ⟨x, hx⟩ := FixedPointProperty.out (fun x ↦ (f (x, a x)).1)
    (hf.fst.comp (continuous_id.prodMk ha))
  exact ⟨(x, a x), Prod.ext hx (he x)⟩

end TopologyByExample.WellOrderedProduct
