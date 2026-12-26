/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.MovingFans

/-!
# The Moving-Off Property of a space with one point at the end of a tree of fans

Every family of nonempty compact subsets of the space `Pt` that moves off contains an infinite
subfamily with a discrete open expansion.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MovingSpace

section Expansion

variable {K : ℕ → Set Pt} {Φ : ℕ → Set OmegaOne}

/-- The open expansion of a sequence of compact sets. -/
private def expand (K : ℕ → Set Pt) (Φ : ℕ → Set OmegaOne) (n : ℕ) : Set Pt :=
  K n ∪ {x | ∃ t m ξ, x = .pt t m ξ ∧ .star t ∈ K n ∧ ξ ∉ Φ m ∧ ∀ k ≠ n, x ∉ K k}

private theorem star_mem {n : ℕ} {t : Node} (h : .star t ∈ expand K Φ n) : .star t ∈ K n := by
  rcases h with h | ⟨_, _, _, h, -⟩
  · exact h
  · cases h

private theorem pt_mem {n : ℕ} {t : Node} {m : ℕ} {ξ : OmegaOne}
    (h : .pt t m ξ ∈ expand K Φ n) :
    .pt t m ξ ∈ K n ∨ (.star t ∈ K n ∧ ξ ∉ Φ m ∧ ∀ k ≠ n, .pt t m ξ ∉ K k) := by
  rcases h with h | ⟨_, _, _, h, h'⟩
  · exact .inl h
  · cases h
    exact .inr h'

private theorem disjoint_expand (hd : ∀ n k, n ≠ k → Disjoint (K n) (K k)) {n k : ℕ}
    (h : n ≠ k) : Disjoint (expand K Φ n) (expand K Φ k) := by
  refine disjoint_left.2 fun x h1 h2 ↦ ?_
  rcases h1 with h1 | ⟨t, m, ξ, rfl, h1, -, h1'⟩
  · rcases h2 with h2 | ⟨t, m, ξ, rfl, h2, -, h2'⟩
    · exact disjoint_left.1 (hd n k h) h1 h2
    · exact h2' n h h1
  · rcases pt_mem h2 with h2 | ⟨h2, -, -⟩
    · exact h1' k h.symm h2
    · exact disjoint_left.1 (hd n k h) h1 h2

private theorem finite_index
    (hs : ∀ n k, n < k → ∀ t ∈ nodes (K n), .star t ∉ K k ∧ ∀ m < k, ∀ ξ, .pt t m ξ ∉ K k)
    (t : Node) (m : ℕ) : {n | ∃ ξ, .pt t m ξ ∈ K n}.Finite := by
  rcases {n | ∃ ξ, .pt t m ξ ∈ K n}.eq_empty_or_nonempty with h | ⟨n, ξ, hn⟩
  · rw [h]
    exact finite_empty
  refine (finite_Iic (max n m)).subset fun k ⟨ζ, hk⟩ ↦ ?_
  by_contra h
  rw [mem_Iic, not_le, max_lt_iff] at h
  exact (hs n k h.1 t (.inr ⟨m, ξ, hn⟩)).2 m h.2 ζ hk

private theorem finite_trace (hc : ∀ n, IsCompact (K n))
    (hs : ∀ n k, n < k → ∀ t ∈ nodes (K n), .star t ∉ K k ∧ ∀ m < k, ∀ ξ, .pt t m ξ ∉ K k)
    (t : Node) (m : ℕ) : {ξ | ∃ n, .star t ∉ K n ∧ .pt t m ξ ∈ K n}.Finite := by
  refine ((finite_index hs t m).biUnion (t := fun n ↦ {ξ | .star t ∉ K n ∧ .pt t m ξ ∈ K n})
    fun n _ ↦ ?_).subset fun ξ ⟨n, h1, h2⟩ ↦ mem_biUnion ⟨ξ, h2⟩ ⟨h1, h2⟩
  by_cases h : .star t ∈ K n
  · exact finite_empty.subset fun ξ hξ ↦ hξ.1 h
  · exact (finite_ray (hc n) h m).subset fun ξ hξ ↦ hξ.2

private theorem isOpen_expand (hc : ∀ n, IsCompact (K n)) (hp : ∀ n, .p ∉ K n)
    (hd : ∀ n k, n ≠ k → Disjoint (K n) (K k))
    (hs : ∀ n k, n < k → ∀ t ∈ nodes (K n), .star t ∉ K k ∧ ∀ m < k, ∀ ξ, .pt t m ξ ∉ K k)
    (hΦ : ∀ m, (Φ m).Finite) (n : ℕ) : IsOpen (expand K Φ n) := by
  refine isOpen_of_notMem ?_ fun t m h ↦ ?_
  · rintro (h | ⟨_, _, _, h, -⟩)
    · exact hp n h
    · cases h
  · refine ((hΦ m).union (finite_trace hc hs t m)).subset fun ξ hξ ↦ ?_
    by_contra h1
    refine hξ (.inr ⟨t, m, ξ, rfl, star_mem h, fun h2 ↦ h1 (.inl h2), fun k hk h2 ↦ h1 (.inr
      ⟨k, fun h3 ↦ disjoint_left.1 (hd k n hk) h3 (star_mem h), h2⟩)⟩)

end Expansion

