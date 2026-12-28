/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Spaces.LeafBundle008
public import TopologyByExample.Theorems.OmegaResolvable
import all TopologyByExample.Spaces.LeafBundle008

/-!
# Dense rows of the space of partial selectors

Every nonempty open set contains the common limit of the positive
rows, hence all but finitely many points of each such row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectorTopology

private theorem hub_mem {U : Set Point} (hu : IsOpen U) (hn : U.Nonempty) : hub ∈ U := by
  obtain ⟨F, hf, _, hs⟩ := (show OpenPred U from hu).1 hn
  by_contra h
  obtain ⟨B, hb, hm⟩ := hs (show hub ∈ Uᶜ from h)
  exact (good.1 B (hf hb)).1 hm

/-- Every nonempty open set contains the hub. -/
theorem hyperconnected : PreirreducibleSpace Point := by
  refine (preirreducibleSpace_iff_open_dense _).mpr fun U hu hn ↦
    dense_iff_inter_open.mpr fun V hv hm ↦ ?_
  exact ⟨hub, hub_mem hv hm, hub_mem hu hn⟩

/-- The positive rows are pairwise disjoint and dense. -/
theorem omegaResolvable : OmegaResolvableSpace Point := by
  refine ⟨line, fun n ↦ dense_iff_inter_open.mpr fun U hu hn ↦ ?_, ?_⟩
  · have hi : (line n).Infinite := by
      let f (m : ℕ) : Point := ⟨n + 1, m⟩
      have hf : Function.Injective f := fun _ _ h ↦ congrArg Point.slot h
      exact (infinite_range_of_injective hf).mono
        (range_subset_iff.mpr fun _ ↦ rfl)
    obtain ⟨x, hx, hx'⟩ := (hi.sdiff (line_limit n _ (hu.mem_nhds (hub_mem hu hn)))).nonempty
    exact ⟨x, by_contra fun h ↦ hx' ⟨hx, h⟩, hx⟩
  · intro i j hij
    refine disjoint_left.mpr fun p hi hj ↦ ?_
    exact hij (Nat.succ.inj ((show p.row = i + 1 from hi).symm.trans hj))

/-- The array still has distinct points after finite deletions are allowed. -/
theorem refined_nontrivial : Nontrivial (CofiniteRefinement Point) :=
  CofiniteRefinement.equiv.nontrivial

end TopologyByExample.SelectorTopology
