/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsRepresentatives

/-!
# Finding two compatible matrices

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

namespace Condition

variable {T : Template}

theorem pair {J : Type} (f : J → Condition T) (hl : 𝔠 < #J) :
    ∃ j k : J, j ≠ k ∧ ∃ r, r ≤ f j ∧ r ≤ f k := by
  choose g hg hp hk using representatives f
  obtain ⟨M, hm, hM⟩ := closed_hull g hg
  obtain ⟨j, hj⟩ : ∃ j : J, Sum.inl j ∉ M := by
    by_contra! h
    let u (a : J) : M := ⟨.inl a, h a⟩
    have hu : Function.Injective u := fun _ _ he ↦ Sum.inl.inj (congrArg Subtype.val he)
    exact hl.not_ge ((mk_le_of_injective hu).trans hm)
  let K := used f j ∩ M
  have hs := hM K ⟨(used_countable _ _).mono inter_subset_left, inter_subset_right⟩
  have col_mem (i) (hi : i ∈ (f j).cols) : col J i ∈ used f j :=
    Or.inr (Or.inr (mem_image_of_mem _ hi))
  have he : (f j).First (col J ⁻¹' K) := by
    constructor
    · intro i hi
      have hh : col J i ∈ used f j := hi.1
      rcases hh with h | ⟨_, _, h⟩ | ⟨b, hb, h⟩
      · cases h
      · cases h
      exact Sum.inr.inj (Sum.inr.inj h) ▸ hb
    intro i hi b hb hn
    by_contra! ht
    rcases ht.eq_or_lt with h | h
    · exact hn (h.symm ▸ hi)
    exact hn ⟨col_mem b hb, hs (hp K i hi b h)⟩
  obtain ⟨k, hsub, he', hcode⟩ := hk K j he
  have h' := hsub.trans hs
  refine ⟨j, k, fun h ↦ hj (h.symm ▸ h' (show Sum.inl k ∈ used f k from mem_insert _ _)),
    compatible ?_ ?_ hcode he he'⟩
  · exact fun d hd ↦ ⟨Or.inr (Or.inl (mem_image_of_mem _ hd.1)),
      h' (Or.inr (Or.inl (mem_image_of_mem _ hd.2)))⟩
  exact fun i hi ↦ ⟨col_mem i hi.1, h' (Or.inr (Or.inr (mem_image_of_mem _ hi.2)))⟩

end Condition

end Matrix

end TopologyByExample.TaggedRows
