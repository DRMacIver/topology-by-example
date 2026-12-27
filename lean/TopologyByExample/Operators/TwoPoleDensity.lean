/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Operators.DenseSetExtensions
public import TopologyByExample.Theorems.DenseSetStructure
public import TopologyByExample.Theorems.OmegaResolvable
import Mathlib.Tactic.TypeStar

/-!
# Density properties of two-pole extensions

Both poles lie in the closure of every original singleton. The old
space is open and is dense when nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwoPoleExtension
variable {X : Type*} [TopologicalSpace X]

/-- Every point of the old space specialises to both poles. -/
theorem specializes_pole (x : X) (b : Bool) : base x ⤳ pole b :=
  specializes_iff_forall_open.mpr fun _ hu hp ↦ hu.2 b hp x

/-- No original singleton stays closed. -/
theorem not_closed_base (x : X) : ¬ IsClosed ({base x} : Set (TwoPoleExtension X)) := by
  intro h
  have he : (pole true : TwoPoleExtension X) = base x := (specializes_pole x true).mem_closed h rfl
  contradiction

/-- An arbitrary subset of the pair of poles is closed. -/
theorem closed_of_empty_trace {S : Set (TwoPoleExtension X)} (hs : base ⁻¹' S = ∅) :
    IsClosed S := by
  refine isOpen_compl_iff.mp ⟨?_, fun _ _ x ↦ eq_empty_iff_forall_notMem.mp hs x⟩
  rw [preimage_compl, hs, compl_empty]
  exact isOpen_univ

/-- A nonempty original space is dense in the extension. -/
theorem dense_base [Nonempty X] : DenseRange (base : X → TwoPoleExtension X) := by
  rintro (x | b)
  · exact subset_closure (mem_range_self _)
  obtain ⟨x⟩ := ‹Nonempty X›
  exact (specializes_pole x b).mem_closed isClosed_closure (subset_closure (mem_range_self _))

/-- The open dense copy detects density of isolated points. -/
theorem denseIsolated_iff [Nonempty X] :
    DenseIsolatedPoints (TwoPoleExtension X) ↔ DenseIsolatedPoints X :=
  ⟨DenseIsolatedPoints.of_isOpenEmbedding openEmbedding,
    DenseIsolatedPoints.map openEmbedding.continuous openEmbedding.isOpenMap dense_base⟩

/-- The open dense copy detects resolvability. -/
theorem resolvable_iff [Nonempty X] :
    ResolvableSpace (TwoPoleExtension X) ↔ ResolvableSpace X :=
  ⟨ResolvableSpace.of_isOpenMap openEmbedding.isOpenMap,
    ResolvableSpace.map openEmbedding.injective openEmbedding.continuous dense_base⟩

/-- The open dense copy detects countable resolvability. -/
theorem omegaResolvable_iff [Nonempty X] :
    OmegaResolvableSpace (TwoPoleExtension X) ↔ OmegaResolvableSpace X :=
  ⟨OmegaResolvableSpace.of_isOpenMap openEmbedding.isOpenMap,
    OmegaResolvableSpace.map openEmbedding.continuous openEmbedding.injective dense_base⟩

/-- All original points must be isolated for the T₁⁄₂ axiom. -/
theorem tHalf_iff : THalfSpace (TwoPoleExtension X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have ho := (h (base x)).resolve_right (not_closed_base x)
    rw [← preimage_image_eq {x} openEmbedding.injective, image_singleton]
    exact ho.preimage openEmbedding.continuous
  rintro _ (x | b)
  · left
    rw [← image_singleton]
    exact openEmbedding.isOpenMap _ (isOpen_discrete _)
  exact Or.inr (closed_of_empty_trace (by ext; simp))

/-- Over a discrete base every dense set contains all old points, hence is open. -/
theorem submaximal_iff : SubmaximalSpace (TwoPoleExtension X) ↔ DiscreteTopology X := by
  refine ⟨fun h ↦ tHalf_iff.mp h.tHalf, fun h A ha ↦ ⟨isOpen_discrete _, fun _ _ x ↦ ?_⟩⟩
  apply ha.mem_of_isOpen_singleton
  rw [← image_singleton]
  exact openEmbedding.isOpenMap _ (isOpen_discrete _)

/-- The extension is nodec exactly when the base has no nonempty nowhere dense sets. -/
theorem nodec_iff : NodecSpace (TwoPoleExtension X) ↔ PartitionTopologySpace X := by
  constructor
  · intro h
    apply PartitionTopologySpace.of_no_nowhereDense_singletons
    intro x hx
    have hc := h _ (openEmbedding.isInducing.isNowhereDense_image hx)
    rw [image_singleton] at hc
    exact not_closed_base x hc
  intro h A ha
  apply closed_of_empty_trace
  apply PartitionTopologySpace.empty_of_nowhereDense
  rw [IsNowhereDense,
    ← openEmbedding.isOpenMap.preimage_closure_eq_closure_preimage openEmbedding.continuous,
    ← openEmbedding.isOpenMap.preimage_interior_eq_interior_preimage openEmbedding.continuous,
    show interior (closure A) = ∅ from ha, preimage_empty]

end TopologyByExample.TwoPoleExtension
