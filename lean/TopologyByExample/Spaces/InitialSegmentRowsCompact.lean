/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialSegmentRowsCovers
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# A diagonal against selections from compact covers

A compact set is bounded on each row. Every sequence choosing one
point from every row converges to every point. Choosing a point missed
in row n defeats a finite selection made in the nth cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.InitialSegmentRows

open CoverGames

/-- The cuts of one row form a cover of all compact subsets, with no full member. -/
theorem cut_legal (i : ℕ) : Legal .compact (range (cut i)) := by
  refine ⟨range_nonempty _, forall_mem_range.mpr (open_cut i), fun _ ↦ ?_, ?_⟩
  · rintro ⟨m, hm⟩
    have hx : (⟨i, m⟩ : Space) ∈ cut i m := hm.ge (mem_univ _)
    exact lt_irrefl m (hx rfl)
  · intro K hk
    have hm : Monotone (cut i) := fun _ _ h _ h' e ↦ lt_of_lt_of_le (h' e) h
    have hc : K ⊆ ⋃ m, cut i m := fun x _ ↦ mem_iUnion.mpr
      ⟨x.col+1, fun _ ↦ Nat.lt_succ_self x.col⟩
    obtain ⟨m, hs⟩ := IsCompact.elim_directed_cover hk _ (open_cut i) hc hm.directed_le
    exact ⟨_, mem_range_self m, hs⟩

/-- A sequence taking its ith term from row i converges to every point. -/
theorem tendsto_diagonal (f : ℕ → ℕ) (x : Space) :
    Tendsto (fun i ↦ (⟨i, f i⟩ : Space)) atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  obtain ⟨n, hn⟩ := hu.2 ⟨x, hx⟩
  exact (eventually_ge_atTop n).mono fun i hi ↦ hn i hi (f i)

/-- A diagonal choice produces a compact set not captured by any chosen member. -/
theorem not_kMenger : ¬ Wins .compact .fin .sequence Space := by
  intro h
  let U : ℕ → Set (Set Space) := fun i ↦ range (cut i)
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hs, hc⟩ := hF U cut_legal
  have hm (i : ℕ) : ∃ j : ℕ, (⟨i, j⟩ : Space) ∉ ⋃₀ F U i := by
    refine misses (hs i).2 fun V hv ↦ ?_
    obtain ⟨m, rfl⟩ := (hs i).1 hv
    exact ⟨m, subset_rfl⟩
  choose f hf using hm
  have hk := (tendsto_diagonal f ⟨0, 0⟩).isCompact_insert_range
  obtain ⟨V, hv, he⟩ := hc _ hk
  obtain ⟨i, hi⟩ := mem_iUnion.mp hv
  exact hf i (mem_sUnion.mpr ⟨V, hi, he (mem_insert_of_mem _ (mem_range_self i))⟩)

end TopologyByExample.InitialSegmentRows
