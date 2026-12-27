/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Totally disconnected subsets have empty interior

A point of the interior of a totally disconnected set has a singleton
component in that interior. In a locally connected ambient space the
point must therefore be isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {s : Set X}

/-- Every interior point of a totally disconnected set is isolated if
the surrounding space is locally connected. -/
theorem isOpen_singleton_of_mem_interior_of_isTotallyDisconnected
    [LocallyConnectedSpace X] (hs : IsTotallyDisconnected s)
    {x : X} (hx : x ∈ interior s) : IsOpen ({x} : Set X) := by
  have h := hs _ ((connectedComponentIn_subset (interior s) x).trans interior_subset)
    isPreconnected_connectedComponentIn
  rw [← (subsingleton_iff_singleton (mem_connectedComponentIn hx)).mp h]
  exact isOpen_interior.connectedComponentIn

/-- In a locally connected space without isolated points every totally
disconnected subset has empty interior. -/
theorem interior_eq_empty_of_isTotallyDisconnected [LocallyConnectedSpace X]
    [∀ x : X, NeBot (𝓝[≠] x)] (hs : IsTotallyDisconnected s) : interior s = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr (fun x hx ↦ ?_)
  exact (NeBot.ne (inferInstance : NeBot (𝓝[≠] x))) ((isOpen_singleton_iff_punctured_nhds x).mp
    (isOpen_singleton_of_mem_interior_of_isTotallyDisconnected hs hx))

/-- An embedding into a totally disconnected space forces the subset
to be totally disconnected. -/
theorem isTotallyDisconnected_of_embedding {Y : Type*} [TopologicalSpace Y]
    [TotallyDisconnectedSpace Y] {f : s → Y} (hf : IsEmbedding f) :
    IsTotallyDisconnected s :=
  totallyDisconnectedSpace_subtype_iff.mp
    (hf.isTotallyDisconnected_range.mp (isTotallyDisconnected_of_totallyDisconnectedSpace _))

end TopologyByExample
