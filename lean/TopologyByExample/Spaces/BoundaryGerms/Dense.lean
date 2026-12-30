/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Push
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.QuasiRegular

/-!
# Dense compact subsets and small closed neighbourhoods

The ordinary square witnesses compact boundedness.
To find a smaller open set with closure in a prescribed
nonempty open set, work off the Cantor set and pull back.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

theorem dense_compact : IsCompact (range square.old) ∧ Dense (range square.old) :=
  ⟨isCompact_range square.old_open.continuous, old_dense⟩

theorem compact_bounded : CompactBoundedSpace Square :=
  CompactBoundedSpace.of_compact_dense (isCompact_range square.old_open.continuous) old_dense

theorem quasi_regular : QuasiRegularSpace Square := by
  intro U hu hn
  let V := square.project '' U ∩ (range square.place)ᶜ
  have hv : IsOpen V :=
    (square.local_homeomorph.isOpenMap _ hu).inter closed_locus.isOpen_compl
  have hm : V.Nonempty := dense_complement.inter_open_nonempty _
    (square.local_homeomorph.isOpenMap _ hu) (hn.image _)
  obtain ⟨W, hw, ⟨x, hx⟩, hs⟩ := QuasiRegularSpace.of_regular V hv hm
  refine ⟨_, hw.preimage square.continuous_project, ⟨square.old x, hx⟩,
    (closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage square.continuous_project)).trans ?_⟩
  intro z hz
  obtain ⟨⟨y, hy, he⟩, ht⟩ := hs hz
  exact (show y = z from square.simple _ ht he rfl) ▸ hy

end TopologyByExample.BoundaryGerms
