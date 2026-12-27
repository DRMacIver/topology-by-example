/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermTwoLimits
public import TopologyByExample.Spaces.PointwisePermPartitions

/-!
# Testing the supports of two witnesses in each cell

Schedule every coordinate moved by either witness in a cell. If
each cell of a branch contains both witnesses, both sequences of
witnesses converge to the same permutation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem scheduled_plan (hs : d.Supported) (hc : d.ContainsCountable)
    (a b : ℕ → Set d.Space → d.Space) :
    ∃ P : d.Plan, ∀ g,
      (∀ n, a n (d.cell P g n) ∈ d.cell P g n) →
      (∀ n, b n (d.cell P g n) ∈ d.cell P g n) →
      ∃ f : d.Space, Tendsto (fun n ↦ a n (d.cell P g n)) atTop (𝓝 f) ∧
        Tendsto (fun n ↦ b n (d.cell P g n)) atTop (𝓝 f) := by
  classical
  let Q (C) := ⋃ n, moved (d.act (a n C)) ∪ moved (d.act (b n C))
  have hq (C) : (Q C).Countable := countable_iUnion fun _ ↦ (hs _).union (hs _)
  choose L hl using fun C ↦ countable_iff_exists_subset_range.mp (hq C)
  let P : d.Plan := fun C n ↦ (Finset.range n).image (L C)
  refine ⟨P, fun g ha hb ↦ ?_⟩
  let S := ⋃ n, Q (d.cell P g n)
  have hm (n) : moved (d.act (a n (d.cell P g n))) ∪ moved (d.act (b n (d.cell P g n))) ⊆ S :=
    fun _ h ↦ mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨n, h⟩⟩
  refine d.paired_limit hc S (countable_iUnion fun _ ↦ hq _) g _ _
    (fun n ↦ subset_union_left.trans (hm n)) (fun n ↦ subset_union_right.trans (hm n)) ?_
  intro x hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx
  obtain ⟨j, rfl⟩ := hl _ hm
  let n := max m (j + 1)
  have hj : L (d.cell P g m) j ∈ P (d.cell P g m) n :=
    Finset.mem_image_of_mem _ (Finset.mem_range.mpr
      (lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _)))
  filter_upwards [eventually_ge_atTop (n + 1)] with k hk
  have he := d.tested P (le_max_left m (j + 1)) (d.cell_anti P g hk (ha k)) hj
  exact ⟨he.1, he.2, (d.tested P (le_max_left m (j + 1))
    (d.cell_anti P g hk (hb k)) hj).1⟩

theorem witness_plan (hs : d.Supported) (hc : d.ContainsCountable)
    (a b : Set d.Space → d.Space) :
    ∃ P : d.Plan, ∀ g,
      (∀ n, a (d.cell P g n) ∈ d.cell P g n) →
      (∀ n, b (d.cell P g n) ∈ d.cell P g n) →
      ∃ f : d.Space, Tendsto (fun n ↦ a (d.cell P g n)) atTop (𝓝 f) ∧
        Tendsto (fun n ↦ b (d.cell P g n)) atTop (𝓝 f) :=
  d.scheduled_plan hs hc (fun _ ↦ a) (fun _ ↦ b)

end Data

end TopologyByExample.PointwisePerm
