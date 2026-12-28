/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRanked
public import TopologyByExample.Spaces.RankedSupportCopies

/-!
# Finite tests at the repeated labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- No admitted label has every marked child. -/
theorem missing_mark (b : Index) : ∃ n, mark n ∉ supp b.val := by
  by_contra! h
  have hf := Copies.finite RankedIdeal.rich
    ⟨code b.val, b.val, b.property, rfl⟩
  have he : {d : strip | code b.val d.val = true} = univ := by
    apply eq_univ_of_forall
    rintro ⟨_, n, rfl⟩
    exact (code_true _ _).mpr (h n)
  exact infinite_univ (he ▸ hf)

/-- A missing coordinate witnesses sparsity if only finitely many
of the labels under consideration also omit it. -/
theorem sparse_test {S : Set Label} {b j : Label} (hb : j ∉ supp b)
    (h : {d ∈ S | j ∉ supp d}.Finite) : SparseAt S b := by
  refine ⟨_, h.insert j, fun d hd he ↦ mem_insert_of_mem _ ⟨hd, fun hj ↦ hb ?_⟩⟩
  exact (code_true b j).mp ((he (mem_insert _ _)).symm.trans ((code_true d j).mpr hj))

/-- Eventually containing each mark ensures sparsity everywhere. -/
theorem sparse_marks {S : Set Label}
    (h : ∀ i, {d ∈ S | mark i ∉ supp d}.Finite) (b : Index) : SparseAt S b.val := by
  obtain ⟨n, hn⟩ := missing_mark b
  exact sparse_test hn (h n)

/-- Sparsity at a fixed label survives adding finitely many labels. -/
theorem sparse_union {S T : Set Label} {b : Label} (hs : S.Finite) (ht : SparseAt T b) :
    SparseAt (S ∪ T) b := by
  obtain ⟨K, hk, he⟩ := ht
  refine ⟨_, hs.union hk, fun d hd h ↦ ?_⟩
  exact hd.imp_right fun h' ↦ he _ h' (h.mono subset_union_right)

/-- The first n marked labels. -/
def initial (n : ℕ) := mark '' Iio n

theorem initial_finite (n : ℕ) : (initial n).Finite :=
  (finite_Iio n).image _

end Ranked

end TopologyByExample.IdealPoint
