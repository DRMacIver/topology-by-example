/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Small diagonals on disjoint Fσ pieces

Within a single piece the restricted test applies on closed sets.
Pairs from distinct pieces can be covered by countably many closed
rectangles avoiding the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Partition

variable {Y : Type*} [TopologicalSpace Y]

private theorem in_one {F G D : Set Y} (hf : IsClosed F) (hg : IsClosed G)
    (hs : F ∪ G ⊆ D) (hd : SmallDiagonal D) :
    SmallDiagonal.On ((F ×ˢ G) ∩ (diagonal Y)ᶜ) := by
  have h : SmallDiagonal (F ∪ G : Set Y) :=
    SmallDiagonal.of_injective (continuous_inclusion hs) (inclusion_injective _) hd
  refine ((SmallDiagonal.iff_on.mp h).image (hf.union hg).isClosedEmbedding_subtypeVal).mono ?_
  rintro ⟨x, y⟩ ⟨⟨hx, hy⟩, hn⟩
  exact ⟨(⟨x, .inl hx⟩, ⟨y, .inr hy⟩), fun he ↦ hn (congrArg Subtype.val he), rfl⟩

/-- Small diagonals can be checked on the parts of a countable Fσ partition. -/
theorem small {ι : Type*} [Countable ι] (A : ι → Set Y)
    (hc : ∀ y, ∃ i, y ∈ A i) (hd : Pairwise (Disjoint on A))
    (hg : ∀ i, IsGδ (A i)ᶜ) (hs : ∀ i, SmallDiagonal (A i)) : SmallDiagonal Y := by
  choose U ho he using fun i ↦ (hg i).eq_iInter_nat
  let F (p : ι × ℕ) := (U p.1 p.2)ᶜ
  have hF (p) : IsClosed (F p) := (ho _ _).isClosed_compl
  have hsub (p) : F p ⊆ A p.1 := by
    intro y hy
    by_contra hn
    exact hy (mem_iInter.mp (he p.1 ▸ hn : y ∈ ⋂ n, U p.1 n) p.2)
  have hcover (y : Y) : ∃ p, y ∈ F p := by
    obtain ⟨i, hy⟩ := hc y
    obtain ⟨n, hn⟩ := not_forall.mp fun h ↦
      (show y ∈ (A i)ᶜ from (he i).symm ▸ mem_iInter.mpr h) hy
    exact ⟨(i, n), hn⟩
  let D (p : (ι × ℕ) × (ι × ℕ)) := (F p.1 ×ˢ F p.2) ∩ (diagonal Y)ᶜ
  have ht (p) : SmallDiagonal.On (D p) := by
    by_cases e : p.1.1 = p.2.1
    · apply in_one (hF _) (hF _) _ (hs p.2.1)
      exact union_subset (e ▸ hsub p.1) (hsub _)
    have hh := (hd e).mono (hsub p.1) (hsub p.2)
    refine (SmallDiagonal.On.of_closed ((hF p.1).prod (hF p.2)) ?_).mono inter_subset_left
    rintro ⟨x, y⟩ ⟨hx, hy⟩ (rfl : x = y)
    exact disjoint_left.mp hh hx hy
  refine SmallDiagonal.iff_on.mpr
    ((SmallDiagonal.On.biUnion (to_countable univ) (fun p _ ↦ ht p)).mono ?_)
  rintro ⟨x, y⟩ hxy
  obtain ⟨p, hp⟩ := hcover x
  obtain ⟨q, hq⟩ := hcover y
  exact mem_iUnion₂.mpr ⟨(p, q), trivial, ⟨hp, hq⟩, hxy⟩

end Partition

end TopologyByExample.HalfLineBridges
