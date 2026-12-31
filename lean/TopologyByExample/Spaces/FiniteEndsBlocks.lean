/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteEndsExpand

/-!
# An ideal separating finite choices from singleton choices

Finite sets of quadratic size along countably many branches ensure
properness after adjoining the entire family. A choice missing the first
n blocks at stage n has at most linear growth on the blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteEnds

variable {M : Set (Set ℕ)}


/-- Finite blocks of quadratic size along infinitely many branches.
The blocks need not be disjoint. -/
structure Blocks (M : Set (Set ℕ)) where
  /-- Marked members of the family. -/
  row : ℕ ↪ M
  /-- A finite set on each visit to a marked member. -/
  D : ℕ → Set ℕ
  contained : ∀ i, D i ⊆ (row i.unpair.1).val
  finite : ∀ i, (D i).Finite
  size : ∀ i, (D i).ncard = (i + 1) * (i + 1)

/-- Every infinite almost disjoint family admits such a block system. -/
theorem blocks (h : IsAlmostDisjointFamily M) (hi : M.Infinite) : Nonempty (Blocks M) := by
  let e := hi.natEmbedding _
  choose D hs hf hc using fun i : ℕ ↦
    (h.infinite_members _ (e i.unpair.1).property).exists_subset_ncard_eq ((i + 1) * (i + 1))
  exact ⟨e, D, hs, hf, hc⟩

namespace Blocks

variable (b : Blocks M)

/-- Sets that meet the blocks in at most linearly many points. -/
def linear : IdealPoint.System ℕ where
  Small S := ∃ c : ℕ, ∀ i : ℕ, (S ∩ b.D i).ncard ≤ c * (i + 1)
  empty := ⟨0, by simp⟩
  single x := by
    refine ⟨1, fun i ↦ ?_⟩
    exact le_trans (ncard_le_ncard inter_subset_left (finite_singleton x)) (by simp)
  mono := by
    rintro S T h ⟨c, hc⟩
    exact ⟨c, fun i ↦ (ncard_le_ncard (inter_subset_inter h Subset.rfl)
      ((b.finite i).subset inter_subset_right)).trans (hc i)⟩
  union := by
    rintro S T ⟨c, hc⟩ ⟨d, hd⟩
    refine ⟨c + d, fun i ↦ ?_⟩
    rw [union_inter_distrib_right, add_mul]
    exact (ncard_union_le _ _).trans (Nat.add_le_add (hc i) (hd i))
  countable := fun _ ↦ to_countable _

theorem diagonal : Diagonal b.linear := by
  intro Q _ h
  choose f hf using fun n ↦ not_forall.mp fun hc ↦ h n ⟨n, hc⟩
  refine ⟨fun n ↦ Q n ∩ b.D (f n), fun _ ↦ inter_subset_left,
    fun n ↦ (b.finite _).subset inter_subset_right, ?_⟩
  rintro ⟨c, hc⟩
  apply hf c
  refine le_trans (ncard_le_ncard ?_ ((b.finite _).subset inter_subset_right)) (hc (f c))
  exact fun d hd ↦ ⟨mem_iUnion.mpr ⟨c, hd⟩, hd.2⟩

theorem row_positive (k : ℕ) : ¬b.linear.Small (b.row k).val := by
  rintro ⟨c, hc⟩
  let i := Nat.pair k c
  have hs : b.D i ⊆ (b.row k).val := by simpa [i] using b.contained i
  have hh := hc i
  rw [inter_eq_self_of_subset_right hs, b.size] at hh
  exact (Nat.not_lt_of_le hh) (Nat.mul_lt_mul_of_pos_right
    (Nat.lt_succ_of_le (Nat.right_le_pair k c)) (Nat.succ_pos _))

theorem proper (h : IsAlmostDisjointFamily M) : ¬(expand b.linear M).Small univ := by
  rintro ⟨F, hf, hm, hd⟩
  let f (i : ℕ) := (b.row i).val
  have hi : Injective f := fun _ _ he ↦ b.row.injective (Subtype.ext he)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := ((infinite_range_of_injective hi).sdiff hf).nonempty
  have hc := MADSlicing.finite_inter_sUnion h hf hm (b.row k).property hk
  apply b.row_positive k
  apply b.linear.mono _ (finite_union hc hd)
  intro d ht
  by_cases he : d ∈ ⋃₀ F
  · exact .inl ⟨ht, he⟩
  exact .inr ⟨mem_univ _, he⟩

theorem not_strong_of_blocks {ι : Type} (I : ι → IdealPoint.System ℕ) (i : ι)
    (h : IsAlmostDisjointFamily M) (hi : I i = expand b.linear M) :
    ¬FanTightness .one (Space I) := by
  apply not_strong I i (fun n ↦ univ \ ⋃ j < n, b.D j)
  · intro n
    rw [hi]
    exact remove_finite (b.proper h) ((finite_Iio n).biUnion fun j _ ↦ b.finite j)
  intro u hu
  rw [hi]
  apply base_small
  refine ⟨1, fun n ↦ ?_⟩
  have hs : range u ∩ b.D n ⊆ u '' (Finset.range (n + 1) : Set ℕ) := by
    rintro _ ⟨⟨j, rfl⟩, hd⟩
    have hle : j ≤ n := le_of_not_gt fun h ↦ (hu j).2 (mem_iUnion₂.mpr ⟨n, h, hd⟩)
    exact ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hle), rfl⟩
  have hf := (Finset.range (n + 1)).finite_toSet
  exact (ncard_le_ncard hs (hf.image u)).trans ((ncard_image_le hf).trans (by simp))

end Blocks

end TopologyByExample.FiniteEnds