/-- The space has the Moving-Off Property. -/
theorem hasMovingOffProperty : PearlTopologyProceedings2.HasMovingOffProperty Pt := by
  intro 𝒦 h𝒦 hm
  obtain ⟨K, hK, hd, hs⟩ := exists_seq (fun K hK ↦ (h𝒦 K hK).1) hm
  have hc : ∀ n, IsCompact (K n) := fun n ↦ (h𝒦 _ (hK n).1).1
  let B : Set Node := ⋃ n, nodes (K n)
  have hB : B.Countable := countable_iUnion fun n ↦ (finite_nodes (hc n)).countable
  obtain ⟨γ, hγ⟩ := exists_bound hB
  obtain ⟨Φ, hΦ, hΦγ⟩ := exists_finite_sets γ
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.1 hB
  obtain ⟨u, hu, huA⟩ := exists_subseq (A := fun j n ↦ {m | ∃ ξ, .pt (e j) m ξ ∈ K n})
    (fun j n ↦ finite_rays (hc n) (e j)) fun j m ↦ finite_index hs (e j) m
  have ho := isOpen_expand hc (fun n ↦ (hK n).2) hd hs hΦ
  let Z : Set Pt := ⋃ k, expand K Φ (u k)
  have hZ : Small Z := by
    refine ⟨⟨fun h ↦ ?_, fun t m h ↦ ?_, fun t m h ↦ ?_⟩, thin_of hγ ?_ ?_⟩
    · obtain ⟨k, h | ⟨_, _, _, h, -⟩⟩ := mem_iUnion.1 h
      · exact (hK _).2 h
      · cases h
    · obtain ⟨k, hk⟩ := mem_iUnion.1 h
      exact ((isOpen_iff.1 (ho (u k))).1 t m hk).subset fun ξ hξ h ↦ hξ (mem_iUnion.2 ⟨k, h⟩)
    · have h1 : ∀ k, .star t ∉ K (u k) := fun k hk ↦ h (mem_iUnion.2 ⟨k, .inl hk⟩)
      refine (finite_trace hc hs t m).subset fun ξ hξ ↦ ?_
      obtain ⟨k, hk⟩ := mem_iUnion.1 hξ
      rcases pt_mem hk with hk | ⟨hk, -, -⟩
      · exact ⟨u k, h1 k, hk⟩
      · exact (h1 k hk).elim
    · intro t ht m ξ h
      obtain ⟨k, hk⟩ := mem_iUnion.1 h
      rcases pt_mem hk with hk | ⟨hk, -, -⟩
      · exact ht (mem_iUnion.2 ⟨_, .inr ⟨m, ξ, hk⟩⟩)
      · exact ht (mem_iUnion.2 ⟨_, .inl hk⟩)
    · intro t ht θ hθ h
      obtain ⟨j, rfl⟩ := he ht
      refine (Ultrafilter.union_mem_iff.1 (Filter.mem_of_superset h ?_)).elim (huA j)
        (notMem_hyperfilter_of_finite (hΦγ θ hθ))
      intro m hm
      obtain ⟨k, hk⟩ := mem_iUnion.1 hm
      rcases pt_mem hk with hk | ⟨-, hk, -⟩
      · exact .inl (mem_iUnion.2 ⟨k, θ, hk⟩)
      · exact .inr hk
  refine ⟨K ∘ u, expand K Φ ∘ u, fun a b hab ↦ ?_, fun n ↦ ⟨(hK _).1, ho _, subset_union_left⟩,
    fun x ↦ ?_⟩
  · by_contra h
    obtain ⟨x, hx⟩ := (h𝒦 _ (hK (u a)).1).2
    exact disjoint_left.1 (hd _ _ (hu.injective.ne h)) hx (hab.subset hx)
  have huniq : ∀ x i j, x ∈ expand K Φ (u i) → x ∈ expand K Φ (u j) → i = j := fun x i j h1 h2 ↦ by
    by_contra h
    exact disjoint_left.1 (disjoint_expand hd (hu.injective.ne h)) h1 h2
  cases x with
  | p =>
    refine ⟨Zᶜ, hZ.isClopen.isClosed.isOpen_compl, hZ.1.1, ?_⟩
    rintro i j ⟨x, h1, h2⟩
    exact (h1 (mem_iUnion.2 ⟨i, h2⟩)).elim
  | pt t m ξ =>
    refine ⟨_, (small_singleton t m ξ).isClopen.isOpen, rfl, ?_⟩
    rintro i j ⟨x, h1, h2⟩ ⟨y, h3, h4⟩
    cases h1
    cases h3
    exact huniq _ i j h2 h4
  | star t =>
    by_cases ht : ∃ n, .star t ∈ K n
    · obtain ⟨n, hn⟩ := ht
      refine ⟨_, ho n, .inl hn, ?_⟩
      have h : ∀ i, (expand K Φ n ∩ expand K Φ (u i)).Nonempty → u i = n := fun i ⟨x, h1, h2⟩ ↦ by
        by_contra h
        exact disjoint_left.1 (disjoint_expand hd h) h2 h1
      exact fun i j h1 h2 ↦ hu.injective ((h i h1).trans (h j h2).symm)
    · push Not at ht
      refine ⟨{x | x ∈ fan t ∧ ∀ n, x ∉ K n}, isOpen_of_notMem
        (fun h ↦ (small_fan t).1.1 h.1) fun s m h ↦ ?_, ⟨.inl rfl, ht⟩, ?_⟩
      · rcases h.1 with h' | ⟨_, _, h'⟩ <;> cases h'
        refine (finite_trace hc hs t m).subset fun ξ hξ ↦ ?_
        by_contra h1
        exact hξ ⟨.inr ⟨m, ξ, rfl⟩, fun n hn ↦ h1 ⟨n, ht n, hn⟩⟩
      · rintro i j ⟨x, ⟨h1, h2⟩, h3 | ⟨s, m, ξ, rfl, h3, -⟩⟩
        · exact (h2 _ h3).elim
        · rcases h1 with h' | ⟨_, _, h'⟩ <;> cases h'
          exact (ht _ h3).elim

end TopologyByExample.OpenProblems.Resolved.MovingSpace

end
