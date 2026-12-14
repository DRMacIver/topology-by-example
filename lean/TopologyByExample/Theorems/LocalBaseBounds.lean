/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Local bases from components and common specializations

In the locally connected zero-dimensional case, the components themselves form a
locally finite basis. In the ultraconnected case, look at the basic neighbourhoods
of a single point. Among these, the ones meeting only finitely many members of
a given locally finite family already cover the space.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.LocalBaseBounds

variable {X : Type*} [TopologicalSpace X]

section Components

variable [LocallyConnectedSpace X] [ZeroDimensionalSpace X]

omit [LocallyConnectedSpace X] in
private theorem component_subset {x : X} {U : Set X} (hx : x ∈ U) (hu : IsOpen U) :
    connectedComponent x ⊆ U := by
  obtain ⟨V, hv, hxv, hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx hu
  exact (hv.connectedComponent_subset hxv).trans hs

/-- The distinct connected components form a locally finite basis. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase X := by
  let B := range (connectedComponent (α := X))
  refine ⟨fun _ ↦ B, ?_, fun _ x ↦ ?_⟩
  · rw [iUnion_const]
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hu ↦
      ⟨connectedComponent x, mem_range_self x, mem_connectedComponent, component_subset hx hu⟩
    rintro _ ⟨x, rfl⟩
    exact isOpen_connectedComponent
  · refine ⟨connectedComponent x, isOpen_connectedComponent.mem_nhds mem_connectedComponent, ?_⟩
    refine (finite_singleton (⟨connectedComponent x, mem_range_self x⟩ : B)).subset ?_
    rintro ⟨_, y, rfl⟩ ⟨z, hz, hx⟩
    exact Subtype.ext ((connectedComponent_eq hz).trans (connectedComponent_eq hx).symm)

/-- Every open set is already closed. -/
theorem extremallyDisconnected : ExtremallyDisconnected X where
  open_closure U hu := by
    have hc : IsClosed U := by
      apply isClosed_of_closure_subset
      intro x hx
      obtain ⟨y, hy, hyu⟩ :=
        mem_closure_iff.mp hx _ isOpen_connectedComponent mem_connectedComponent
      exact component_subset hyu hu ((connectedComponent_eq hy) ▸ mem_connectedComponent)
    rwa [hc.closure_eq]

end Components

/-- Each layer of the basis has only countably many nonempty members. -/
theorem secondCountable [SigmaLocallyFiniteBase X] [UltraconnectedSpace X] :
    SecondCountableTopology X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  apply hb.sdiff_empty.secondCountableTopology
  rcases isEmpty_or_nonempty X with h | hp
  · exact to_countable _
  obtain ⟨p⟩ := hp
  let U := {u ∈ ⋃ n, B n | p ∈ u}
  have hc : U.Countable := by
    apply (countable_iUnion fun n ↦ ((hf n).point_finite p).countable.image Subtype.val).mono
    rintro u ⟨hu, hp⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact mem_iUnion.mpr ⟨n, ⟨u, hn⟩, hp, rfl⟩
  let hits (n : ℕ) (u : Set X) := {b : B n | ((b : Set X) ∩ u).Nonempty}
  have hcount (n : ℕ) :
      (⋃ u ∈ {u ∈ U | (hits n u).Finite}, Subtype.val '' hits n u).Countable :=
    (hc.mono (sep_subset _ _)).biUnion fun _ h ↦ h.2.countable.image _
  apply (countable_iUnion hcount).mono
  rintro s ⟨hs, hne⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hne
  obtain ⟨z, hp, hz⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p y
  obtain ⟨V, hv, hfin⟩ := hf n z
  obtain ⟨u, hub, hzu, huv⟩ := hb.mem_nhds_iff.mp hv
  have ho := hb.isOpen hub
  have hu : u ∈ U := ⟨hub, (specializes_iff_mem_closure.mpr hp).mem_open ho hzu⟩
  have hfu : (hits n u).Finite := hfin.subset fun _ h ↦ h.mono (inter_subset_inter_right _ huv)
  exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨u, ⟨hu, hfu⟩, ⟨s, hn⟩,
    ⟨y, hy, (specializes_iff_mem_closure.mpr hz).mem_open ho hzu⟩, rfl⟩⟩

end TopologyByExample.LocalBaseBounds
