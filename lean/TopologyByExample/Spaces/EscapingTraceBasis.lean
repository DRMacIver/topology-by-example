/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceClosure
public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Clopen bases and scatteredness

The extra points have clopen neighbourhood bases. They also form a
discrete subspace after the isolated integers are removed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem zero_dimensional (hb : IsTopologicalBasis {V ∈ M.core.base | IsClosed V}) :
    ZeroDimensionalSpace M.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (fun _ hv ↦ hv)
    (isTopologicalBasis_of_isOpen_of_nhds (s := {V : Set M.Space | IsClopen V})
      (fun _ hv ↦ hv.2) ?_)
  rintro (x | n | a) U hp hu
  · obtain ⟨j, k, hx, ht⟩ := patch_of_open hu hp
    obtain ⟨V, hv, hx', hj⟩ := hb.exists_subset_of_mem_open hx (M.core.basis.isOpen j.property)
    let i : M.core.base := ⟨V, hv.1⟩
    obtain ⟨l, hl⟩ := patch_inside (M := M) (i := i) (j := j) hj k
    exact ⟨M.patch i l, M.patch_clopen (i := i) hv.2 l, old_patch.mpr hx', hl.trans ht⟩
  · exact ⟨{added n}, ⟨M.singleton_closed n, M.singleton_open n⟩, rfl, singleton_subset_iff.mpr hp⟩
  obtain ⟨k, hk⟩ := tail_of_open hu hp
  exact ⟨_, M.tail_clopen a k, limit_tail.mpr rfl, hk⟩

instance [ScatteredSpace X] : ScatteredSpace M.Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ n, added n ∈ S
  · obtain ⟨n, hn⟩ := h
    exact ⟨added n, hn, _, (M.singleton_open n).mem_nhds rfl, inter_subset_left⟩
  by_cases hl : ∃ a, limit a ∈ S
  · obtain ⟨a, ha⟩ := hl
    refine ⟨limit a, ha, _, (M.tail_open a 0).mem_nhds (limit_tail.mpr rfl), ?_⟩
    rintro (x | n | b) ⟨hp, hq⟩
    · exact (old_tail hp).elim
    · exact (h ⟨n, hq⟩).elim
    exact congrArg limit (limit_tail.mp hp)
  refine ScatteredSpace.exists_isolated_of_isEmbedding M.embedding.isEmbedding ?_ hs
  rintro (x | n | a) hp
  · exact mem_range_self _
  · exact (h ⟨n, hp⟩).elim
  exact (hl ⟨a, hp⟩).elim

theorem scattered_iff : ScatteredSpace M.Space ↔ ScatteredSpace X :=
  ⟨fun _ ↦ ScatteredSpace.of_injective M.old_injective M.old_continuous, fun _ ↦ inferInstance⟩

end TopologyByExample.EscapingTraces.Data
