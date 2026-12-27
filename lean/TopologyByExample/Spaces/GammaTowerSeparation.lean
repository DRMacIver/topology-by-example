/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerTest

/-!
# A complete normality criterion for γℕ-spaces

Separate all the interval unions on the ordinal part using a partition
of the integers. The remaining isolated points require only individual
changes to the open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology

variable (C : Chain) {A B : Set (OmegaOne × OmegaOne)} {Z : Set ℕ}

theorem side_disjoint (hd : Disjoint (domain A) (domain B)) :
    Disjoint (C.side A Z) (C.side B Zᶜ) := by
  refine disjoint_left.mpr ?_
  rintro _ (⟨x, hx, rfl⟩ | ⟨n, hn, rfl⟩) (⟨y, hy, he⟩ | ⟨m, hm, he⟩)
  · exact disjoint_left.mp hd hx (C.marked.embedding.injective he ▸ hy)
  · exact C.marked.apart x m he.symm
  · exact C.marked.apart y n he
  exact hm (C.marked.inj he ▸ hn)

variable {F H : Set C.Space}

/-- Intervals ending on the first side and avoiding the second side. -/
def choices (F H : Set C.Space) : Set (OmegaOne × OmegaOne) :=
  {p | C.marked.old p.1 ∈ F ∧ ∀ y ∈ interval p, C.marked.old y ∉ H}

theorem choices_disjoint :
    Disjoint (domain (C.choices F H)) (domain (C.choices H F)) := by
  refine disjoint_left.mpr ?_
  intro x hx hy
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hx
  obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp hy
  rcases le_total p.1 q.1 with h | h
  · exact hq.2 p.1 (between hxq hxp.1 h) hp.1
  exact hp.2 q.1 (between hxp hxq.1 h) hq.1

theorem choices_cover (hd : Disjoint F (closure H)) (x : OmegaOne)
    (hx : C.marked.old x ∈ F) : x ∈ domain (C.choices F H) := by
  have hn : C.marked.old ⁻¹' (closure H)ᶜ ∈ 𝓝 x :=
    (isClosed_closure.isOpen_compl.preimage C.marked.embedding.continuous).mem_nhds
      (disjoint_left.mp hd hx)
  by_cases h : ∃ b, b < x
  · obtain ⟨b, hb, hu⟩ := exists_Ioc_subset_of_mem_nhds hn h
    refine mem_iUnion₂.mpr ⟨(x, b), ⟨hx, ?_⟩, apex _⟩
    exact fun y hy hh ↦ hu ⟨hy.2 hb, hy.1⟩ (subset_closure hh)
  refine mem_iUnion₂.mpr ⟨(x, x), ⟨hx, ?_⟩, apex _⟩
  intro y hy hh
  have he : y = x := le_antisymm hy.1 (le_of_not_gt fun ht ↦ h ⟨y, ht⟩)
  exact disjoint_left.mp hd hx (subset_closure (he ▸ hh))

theorem enlarge (hd : Disjoint F (closure H)) (h : C.Captures (C.choices F H) Z) :
    IsOpen (F ∪ (C.side (C.choices F H) Z \ closure H)) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  have hu := (C.side_open h).sdiff (isClosed_closure (s := H))
  rcases hx with hx | hx
  · rcases C.marked.covers x with ⟨y, rfl⟩ | ⟨n, rfl⟩
    · exact mem_of_superset (hu.mem_nhds
        ⟨Or.inl ⟨y, C.choices_cover hd y hx, rfl⟩, disjoint_left.mp hd hx⟩) subset_union_right
    exact mem_of_superset ((C.marked.isolated n).mem_nhds rfl)
      (singleton_subset_iff.mpr (Or.inl hx))
  exact mem_of_superset (hu.mem_nhds hx) subset_union_right

theorem completelyNormal_of_splits (h : C.Splits) : CompletelyNormalSpace C.Space := by
  refine ⟨fun {F H} hf hh ↦ separatedNhds_iff_disjoint.mp ?_⟩
  obtain ⟨Z, hz, hw⟩ := h _ _ (C.choices_disjoint (F := F) (H := H))
  refine ⟨_, _, C.enlarge hh hz, C.enlarge hf.symm hw,
    subset_union_left, subset_union_left, disjoint_left.mpr ?_⟩
  rintro x (hx | hx) (hy | hy)
  · exact disjoint_left.mp hh hx (subset_closure hy)
  · exact hy.2 (subset_closure hx)
  · exact hx.2 (subset_closure hy)
  exact disjoint_left.mp (C.side_disjoint C.choices_disjoint) hx.1 hy.1

theorem completelyNormal_iff : CompletelyNormalSpace C.Space ↔ C.Splits :=
  ⟨C.splits_of_completelyNormal, C.completelyNormal_of_splits⟩

end TopologyByExample.GammaTowers.Chain
