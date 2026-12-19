/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.MinimalSeparation
import all TopologyByExample.Theorems.MinimalSeparation

/-!
# Splicing injective paths in pseudonormal spaces

If every point closure contains a nonempty countable closed set, pseudonormality
separates points with disjoint closures by neighbourhoods with disjoint closures.
This is enough to splice paths in a locally injectively path connected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.MinimalSeparation

variable {X : Type*} [TopologicalSpace X] [PseudonormalSpace X]

/-- Separate the first point from the closure of the second, then the second point
from the closure of the first neighbourhood. -/
theorem isClosed_closureInter (h : SmallTests X) :
    IsClosed {q : X × X | (closure {q.1} ∩ closure {q.2}).Nonempty} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨x, y⟩ hxy
  have hd : Disjoint (closure ({x} : Set X)) (closure ({y} : Set X)) :=
    disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hxy)
  obtain ⟨U, hu, hx, hU⟩ :=
    separate h isClosed_closure isClosed_closure hd ⟨x, subset_closure rfl⟩
  obtain ⟨V, hv, hy, hV⟩ :=
    separate h isClosed_closure isClosed_closure hU.symm ⟨y, subset_closure rfl⟩
  refine ⟨U ×ˢ V, ?_, hu.prod hv, hx, hy⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩ ⟨z, hza, hzb⟩
  exact disjoint_left.mp hV (closure_mono (singleton_subset_iff.mpr hb) hzb)
    (closure_mono (singleton_subset_iff.mpr ha) hza)

variable [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X]

/-- A connected, locally injectively path connected pseudonormal space with small
closed test sets is injectively path connected. -/
theorem paths (h : SmallTests X) : InjectivelyPathConnectedSpace X :=
  injectivelyPathConnectedSpace_of_isClosed_closureInter (isClosed_closureInter h)

/-- Submetacompactness and T₀ give a closed point in every point closure. -/
theorem paths_submetacompact [T0Space X] [SubmetacompactSpace X] :
    InjectivelyPathConnectedSpace X :=
  paths (tests isCompact_closure_singleton_of_submetacompact small_t0)

/-- Countable metacompactness together with the meta-Lindelöf property also suffices. -/
theorem paths_meta [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X] :
    InjectivelyPathConnectedSpace X :=
  paths (tests isCompact_closure_singleton_of_meta_countablyMetacompact small_t0)

/-- D-spaces admit singleton tests without any separation axiom. -/
theorem paths_dSpace (hd : VanDouwenDSpace X) : InjectivelyPathConnectedSpace X :=
  paths (dtest hd)

end TopologyByExample.MinimalSeparation
