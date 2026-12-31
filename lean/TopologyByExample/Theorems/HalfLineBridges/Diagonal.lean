/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Perfect
public import TopologyByExample.Theorems.HalfLineBridges.OpenFamily

/-!
# The small diagonal test on the closed copy of the centres

The circles are metrizable open Fσ subspaces of the ambient
space. Hence they do not obstruct a small diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} [TopologicalSpace X]

/-- Open subsets away from the centres are Fσ in the whole space,
without a perfectness assumption on the space of centres. -/
theorem open_away [T1Space X] (T : Layout X) [Countable T.leaf] (h : Realizes T)
    {U : Set (Space T)} (ho : IsOpen U) (hu : U ⊆ (range (embed T))ᶜ) : IsGδ Uᶜ := by
  have := t1 T
  let S := U \ exceptions T
  have hr : ∀ y ∈ S, RegularPoint y ∧ y ∉ Uᶜ :=
    fun _ hy ↦ ⟨outside T h (hu hy.1) hy.2, fun hn ↦ hn hy.1⟩
  obtain ⟨V, hv, hv', hd⟩ := regular_part (remainder_small T
    (show S ⊆ _ from fun _ hy ↦ hu hy.1)) ho.isClosed_compl hr
  have he : Uᶜ = V ∩ (exceptions T ∩ U)ᶜ := by
    ext y
    constructor
    · exact fun hy ↦ ⟨hv' hy, fun hh ↦ hy hh.2⟩
    exact fun hy hy' ↦ disjoint_left.mp hd ⟨hy', fun hh ↦ hy.2 ⟨hh, hy'⟩⟩ hy.1
  rw [he]
  exact hv.inter ((exceptions_countable T).mono inter_subset_left).isGδ_compl

private theorem circle_diagonal : SmallDiagonal Loop :=
  SmallDiagonal.of_gdelta isClosed_diagonal.isGδ

/-- Smallness of the diagonal is determined by the closed copy of the centres. -/
theorem diagonal [T1Space X] (T : Layout X) [Countable T.leaf] (h : Realizes T) :
    SmallDiagonal (Space T) ↔ SmallDiagonal X := by
  refine ⟨SmallDiagonal.of_injective (embedding T h).continuous (embedding T h).injective, ?_⟩
  intro hs
  let f (n : ℕ) := if n = 0 then blocks T else bridges T
  have he (n) : IsOpenEmbedding (f n) := by
    unfold f
    split
    · exact open_blocks T
    · exact open_bridges T
  have hc : ⋃ n, range (f n) = (range (embed T))ᶜ := by
    rw [complement]
    refine Subset.antisymm (iUnion_subset fun n ↦ ?_) (union_subset ?_ ?_)
    · unfold f
      split
      · exact subset_union_left
      · exact subset_union_right
    · exact subset_iUnion (fun n ↦ range (f n)) 0
    · exact subset_iUnion (fun n ↦ range (f n)) 1
  refine Partition.open_sets (fun n ↦ range (f n)) (fun n ↦ (he n).isOpen_range)
    (fun n ↦ open_away T h (he n).isOpen_range
      (hc ▸ subset_iUnion (fun k ↦ range (f k)) n))
    (fun n ↦ (SmallDiagonal.invariant (he n).isEmbedding.toHomeomorph).mp circle_diagonal) ?_
  rw [hc, compl_compl]
  exact (SmallDiagonal.invariant (embedding T h).isEmbedding.toHomeomorph).mp hs

end Bands

end TopologyByExample.HalfLineBridges
