/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Tracks
public import TopologyByExample.Theorems.PathToArc

/-!
# Arc connectedness of the bridged Hawaiian earring

Every two points can be joined in a Hausdorff subspace. A route
in that subspace contains an embedded arc between its endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- A bridge and an ordinary point admit a Hausdorff path through the origin. -/
theorem mixed (n : ℕ) (y : HawaiianEarring) :
    ∃ S : Set Space, T2Space S ∧ JoinedIn S (link n) (row.base y) := by
  obtain ⟨j, B, hr⟩ := remote n y
  obtain ⟨i, hi, hn⟩ : ∃ i ∈ ends n, i ≠ j := by
    by_cases h : circle n = j
    · exact ⟨_, .inr rfl, h ▸ (separate n).symm⟩
    exact ⟨_, .inl rfl, h⟩
  obtain ⟨A, ha⟩ := branch n hi
  exact ⟨_, single_branch ha hr hn, (ha.joins.mono subset_union_left).trans
    (hr.joins.symm.mono subset_union_right)⟩

theorem two {m n : ℕ} (hn : m ≠ n) :
    ∃ S : Set Space, T2Space S ∧ JoinedIn S (link m) (link n) := by
  obtain ⟨i, hi, hi'⟩ := other_circle hn
  obtain ⟨j, hj, hj'⟩ := other_circle hn.symm
  obtain ⟨A, ha⟩ := branch m hi
  obtain ⟨B, hb⟩ := branch n hj
  exact ⟨_, double_branch ha hb hi' hj', (ha.joins.mono subset_union_left).trans
    (hb.joins.symm.mono subset_union_right)⟩

theorem routes (x y : Space) (hn : x ≠ y) :
    ∃ S : Set Space, T2Space S ∧ JoinedIn S x y := by
  rcases x with x | ⟨⟨⟩, m⟩ <;> rcases y with y | ⟨⟨⟩, n⟩
  · obtain ⟨p⟩ := PathConnectedSpace.joined x y
    exact ⟨_, row.open_base.isEmbedding.toHomeomorph.symm.isEmbedding.t2Space,
      p.map row.open_base.continuous, fun t ↦ mem_range_self (p t)⟩
  · obtain ⟨S, hs, h⟩ := mixed n x
    exact ⟨S, hs, h.symm⟩
  · exact mixed m y
  exact two fun he ↦ hn (congrArg link he)

theorem arcs : ArcConnectedSpace Space := by
  refine ⟨fun x y hn ↦ ?_⟩
  obtain ⟨S, hs, h⟩ := routes x y hn
  obtain ⟨p⟩ := h.joined_subtype
  obtain ⟨q, hq, -⟩ := PathLoopErasure.path_contains_injective p
    (fun he ↦ hn (congrArg Subtype.val he))
  exact ⟨q.map continuous_subtypeVal, IsEmbedding.subtypeVal.comp
    (q.continuous.isClosedEmbedding hq).isEmbedding⟩

end BridgedEarring

end TopologyByExample.LineBridges
