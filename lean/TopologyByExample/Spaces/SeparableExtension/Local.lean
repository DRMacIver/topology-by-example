/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Algebra
import all TopologyByExample.Spaces.SeparableExtension.Algebra

/-!
# Simple connectivity and compact neighbourhoods in the extension

Loops in the strongly connected extension lift to the finer topology.
For compact neighbourhoods, the added points can all be covered by a
single open set containing the chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SeparableExtension

open Point

variable {X : Type} [TopologicalSpace X] (o : X)

/-- Simple connectivity passes to the strongly connected extension. -/
theorem simplyConnected (h : SimplyConnectedSpace X) : SimplyConnectedSpace (Point o false) := by
  have : SimplyConnectedSpace (Point o true) := (equiv o).simplyConnectedSpace_iff.mp h
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨(forget o).surjective.pathConnectedSpace (continuous_forget o), ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := (forget o).surjective y
  have : Subsingleton (FundamentalGroup (Point o false) (forget o x)) :=
    (bijective o x).surjective.subsingleton
  intro p
  have hp : FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p) = 1 :=
    Subsingleton.elim _ _
  exact Path.Homotopic.Quotient.eq.mp (congrArg CategoryTheory.End.asHom hp)

private theorem compact_extras :
    IsCompact (insert (old o) (range extra) : Set (Point o false)) := by
  refine isCompact_of_finite_subcover fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  rcases hy with rfl | ⟨t, rfl⟩
  · exact hi
  · exact (show Good _ from hu i).2.1 hi t

/-- A compact neighbourhood in the original space can be enlarged by the
chosen point and all added points. -/
theorem weaklyLocallyCompact (h : WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace (Point o false) := by
  constructor
  rintro (x | t)
  · obtain ⟨K, hk, hx⟩ := h.exists_compact_mem_nhds x
    have hc : Continuous (old : X → Point o false) :=
      continuous_def.mpr fun _ hu ↦ (show Good _ from hu).1
    refine ⟨_, (hk.image hc).union (compact_extras o), ?_⟩
    obtain ⟨U, hu, ho, hxu⟩ := mem_nhds_iff.mp hx
    let V : Set (Point o false) := old '' U ∪ range extra
    have hv : IsOpen V := by
      change Good V
      refine ⟨?_, fun _ t ↦ .inr (mem_range_self t), fun _ _ _ ↦ ?_⟩
      · rwa [show old ⁻¹' V = U by ext; simp [V]]
      · rw [show extra ⁻¹' Vᶜ = ∅ by ext; simp [V]]
        exact countable_empty
    exact Filter.mem_of_superset (hv.mem_nhds (.inl (mem_image_of_mem old hxu)))
      (union_subset_union (image_mono hu) (subset_insert _ _))
  · exact ⟨_, isCompact_singleton, (open_extra t).mem_nhds rfl⟩

end TopologyByExample.SeparableExtension
