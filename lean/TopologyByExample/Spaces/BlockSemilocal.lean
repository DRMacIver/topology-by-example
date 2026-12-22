/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlockAlternating
public import TopologyByExample.Spaces.BlockShiftLabels
public import TopologyByExample.Theorems.LocalHomotopy
public import Mathlib.Topology.IsLocalHomeomorph
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.RatioCompact
import TopologyByExample.Theorems.RatioContraction

/-!
# Semilocal contractibility of orbits of block labellings

Compact neighbourhoods contract in the whole covering space. Restrict
such a contraction to a chart and project it to the base to contract
the inclusion of a neighbourhood of the orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

namespace LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- At each point choose a compact neighbourhood whose inclusion contracts. -/
theorem semi_of_null_inclusions [WeaklyLocallyCompactSpace X]
    (h : ∀ {K : Set X}, IsCompact K → (ContinuousMap.subtypeVal K).Nullhomotopic) :
    SemiContractible X := by
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨K, hx, h hk⟩

/-- A surjective local homeomorphism carries semilocal contractibility to its target. -/
theorem SemiContractible.of_surjective_localHomeomorph {p : X → Y} (h : SemiContractible X)
    (hp : IsLocalHomeomorph p) (hs : Function.Surjective p) : SemiContractible Y := by
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hu, hc⟩ := h x
  obtain ⟨e, hx, rfl⟩ := hp x
  let V := U ∩ e.source
  have hv : V ∈ 𝓝 x := inter_mem hu (e.open_source.mem_nhds hx)
  refine ⟨e '' V, hp.isOpenMap.image_mem_nhds hv, ?_⟩
  let g := e.homeomorphOfImageSubsetSource (show V ⊆ e.source from inter_subset_right) rfl
  have hV := hc.comp_left (ContinuousMap.inclusion (show V ⊆ U from inter_subset_left))
  convert! (hV.comp_right ⟨e, hp.continuous⟩).comp_left g.symm.toContinuousMap using 1
  ext z
  exact (congrArg Subtype.val (g.apply_symm_apply z)).symm

end LocalHomotopy

/-- Compact neighbourhoods upstairs and covering charts give semilocal
contractibility for orbits of block words over any finite group. -/
theorem CompactBlocks.semiContractible {G : Type*} [Group G] [Finite G] :
    LocalHomotopy.SemiContractible (CompactBlocks.Space G) := by
  have : LocallyCompactSpace (CompactBlocks.Total G) := CompactBlocks.total_locallyCompact
  have hs : LocalHomotopy.SemiContractible (CompactBlocks.Total G) :=
    LocalHomotopy.semi_of_null_inclusions CompactBlocks.nullhomotopic
  exact hs.of_surjective_localHomeomorph
    CompactBlocks.quotient_covering.isCoveringMap.isLocalHomeomorph
    CompactBlocks.quotient_covering.surjective

/-- The same construction applies to the alternating group on five letters. -/
theorem BlockAlternating.semiContractible : LocalHomotopy.SemiContractible BlockAlternating.Space :=
  CompactBlocks.semiContractible

/-- Compact neighbourhoods in the ratio model work even for infinite countable groups. -/
theorem RatioBlocks.semiContractible {G : Type*} [Group G] [Countable G] :
    LocalHomotopy.SemiContractible (RatioBlocks.Space G) := by
  have : LocallyCompactSpace (RatioBlocks.Total G) := RatioBlocks.total_locallyCompact
  have hs : LocalHomotopy.SemiContractible (RatioBlocks.Total G) :=
    LocalHomotopy.semi_of_null_inclusions RatioBlocks.nullhomotopic
  exact hs.of_surjective_localHomeomorph
    RatioBlocks.quotient_covering.isCoveringMap.isLocalHomeomorph
    RatioBlocks.quotient_covering.surjective

/-- Compact neighbourhoods upstairs also contract for the shift group. -/
theorem BlockShiftLabels.semiContractible :
    LocalHomotopy.SemiContractible BlockShiftLabels.Space := by
  have := Copies.Gates.countable
  exact RatioBlocks.semiContractible

end TopologyByExample
