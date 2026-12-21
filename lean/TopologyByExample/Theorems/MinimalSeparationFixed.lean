/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalSeparation
public import TopologyByExample.Theorems.PseudonormalPaths
public import TopologyByExample.Theorems.StickyApplications
import all TopologyByExample.Theorems.MinimalSeparation
import Mathlib.Tactic.TypeStar

/-!
# Separation and path splicing in pseudonormal spaces with the fixed-point property

Every space with the fixed-point property admits a closed specialisation below
each point. This supplies singleton closed test sets for `MinimalSeparation`,
yielding local relative compactness from weak local compactness and global
injective path connectedness from connected local injective path connectedness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MinimalSeparationFixed

variable {X : Type*} [TopologicalSpace X] [PseudonormalSpace X] [FixedPointProperty X]

omit [PseudonormalSpace X] in
private theorem smallTests : MinimalSeparation.SmallTests X := by
  intro x
  obtain ⟨y, hxy, hy⟩ := FixedPointProperty.closed_specialization x
  exact ⟨{y}, singleton_nonempty y, countable_singleton y, hy,
    singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hxy)⟩

/-- A compact neighbourhood of a closed specialisation gives a compact closed
neighbourhood of the original point. -/
theorem locallyRelativelyCompact [WeaklyLocallyCompactSpace X] :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨y, hxy, hy⟩ := FixedPointProperty.closed_specialization x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds y
  have hi := mem_interior_iff_mem_nhds.mpr hn
  obtain ⟨U, V, ho, hv, hu, htV, hUV⟩ := PseudonormalSpace.out (countable_singleton y)
    hy isOpen_interior.isClosed_compl (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hi))
  refine ⟨U, ho, hxy.mem_open ho (hu rfl), hk.of_isClosed_subset isClosed_closure ?_⟩
  have hsub : closure U ⊆ Vᶜ := closure_minimal
    (fun _ h' ↦ disjoint_left.mp hUV h') hv.isClosed_compl
  exact fun _ hz ↦ interior_subset (not_not.mp fun h' ↦ hsub hz (htV h'))

/-- Connected locally injectively path connected pseudonormal spaces with the
fixed-point property are injectively path connected. -/
theorem injectivelyPathConnected [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X :=
  MinimalSeparation.paths smallTests

end TopologyByExample.MinimalSeparationFixed
