/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Relations between an ambient space and a subspace

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SubspaceExperiment

variable {X : Type*} [TopologicalSpace X] {Y : Set X}

/-- A dense subset is locally closed precisely when open. -/
theorem locallyClosed_iff_open (hd : Dense Y) : IsLocallyClosed Y ↔ IsOpen Y := by
  refine ⟨?_, IsOpen.isLocallyClosed⟩
  rintro ⟨U, F, ho, hf, eq⟩
  have h : F = univ := eq_univ_of_forall fun x ↦
    closure_minimal (show Y ⊆ F by rw [eq]; exact inter_subset_right) hf (hd x)
  rwa [eq, h, inter_univ]

/-- Closed dense subspaces are the entire space. -/
theorem eq_univ (hc : IsClosed Y) (hd : Dense Y) : Y = univ :=
  hc.closure_eq.symm.trans hd.closure_eq

/-- An open nowhere dense subspace is empty. -/
theorem eq_empty (ho : IsOpen Y) (hn : IsNowhereDense Y) : Y = ∅ :=
  Set.eq_empty_of_subset_empty (hn ▸ interior_maximal subset_closure ho :
    Y ⊆ (∅ : Set X))

/-- Compact ambient spaces give compact closures without separation assumptions. -/
theorem compact_closure [CompactSpace X] (Y : Set X) : IsCompact (closure Y) :=
  isClosed_closure.isCompact

/-- For a dense inclusion compact closure tests compactness of the ambient space. -/
theorem dense_compact (hd : Dense Y) : IsCompact (closure Y) ↔ CompactSpace X := by
  rw [hd.closure_eq, isCompact_univ_iff]

/-- For a closed inclusion compact closure tests compactness of the subspace. -/
theorem closed_compact (hc : IsClosed Y) : IsCompact (closure Y) ↔ CompactSpace Y := by
  rw [hc.closure_eq, isCompact_iff_compactSpace]

/-- Compact subspaces of Hausdorff spaces are closed. -/
theorem closed_of_compact [T2Space X] [CompactSpace Y] : IsClosed Y :=
  (isCompact_iff_compactSpace.mpr inferInstance : IsCompact Y).isClosed

/-- Local compactness descends to locally closed subsets. -/
theorem locallyCompact [LocallyCompactSpace X] (h : IsLocallyClosed Y) :
    LocallyCompactSpace Y := h.locallyCompactSpace

end TopologyByExample.SubspaceExperiment
