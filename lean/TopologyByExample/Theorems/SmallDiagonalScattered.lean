/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalCountability
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Scattered spaces with a small diagonal

In a regular Lindelöf space with a small diagonal, the points without
a countable neighbourhood form a set with no relatively isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X]

private theorem countable_closed {F : Set X} (hc : IsClosed F)
    (h : ∀ x ∈ F, ∃ S ∈ 𝓝 x, S.Countable) : F.Countable := by
  choose! S hS hs using h
  obtain ⟨t, ht, htf, hcov⟩ := hc.isLindelof.elim_nhds_subcover S hS
  exact (ht.biUnion fun x hx ↦ hs x (htf x hx)).mono hcov

/-- The condensation point obstruction for scattered spaces. -/
theorem countable_of_scattered [RegularSpace X] [ScatteredSpace X] (h : SmallDiagonal X) :
    Countable X := by
  by_contra hn
  let K := {x : X | ¬ ∃ S ∈ 𝓝 x, S.Countable}
  have hK : K.Nonempty := by
    by_contra hk
    exact hn (countable_univ_iff.mp (countable_closed isClosed_univ fun x _ ↦
      by_contra fun hx ↦ hk ⟨x, hx⟩))
  obtain ⟨x, hx, V, hv, hi⟩ := ScatteredSpace.exists_isolated hK
  obtain ⟨F, hf, hc, hfv⟩ := exists_mem_nhds_isClosed_subset hv
  apply hx
  refine ⟨F, hf, countable_of_remainder h (x := x) fun U ho hu ↦ ?_⟩
  refine countable_closed (hc.sdiff ho) fun y hy ↦ ?_
  by_contra hyk
  have he : y = x := hi ⟨hfv hy.1, hyk⟩
  exact hy.2 (he.symm ▸ hu)

end TopologyByExample.SmallDiagonal
