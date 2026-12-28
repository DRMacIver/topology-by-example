/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsTags

/-!
# Ordinary entries are eventually carried by active labels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


theorem finite_rows (x : A.Space) :
    ∃ S : Set D, S.Finite ∧ ∀ i ∈ x.val, ∃ d ∈ S, i ∈ A.full d := by
  obtain ⟨L, he⟩ := x.mem
  rw [← he]
  clear he
  induction L with
  | nil => exact ⟨∅, finite_empty, fun _ h ↦ h.elim⟩
  | cons y ys ih =>
    obtain ⟨S, hs, h⟩ := ih
    have hy : ∃ d, y.val ⊆ A.full d := by
      rcases y.mem with ⟨d, he⟩ | ⟨d, a, he⟩
      · exact ⟨d, he ▸ Subset.rfl⟩
      exact ⟨d, he ▸ inter_subset_left⟩
    obtain ⟨d, hd⟩ := hy
    refine ⟨insert d S, hs.insert _, fun i hi ↦ ?_⟩
    rw [add, mem_symmDiff] at hi
    rcases hi with hi | hi
    · exact ⟨d, mem_insert _ _, hd hi.1⟩
    obtain ⟨e, he, hm⟩ := h i hi.1
    exact ⟨e, Or.inr he, hm⟩

theorem tags_finite (x : A.Space) : (A.tags x).Finite := by
  obtain ⟨S, hs, h⟩ := A.finite_rows x
  refine hs.subset fun d hd ↦ ?_
  obtain ⟨e, he, hm⟩ := h _ hd
  exact (A.inr.mp hm).symm ▸ he

theorem tail [Nonempty I] (x : A.Space) : ∃ b, ∀ i, b ≤ i → Sum.inl i ∈ x.val →
    ∃ d ∈ A.tags x, i ∈ A.row d := by
  obtain ⟨S, hs, h⟩ := A.finite_rows x
  obtain ⟨b, hb⟩ := eventually_atTop.1 (hs.eventually_all.mpr fun d _ ↦ A.along x d)
  refine ⟨b, fun i hi hm ↦ ?_⟩
  obtain ⟨d, hd, he⟩ := h _ hm
  exact ⟨d, (hb _ hi _ hd (A.inl.mp he)).mp hm, A.inl.mp he⟩

end Data

end TopologyByExample.TaggedRows
