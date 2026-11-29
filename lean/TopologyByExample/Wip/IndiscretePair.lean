/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Connected.Basic

/-!
# The two-point indiscrete space

The two-point indiscrete space is `WithTopology Bool ⊤`: the two-point type `Bool` with the
indiscrete topology, whose only open sets are `∅` and the whole space. Mathlib provides the type
synonym and its `IndiscreteTopology` instance.

Its two points have the same neighbourhoods, so they are inseparable and the space is not T₀.
On the other hand every indiscrete space is perfectly normal, since its only closed sets are `∅`
and the whole space, which are open (hence G_δ), and of any two disjoint closed sets one is empty.
So it is also completely normal, normal, completely regular and regular, by Mathlib's instances.
Being finite, it is compact and second countable.

## Main statements

* `TopologyByExample.IndiscreteTopology.perfectlyNormalSpace`: an indiscrete space is perfectly
  normal (an instance).
* `TopologyByExample.IndiscreteTopology.not_t0Space`: an indiscrete space with two distinct
  points is not T₀.
* `TopologyByExample.IndiscretePair.not_t0Space`: the two-point indiscrete space is not T₀.
* `TopologyByExample.IndiscretePair.continuous`,
  `TopologyByExample.IndiscretePair.tendsto`: every map into the space is continuous, and every
  filter (so every sequence) converges to every point.
* `TopologyByExample.IndiscretePair.isOpen_iff`: the open sets are `∅` and the whole space.

## Tags

indiscrete topology, trivial topology, counterexample, T₀, perfectly normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace IndiscreteTopology

variable {X : Type*} [TopologicalSpace X] [IndiscreteTopology X]

/-- An indiscrete space is perfectly normal: its closed sets are `∅` and the whole space, which
are open and so G_δ, and two disjoint closed sets cannot both be nonempty. -/
instance (priority := 100) perfectlyNormalSpace : PerfectlyNormalSpace X where
  normal s t hs ht hst := by
    rcases (IndiscreteTopology.isClosed_iff s).1 hs with rfl | rfl
    · exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _,
        empty_disjoint _⟩
    · rw [univ_disjoint] at hst
      subst hst
      exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, subset_rfl,
        disjoint_empty _⟩
  closed_gdelta s hs := by
    rcases (IndiscreteTopology.isClosed_iff s).1 hs with rfl | rfl
    · exact isOpen_empty.isGδ
    · exact isOpen_univ.isGδ

/-- An indiscrete space with two distinct points is not T₀: all its points are inseparable. -/
theorem not_t0Space [Nontrivial X] : ¬T0Space X := fun _ ↦
  let ⟨x, y, hxy⟩ := exists_pair_ne X
  hxy (Inseparable.all x y).eq

/-- An indiscrete space is preconnected: a nonempty open set is the whole space. -/
instance (priority := 100) preconnectedSpace : PreconnectedSpace X where
  isPreconnected_univ u v hu _ _ hxu hyv := by
    rcases (IndiscreteTopology.isOpen_iff u).1 hu with rfl | rfl
    · simp at hxu
    · simpa using hyv

end IndiscreteTopology

namespace IndiscretePair

/-- A copy of a nontrivial type with any topology is nontrivial. -/
instance _root_.WithTopology.instNontrivial {X : Type*} [Nontrivial X] (t : TopologicalSpace X) :
    Nontrivial (WithTopology X t) :=
  (WithTopology.equiv X t).nontrivial

/-- The two-point indiscrete space is not T₀. -/
theorem not_t0Space : ¬T0Space (WithTopology Bool ⊤) :=
  IndiscreteTopology.not_t0Space

/-- The two-point indiscrete space is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (WithTopology Bool ⊤) := inferInstance

/-- The only open subsets of the two-point indiscrete space are `∅` and the whole space. -/
theorem isOpen_iff (U : Set (WithTopology Bool ⊤)) : IsOpen U ↔ U = ∅ ∨ U = univ :=
  IndiscreteTopology.isOpen_iff U

/-- Every map from a topological space into the two-point indiscrete space is continuous. -/
theorem continuous {Y : Type*} [TopologicalSpace Y] (f : Y → WithTopology Bool ⊤) :
    Continuous f :=
  continuous_of_indiscreteTopology

/-- Every map into the two-point indiscrete space tends to every point, along any filter: in
particular every sequence converges to both points. -/
theorem tendsto {ι : Type*} (l : Filter ι) (f : ι → WithTopology Bool ⊤)
    (x : WithTopology Bool ⊤) : Tendsto f l (𝓝 x) := by
  rw [IndiscreteTopology.nhds_eq]
  exact tendsto_top

/-- The two-point indiscrete space is connected. -/
instance connectedSpace : ConnectedSpace (WithTopology Bool ⊤) where
  toNonempty := inferInstance

end IndiscretePair

end TopologyByExample
