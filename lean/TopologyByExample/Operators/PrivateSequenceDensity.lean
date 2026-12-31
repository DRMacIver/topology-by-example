/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedComplement
public import TopologyByExample.Theorems.FiniteLeafExtension
import Mathlib.Tactic.TypeStar

/-!
# Density in a private sequence extension

The isolated leaves above each old point converge to that point. This
makes the original space a closed nowhere dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FiniteLeafExtension

variable {X : Type*} [TopologicalSpace X]

/-- Each nonempty open set contains an isolated leaf. -/
theorem dense_leaves : Dense (range (base : X → FiniteLeafExtension X))ᶜ := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x | p, hx⟩
  · obtain ⟨V, F, _, hv, hf, hs⟩ := hu x hx
    obtain ⟨n, hn⟩ := (hf.image Prod.snd).exists_notMem
    exact ⟨leaf (x, n), hs (leaf_mem.mpr ⟨hv, fun h ↦ hn (mem_image_of_mem _ h)⟩), by simp⟩
  exact ⟨leaf p, hx, by simp⟩

private theorem open_off_base (z : FiniteLeafExtension X) (hz : z ∉ range base) :
    IsOpen ({z} : Set (FiniteLeafExtension X)) := by
  cases z with
  | base x => exact (hz (mem_range_self _)).elim
  | leaf p => exact (clopen_leaf p).isOpen

/-- Every private sequence extension has dense isolated points. -/
theorem denseIsolated : DenseIsolatedPoints (FiniteLeafExtension X) :=
  dense_leaves.mono fun z hz ↦ open_off_base z hz

/-- Nodec holds precisely when the original space is discrete. -/
theorem nodec_iff : NodecSpace (FiniteLeafExtension X) ↔ DiscreteTopology X :=
  NodecSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

/-- Submaximality holds precisely when the original space is discrete. -/
theorem submaximal_iff : SubmaximalSpace (FiniteLeafExtension X) ↔ DiscreteTopology X :=
  SubmaximalSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

/-- The half separation axiom on a private sequence extension. -/
theorem tHalf_iff : THalfSpace (FiniteLeafExtension X) ↔ T1Space X :=
  THalfSpace.iff_of_isClosedEmbedding embedding dense_leaves open_off_base

/-- A private sequence extension is separable precisely when the original space is countable. -/
theorem separable_iff :
    TopologicalSpace.SeparableSpace (FiniteLeafExtension X) ↔ Countable X := by
  constructor
  · intro ⟨D, hDc, hDd⟩
    have hmem : ∀ x : X, leaf (x, 0) ∈ D := fun x ↦ by
      obtain ⟨z, hz, hzD⟩ := hDd.inter_open_nonempty {leaf (x, 0)} (clopen_leaf (x, 0)).isOpen
        ⟨leaf (x, 0), rfl⟩
      exact (mem_singleton_iff.mp hz) ▸ hzD
    have : Countable D := hDc.to_subtype
    exact Function.Injective.countable (f := fun x : X ↦ (⟨leaf (x, 0), hmem x⟩ : D))
      fun x y h ↦ (Prod.mk.inj (FiniteLeafExtension.leaf.inj (congrArg Subtype.val h))).1
  · intro _
    infer_instance

end TopologyByExample.FiniteLeafExtension
