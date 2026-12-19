/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.RadialMore
import Mathlib.Tactic.TypeStar

/-!
# First countability along paths in well-based spaces

A path leaving the closure of a point provides a countable set
accumulating at that point in an R₀ space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore

/-- An open path component gives either a least neighbourhood or a path leaving
the closure of the singleton. In a well-based R₀ space both cases imply
first countability. -/
theorem WellBased.firstCountable_of_openPathComponents {X : Type*} [TopologicalSpace X]
    [WellBased X] [R0Space X] (h : LocalHomotopy.OpenPathComponents X) :
    FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨s, hs, hp⟩ := h x
  by_cases he : s ⊆ closure {x}
  · rw [R0Space.closure_singleton] at he
    have hb : (𝓝 x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ s) :=
      hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ⟨(), trivial, fun _ hy ↦ mem_ker.mp (he hy) U hu⟩,
        fun ⟨_, _, hu⟩ ↦ mem_of_superset hs hu⟩
    exact hb.isCountablyGenerated
  obtain ⟨y, hy, hxy⟩ := not_subset.mp he
  obtain ⟨p⟩ := mem_pathComponent_iff.mp (hp.mem_pathComponent (mem_of_mem_nhds hs) hy)
  let A := p ⁻¹' closure {x}
  have hA : IsClosed A := isClosed_closure.preimage p.continuous
  have hn : ¬closure Aᶜ ⊆ Aᶜ := by
    intro ha
    have hc : IsClopen A := ⟨hA, isClosed_compl_iff.mp (isClosed_of_closure_subset ha)⟩
    have hz : (0 : unitInterval) ∈ A := by
      change p 0 ∈ closure {x}
      rw [p.source]
      exact subset_closure rfl
    have ho : (1 : unitInterval) ∈ A := by
      rw [hc.eq_univ ⟨_, hz⟩]
      exact mem_univ _
    change p 1 ∈ closure {x} at ho
    rw [p.target] at ho
    exact hxy ho
  obtain ⟨t, ht, ht'⟩ := not_subset.mp hn
  have htx := (specializes_iff_mem_closure.mpr (show p t ∈ closure {x} from
    not_not.mp ht')).symm
  obtain ⟨u, hu, hl⟩ := mem_closure_iff_seq_limit.mp ht
  have hlim := ((p.continuous.tendsto t).comp hl).mono_right htx.nhds_le_nhds
  apply countable_point (WellBased.out x) (countable_range (p ∘ u))
    (mem_closure_of_tendsto hlim (Eventually.of_forall mem_range_self))
  rintro _ ⟨n, rfl⟩
  have hv : p (u n) ∉ (𝓝 x).ker := by
    rw [← R0Space.closure_singleton]
    exact hu n
  rw [mem_ker] at hv
  push Not at hv
  exact hv

end TopologyByExample.RadialMore
