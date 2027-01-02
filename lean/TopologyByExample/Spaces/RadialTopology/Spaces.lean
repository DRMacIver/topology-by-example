/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RadialTopology.Layout
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Spaces.RadialTopology.Cycle
import TopologyByExample.Spaces.RadialTopology.Period

/-!
# The radial topology spaces

Use the Boolean direct sum with its radial topology, either intact or
with the origin deleted. Both spaces are nonseparable, so their countable
dense homogeneity holds vacuously. Deleting the origin forces the fixed
point property without affecting the local cylinder swaps.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.RadialTopology

/-- The set of coordinates. -/
def Coordinates : Type := layout.choose

instance : Infinite Coordinates := layout.choose_spec.choose

/-- The chosen blocks of coordinates. -/
def blocks : Layout Coordinates := layout.choose_spec.choose_spec.some

/-- The points of the space: the whole direct sum, or its nonzero elements. -/
def points (origin : Bool) : Set (V Coordinates) := {x | origin = false → x ≠ 0}

/-- The radial topology spaces: the Boolean direct sum with the radial topology, with the origin
kept or deleted. -/
def BooleanSum (origin : Bool) : Type := points origin

instance (origin : Bool) : TopologicalSpace (BooleanSum origin) := blocks.topology (points origin)

namespace BooleanSum

variable {origin : Bool}

private theorem full : ∀ v : V Coordinates, v ≠ 0 → v ∈ points origin := fun _ h _ ↦ h

instance t1Space : T1Space (BooleanSum origin) := blocks.t1 (points origin)

theorem not_t2Space : ¬T2Space (BooleanSum origin) := blocks.nonhaus (X := points origin) full

instance preirreducibleSpace : PreirreducibleSpace (BooleanSum origin) :=
  blocks.preirr (X := points origin) full

instance stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace (BooleanSum origin) :=
  blocks.two (X := points origin) full

instance stronglyLocallyHomogeneousSpace : StronglyLocallyHomogeneousSpace (BooleanSum origin) :=
  blocks.slh (X := points origin) full

instance torsionHomeomorphismGroup : TorsionHomeomorphismGroup (BooleanSum origin) :=
  blocks.torsion (X := points origin) full

theorem uncountable : Uncountable (BooleanSum origin) :=
  ⟨fun h ↦ blocks.not_small (X := points origin) full
    (blocks.small_countable (@countable_univ (points origin) h))⟩

theorem not_countable : ¬Countable (BooleanSum origin) := fun _ ↦ uncountable.not_countable ‹_›

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup (BooleanSum origin) :=
  blocks.uncountable_group (X := points origin) full

theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup (BooleanSum origin) :=
  blocks.bad (X := points origin) full

theorem not_compactSpace : ¬CompactSpace (BooleanSum origin) :=
  blocks.noncompact (X := points origin) full

theorem not_separableSpace : ¬SeparableSpace (BooleanSum origin) :=
  blocks.nonsep (X := points origin) full

/-- A homeomorphism adds only finitely many different elements. -/
theorem finite_displacements (e : BooleanSum origin ≃ₜ BooleanSum origin) :
    (range fun x : points origin ↦ (show points origin from e x).val + x.val).Finite :=
  blocks.finite_displacements (X := points origin) full e

/-- A point of a set that is open in the product topology is mapped to any other point of the set by
a homeomorphism that fixes all points outside the set. -/
theorem exists_supported_move {U : Set (points origin)} (hU : Ordinary Uᶜ) {a b : points origin}
    (ha : a ∈ U) (hb : b ∈ U) :
    ∃ e : BooleanSum origin ≃ₜ BooleanSum origin, e a = b ∧ ∀ x ∉ U, e x = x :=
  blocks.supported_move (X := points origin) full hU ha hb

/-- Compact sets are closed in the product topology. -/
theorem ordinary_of_isCompact {K : Set (BooleanSum origin)} (hK : IsCompact K) :
    Ordinary (X := points origin) K :=
  blocks.compact_ordinary (X := points origin) hK

/-- There is no countable dense set, so the condition is vacuous. -/
instance countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace (BooleanSum origin) :=
  ⟨fun A _ hc hd ↦ (not_separableSpace ⟨A, hc, hd⟩).elim⟩

/-- On the whole direct sum the translations have no fixed points. -/
theorem not_homeomorphismFixedPointProperty (h : origin = true) :
    ¬HomeomorphismFixedPointProperty (BooleanSum origin) :=
  blocks.translate (X := points origin) (fun h' ↦ by simp [h] at h') full

/-- Without the origin every homeomorphism has a fixed point. -/
theorem homeomorphismFixedPointProperty (h : origin = false) :
    HomeomorphismFixedPointProperty (BooleanSum origin) :=
  blocks.fixed (X := points origin) full fun h' ↦ h' h rfl

end BooleanSum

end TopologyByExample.RadialTopology
