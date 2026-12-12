/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableCoreExampleTopology

/-!
# Failure of local compactness in the countable space of rational heights

Every compact set is bounded in height. If it also contained a basic open set,
its missed fibres would determine a cut. The corresponding closed branch meets
the set exactly in the lower sequence, which no single open ray strictly below
the cut covers. Hence no compact set has interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountableCoreExample

/-- Strict lower height rays are open. -/
theorem isOpen_ray (a : ℝ) : IsOpen {x : Point | height x < a} := by
  simpa [basic] using isOpen_basic a ∅ ∅

/-- Each branch is a closed set. -/
theorem isClosed_branch (k : Index) : IsClosed (branch k) := by
  classical
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨_, ?_, isOpen_basic (height x + 1) {k} ∅, ?_⟩
  · exact fun y hy ↦ hy.2.2 k (Finset.mem_singleton_self _)
  · simpa [basic] using hx

/-- A compact set strictly below a height is bounded away from it. -/
theorem bounded_below_cut {K : Set Point} (hK : IsCompact K) {t : ℝ}
    (ht : ∀ x ∈ K, height x < t) : ∃ a < t, ∀ x ∈ K, height x < a := by
  have : Nonempty (Iio t) := ⟨⟨t - 1, sub_lt_self _ zero_lt_one⟩⟩
  let U := fun a : Iio t ↦ {x : Point | height x < a.val}
  have hcov : K ⊆ ⋃ a, U a := by
    intro x hx
    obtain ⟨a, ha, ha'⟩ := exists_between (ht x hx)
    exact mem_iUnion.mpr ⟨⟨a, ha'⟩, ha⟩
  have hd : Directed (· ⊆ ·) U := by
    intro a b
    refine ⟨⟨max a.val b.val, max_lt a.property b.property⟩, ?_, ?_⟩
    · exact fun z h ↦ (show height z < a.val from h).trans_le (le_max_left a.val b.val)
    · exact fun z h ↦ (show height z < b.val from h).trans_le (le_max_right a.val b.val)
  obtain ⟨a, ha⟩ := hK.elim_directed_cover U (fun a ↦ isOpen_ray a.val) hcov hd
  exact ⟨a.val, a.property, fun _ hx ↦ ha hx⟩

/-- The branch selected for a set witnesses its failure of compactness. -/
theorem not_isCompact_carrier (k : Index) : ¬IsCompact k.carrier := by
  intro h
  have ht (x : Point) (hx : x ∈ k.carrier ∩ branch k) : height x < cut k := by
    rcases hx with ⟨hx, (⟨n, rfl⟩ | ⟨n, rfl⟩)⟩
    · exact lower_lt k n
    · exact (upper_notMem k n hx).elim
  obtain ⟨a, ha, hb⟩ := bounded_below_cut (h.inter_right (isClosed_branch k)) ht
  obtain ⟨n, hn⟩ := ((lower_tendsto k).eventually (lt_mem_nhds ha)).exists
  exact (hb (lower k n) ⟨lower_mem k n, Or.inl (mem_range_self _)⟩).not_ge
    (show a < height (lower k n) from hn).le

private theorem exists_bad {K : Set Point} (hK : IsCompact K) : (bad K).Nonempty := by
  have hcov : K ⊆ ⋃ a : ℝ, {x : Point | height x < a} :=
    fun x _ ↦ mem_iUnion.mpr ⟨height x + 1, lt_add_of_pos_right _ zero_lt_one⟩
  have hd : Directed (· ⊆ ·) (fun a : ℝ ↦ {x : Point | height x < a}) :=
    fun a b ↦ ⟨max a b, fun z h ↦ (show height z < a from h).trans_le (le_max_left a b),
      fun z h ↦ (show height z < b from h).trans_le (le_max_right a b)⟩
  obtain ⟨a, ha⟩ := hK.elim_directed_cover _ isOpen_ray hcov hd
  obtain ⟨q, hq, _⟩ := exists_rat_btwn (show a < a + 1 from lt_add_of_pos_right _ zero_lt_one)
  exact ⟨_, q, rfl, 0, fun _ h ↦ hq.not_ge (le_of_lt (ha h))⟩

/-- Every compact subset has empty interior. -/
theorem interior_eq_empty {K : Set Point} (hK : IsCompact K) : interior K = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨_, ⟨a, s, F, rfl⟩, _, hsub⟩ := basis.exists_subset_of_mem_open hx isOpen_interior
  have hbd : BddBelow (bad K) := by
    refine ⟨a, ?_⟩
    rintro _ ⟨q, rfl, i, hi⟩
    by_contra! hq
    obtain ⟨j, hj, hk⟩ := fresh q i s F
    exact hi j (interior_subset (hsub ⟨hq, hj, hk⟩))
  exact not_isCompact_carrier ⟨K, exists_bad hK, hbd⟩ hK

/-- The countable space of rational heights is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace Point := by
  intro h
  obtain ⟨K, hK, hx, _⟩ := exists_compact_subset isOpen_univ (mem_univ (⟨0, 0, 0⟩ : Point))
  rw [interior_eq_empty hK] at hx
  exact hx

end TopologyByExample.CountableCoreExample
