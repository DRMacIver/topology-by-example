/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotMarking
public import TopologyByExample.Theorems.UnknotTraces

/-!
# The complementary pieces and their incidences

Each enlarged fan is closed among the omitted points, since its only additional
limit points lie on the segment from its root to the prescribed endpoint.
The unused blocks are closed in the whole cube. Together they give a countable
partition with exactly the desired numbers of incidences at the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.VanMillCubes.Marking

open TopologyByExample.Unknot

variable (M : Marking)

/-- The original copies which do not meet any joining fan. -/
abbrev Other := {i : Index // ∀ a, i ∉ (M.fan a).indices}

/-- The partition consists of enlarged fans and the unused original blocks. -/
def piece : Label ⊕ M.Other → Set Cube :=
  Sum.elim (fun a ↦ (M.fan a).piece) (fun i ↦ block i.val)

private theorem fan_other (a : Label) (j : M.Other) :
    Disjoint (M.fan a).piece (block j.val) :=
  disjoint_iff_inter_eq_empty.mpr <| not_nonempty_iff_eq_empty.mp
    fun h ↦ j.property a ((M.fan a).meets_iff.mp h)

private theorem piece_disjoint : Pairwise (Disjoint on M.piece) := by
  rintro (a | i) (b | j) he
  · have h : a ≠ b := fun h ↦ he (congrArg Sum.inl h)
    exact (M.fan a).disjoint (M.fan b) (M.blocks h) (M.cores h)
  · exact M.fan_other a j
  · exact (M.fan_other b i).symm
  · exact pairwiseDisjoint_range_copy fun h ↦ he (congrArg Sum.inr (Subtype.ext h))

private theorem block_subset (i : Index) : block i ⊆ ⋃ j, M.piece j := by
  by_cases h : ∃ a, i ∈ (M.fan a).indices
  · obtain ⟨a, ha⟩ := h
    exact ((M.fan a).contains_block ha).trans (subset_iUnion M.piece (Sum.inl a))
  exact subset_iUnion M.piece (Sum.inr ⟨i, not_exists.mp h⟩)

private theorem piece_cover : ⋃ j, M.piece j = M.remainingᶜ := by
  ext x
  constructor
  · intro hx h
    obtain ⟨a | j, ha⟩ := mem_iUnion.mp hx
    · rcases ha with ha | ha
      · exact h.2 (Or.inr (mem_iUnion.mpr ⟨a, ha⟩))
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp ha
      exact block_missing hj h.1
    · exact block_missing ha h.1
  · intro hx
    by_cases hy : x ∈ remainder
    · have hk : x ∈ M.closedSet := by_contra fun hn ↦ hx ⟨hy, hn⟩
      rcases hk with rfl | hk
      · exact M.block_subset _ (mem_block _)
      obtain ⟨a, ha⟩ := mem_iUnion.mp hk
      exact mem_iUnion.mpr ⟨Sum.inl a, (M.fan a).contains ha⟩
    by_contra hn
    exact hy (mem_iInter.mpr fun i hi ↦ hn (M.block_subset i hi))

private theorem closed_piece (j) : closure (M.piece j) ⊆ M.piece j ∪ M.remaining := by
  cases j with
  | inl a =>
    change closure (M.fan a).piece ⊆ (M.fan a).piece ∪ M.remaining
    rw [M.trace]
    refine union_subset subset_union_left ?_
    rintro _ ⟨t, rfl⟩
    by_cases ht : t = 0
    · rw [ht, line_zero]
      exact Or.inl ((M.fan a).contains (M.fan a).first)
    exact Or.inr (M.positive_remaining (line_positive (endpoint_positive _) ht))
  | inr i =>
    have hc : IsClosed (M.piece (Sum.inr i)) := (isClosedEmbedding_copy i.val).isClosed_range
    rw [hc.closure_eq]
    exact subset_union_left

/-- The enlarged fans and the unused cubes form a trace partition of the complement. -/
theorem partition : TracePartition M.remaining M.piece where
  pos := M.positive_remaining
  nonempty := by
    rintro (a | i)
    · exact ⟨_, (M.fan a).contains (M.fan a).first⟩
    · exact ⟨_, mem_block i.val⟩
  disjoint := M.piece_disjoint
  cover := M.piece_cover
  closed := M.closed_piece
  joined := by
    rintro (a | i) x hx y hy
    · exact (M.fan a).joined hx hy
    · exact ⟨_, Subset.rfl, isCompact_range (copy i.val).continuous,
        isPreconnected_range (copy i.val).continuous, hx, hy⟩

theorem closure_label {x : Cube} (hx : x ∈ M.remaining) (a : Label) :
    x ∈ closure (M.piece (Sum.inl a)) ↔
      x ∈ range (line (root (M.index a)) (endpoint a.1)) := by
  have hn : x ∉ (M.fan a).piece := fun h ↦ M.partition.subset (Sum.inl a) h hx
  change x ∈ closure (M.fan a).piece ↔ _
  rw [M.trace, mem_union, or_iff_right hn]

theorem closure_other {x : Cube} (hx : x ∈ M.remaining) (i : M.Other) :
    x ∉ closure (M.piece (Sum.inr i)) := by
  have hc : IsClosed (M.piece (Sum.inr i)) := (isClosedEmbedding_copy i.val).isClosed_range
  rw [hc.closure_eq]
  exact fun h ↦ block_missing h hx.1

/-- The indices of the traces at an ambient point. -/
abbrev Hits (x : Cube) := {j // x ∈ closure (M.piece j)}

/-- Exact incidence count at each prescribed endpoint. -/
theorem endpoint_card (n : ℕ) : Nat.card (M.Hits (endpoint n)) = n + 2 := by
  have hx := M.positive_remaining (endpoint_positive n)
  let f : Fin (n + 2) → M.Hits (endpoint n) := fun i ↦
    ⟨Sum.inl ⟨n, i⟩, (M.closure_label hx _).mpr ((endpoint_mem_iff _ _ _).mpr rfl)⟩
  have hf : Bijective f := by
    constructor
    · intro i j h
      have he : (⟨n, i⟩ : Label) = ⟨n, j⟩ := Sum.inl.inj (congrArg Subtype.val h)
      exact eq_of_heq (Sigma.mk.inj_iff.mp he).2
    · rintro ⟨⟨m, j⟩ | i, hj⟩
      · have hnm : n = m := (endpoint_mem_iff _ _ _).mp ((M.closure_label hx _).mp hj)
        subst m
        exact ⟨j, rfl⟩
      exact False.elim (M.closure_other hx i hj)
  exact (Nat.card_congr (Equiv.ofBijective f hf).symm).trans (Nat.card_fin _)

/-- Only a prescribed endpoint can belong to two distinct traces. -/
theorem endpoint_of_two {x : Cube} (hx : x ∈ M.remaining)
    {i j : M.Hits x} (hne : i ≠ j) : ∃ n, x = endpoint n := by
  obtain ⟨a | k, hi⟩ := i
  · obtain ⟨b | l, hj⟩ := j
    · have h : a ≠ b := fun he ↦ hne (Subtype.ext (congrArg Sum.inl he))
      exact ⟨_, meet_endpoint (M.index_injective.ne h) hx.1
        ((M.closure_label hx _).mp hi) ((M.closure_label hx _).mp hj)⟩
    exact False.elim (M.closure_other hx l hj)
  exact False.elim (M.closure_other hx k hi)

end TopologyByExample.VanMillCubes.Marking
