/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Well-ordered bases in products with an Alexandrov space

The least neighbourhood in the Alexandrov factor works in every rectangle
of a decreasing local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.RadialMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A well-ordered local base persists under product with an Alexandrov space. -/
theorem prod_alexandrov [WellBased X] [AlexandrovDiscrete Y] : WellBased (X × Y) := by
  constructor
  rintro ⟨x, y⟩
  obtain ⟨I, _, _, _, B, hb⟩ := WellBased.out x
  refine based (B := fun i ↦ B i ×ˢ nhdsKer {y})
    ⟨hasBasis_iff.mpr ?_, fun _ _ h ↦ prod_mono (hb.antitone h) Subset.rfl⟩
  intro W
  constructor
  · intro hw
    obtain ⟨U, hu, V, hv, h⟩ := mem_nhds_prod_iff.mp hw
    obtain ⟨i, hi⟩ := hb.mem_iff.mp hu
    exact ⟨i, trivial, (prod_mono hi (nhdsKer_singleton_subset_iff_mem_nhds.mpr hv)).trans h⟩
  · rintro ⟨i, -, h⟩
    exact mem_of_superset (prod_mem_nhds (hb.mem_iff.mpr ⟨i, Subset.rfl⟩)
      (nhdsKer_singleton_subset_iff_mem_nhds.mp Subset.rfl)) h

/-- The Alexandrov factor can also come first. -/
theorem alexandrov_prod [AlexandrovDiscrete X] [WellBased Y] : WellBased (X × Y) :=
  (well_iff (Homeomorph.prodComm X Y)).mpr prod_alexandrov

end TopologyByExample.RadialMore
