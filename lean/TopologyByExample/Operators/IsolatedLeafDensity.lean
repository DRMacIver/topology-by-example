/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedComplement
public import TopologyByExample.Theorems.PrivateExtension
public import TopologyByExample.Theorems.SharedExtension
import Mathlib.Tactic.TypeStar

/-!
# Private and shared extensions

The added points form a dense open discrete subspace. The old points
form a closed nowhere dense copy of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace PrivateExtension

/-- Every nonempty open set contains a leaf. -/
theorem dense_leaves : Dense (range (base : X → PrivateExtension X))ᶜ := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x | ⟨x, i⟩, hx⟩
  · exact ⟨leaf x false, hu.2 x hx false, by simp⟩
  exact ⟨leaf x i, hx, by simp⟩

private theorem open_off_base (z : PrivateExtension X) (hz : z ∉ range base) :
    IsOpen ({z} : Set (PrivateExtension X)) := by
  cases z with
  | base x => exact (hz (mem_range_self _)).elim
  | leaf x i => exact open_leaf x i

/-- Every private extension has dense isolated points. -/
theorem denseIsolated : DenseIsolatedPoints (PrivateExtension X) :=
  dense_leaves.mono fun z hz ↦ open_off_base z hz

/-- The original space must be discrete for the private extension to be nodec. -/
theorem nodec_iff : NodecSpace (PrivateExtension X) ↔ DiscreteTopology X :=
  NodecSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

/-- Discreteness is also the exact test for submaximality of the extension. -/
theorem submaximal_iff : SubmaximalSpace (PrivateExtension X) ↔ DiscreteTopology X :=
  SubmaximalSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

/-- The T₁⁄₂ test in the private extension. -/
theorem tHalf_iff : THalfSpace (PrivateExtension X) ↔ T1Space X :=
  THalfSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

end PrivateExtension

namespace SharedExtension

/-- The added leaves and hubs are dense. -/
theorem dense_leaves : Dense (range (base : X → SharedExtension X))ᶜ := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x | x | n, hx⟩
  · exact ⟨leaf x, (hu.2 x hx).1, by simp⟩
  · exact ⟨leaf x, hx, by simp⟩
  exact ⟨hub n, hx, by simp⟩

private theorem open_off_base (z : SharedExtension X) (hz : z ∉ range base) :
    IsOpen ({z} : Set (SharedExtension X)) := by
  cases z with
  | base x => exact (hz (mem_range_self _)).elim
  | leaf x => exact open_leaf x
  | hub n => exact open_hub n

/-- Every shared extension has dense isolated points. -/
theorem denseIsolated : DenseIsolatedPoints (SharedExtension X) :=
  dense_leaves.mono fun z hz ↦ open_off_base z hz

/-- The shared extension is nodec exactly when the original space is discrete. -/
theorem nodec_iff : NodecSpace (SharedExtension X) ↔ DiscreteTopology X :=
  NodecSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

/-- The shared extension is submaximal exactly when the original space is discrete. -/
theorem submaximal_iff : SubmaximalSpace (SharedExtension X) ↔ DiscreteTopology X :=
  SubmaximalSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

/-- The T₁⁄₂ test in the shared extension. -/
theorem tHalf_iff : THalfSpace (SharedExtension X) ↔ T1Space X :=
  THalfSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

end SharedExtension

end TopologyByExample
