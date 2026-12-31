/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CappedTrees

/-!
# Convergence at a cap

For an injective sequence, only countably many terms occur in the union of
the zeroth patches. By excluding longer finite initial segments of an
enumeration, one can choose the patches so that the cap is retained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CappedTrees.Tree

namespace TopologyByExample.CappedTrees

private theorem eventually_ne (s : ℕ → Space) (hs : Function.Injective s) (y : Tree) :
    ∀ᶠ n in atTop, y ≠ (s n).val := by
  by_cases h : ∃ i, y = (s i).val
  · obtain ⟨i, rfl⟩ := h
    exact (eventually_gt_atTop i).mono fun n hn e ↦ hn.ne (hs (Subtype.ext e))
  exact Eventually.of_forall (not_exists.mp h)

private theorem avoid (x : Space) (e : ℕ → Tree) (n : ℕ) :
    ∃ k, ∀ i < n, ¬Leaf (e i) → e i ≠ x.val → e i ∉ patch x.val k := by
  classical
  have aux (i : ℕ) : ∃ m, ¬Leaf (e i) → e i ≠ x.val → e i ∉ patch x.val m := by
    by_cases h : ¬Leaf (e i) ∧ e i ≠ x.val
    · obtain ⟨m, hm⟩ := x.property (e i) h.1 h.2
      exact ⟨m, fun _ _ ↦ hm⟩
    exact ⟨0, fun hi hj ↦ (h ⟨hi, hj⟩).elim⟩
  choose a ha using aux
  refine ⟨(Finset.range n).sup a, ?_⟩
  intro i hi hl he
  exact fun h ↦ ha i hl he
    (patch_anti _ (Finset.le_sup (f := a) (Finset.mem_range.mpr hi)) h)

private theorem exists_good_cap (s : ℕ → Space) (hs : Function.Injective s) :
    ∃ a, Good (cap (fun i ↦ (s i).val) a) := by
  let : Nonempty Tree := ⟨hub⟩
  have hc := countable_iUnion fun i ↦ countable_patch (s i).val 0
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hc
  choose a ha using fun j ↦ avoid (s j) e j
  refine ⟨a, ?_⟩
  intro y hy hne
  have hv : ∀ᶠ j in atTop, y ∉ patch (s j).val (a j) := by
    by_cases h : y ∈ ⋃ i, patch (s i).val 0
    · obtain ⟨i, rfl⟩ := he h
      filter_upwards [eventually_gt_atTop i, eventually_ne s hs (e i)] with j hj he'
      exact ha j i hj hy he'
    exact Eventually.of_forall fun j hj ↦
      h (mem_iUnion.mpr ⟨j, patch_anti _ (Nat.zero_le _) hj⟩)
  obtain ⟨k, hk⟩ := eventually_atTop.mp hv
  refine ⟨k, ?_⟩
  simp only [patch, mem_insert_iff, mem_iUnion]
  rintro (h | h | ⟨j, hj, h⟩)
  · exact hne h
  · exact hy (Or.inl h)
  · exact hk j hj h

/-- Every injective sequence has a limit at one of its caps. -/
theorem converges (s : ℕ → Space) (hs : Function.Injective s) :
    ∃ x, Tendsto s atTop (𝓝 x) := by
  obtain ⟨a, ha⟩ := exists_good_cap s hs
  refine ⟨⟨_, ha⟩, (nhds_basis _).tendsto_right_iff.mpr fun k _ ↦ ?_⟩
  refine (eventually_ge_atTop k).mono fun j hj ↦ ?_
  exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨j, hj, mem_patch _ _⟩))

theorem limitPointCompact (S : Set Space) (hS : S.Infinite) : ∃ x, AccPt x (𝓟 S) := by
  let s : ℕ → Space := fun i ↦ (hS.natEmbedding _ i).val
  have hs : Function.Injective s := Subtype.val_injective.comp (hS.natEmbedding _).injective
  obtain ⟨x, hx⟩ := converges s hs
  refine ⟨x, accPt_iff_nhds.mpr ?_⟩
  intro U hU
  obtain ⟨j, hj, he⟩ := (Eventually.and (hx.eventually hU) (eventually_ne s hs x.val)).exists
  exact ⟨s j, ⟨hj, (hS.natEmbedding _ j).property⟩, fun h ↦ he (congrArg Subtype.val h.symm)⟩

end TopologyByExample.CappedTrees
