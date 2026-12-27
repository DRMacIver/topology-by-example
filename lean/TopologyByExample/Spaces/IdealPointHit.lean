/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointPanel
public import TopologyByExample.Spaces.IdealPointUnbounded

/-!
# Orthogonal sets meet only countably many rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Panel

variable (P : Panel)

/-- Witnesses to the successive initial segments form a small set. -/
theorem branch_small (n : ℕ) (f : ℕ → ℕ) (a : ℕ → OmegaOne)
    (ha : ∀ k, Desc (a k) f k) : family.Small (range fun k ↦ P.x (a k) n) := by
  let y (k : ℕ) := P.x (a k) n
  refine small_of_sparse (countable_range _) fun b ↦ ?_
  obtain ⟨i, hb⟩ := P.G.missing n f b
  refine sparse_test hb (((finite_Iio i).image fun k ↦ (y k).val).subset ?_)
  rintro _ ⟨⟨_, ⟨k, rfl⟩, rfl⟩, hn⟩
  refine ⟨k, mem_Iio.mpr (lt_of_not_ge fun hl ↦ hn ?_), rfl⟩
  dsimp only [y]
  rw [P.children]
  exact Or.inr ⟨f, i, fun j hj ↦ ha k j (hj.trans_le hl), rfl⟩

/-- Over one column an uncountable subset contains an infinite small set. -/
theorem countable_at {S : Set Index} (ho : family.Orthogonal S) (n : ℕ) :
    {a | P.x a n ∈ S}.Countable := by
  by_contra h
  obtain ⟨f, t, a, hi, ha⟩ := branch_injective h (fun _ _ ↦ 0)
  let y (k : ℕ) := P.x (a k) n
  have hy : Injective y := fun _ _ he ↦ hi (P.row_eq he)
  have ht := P.branch_small n f a fun k ↦ (ha k).2.1
  apply infinite_range_of_injective hy
  exact (ho _ ht).subset (subset_inter (range_subset_iff.mpr fun k ↦ (ha k).1) Subset.rfl)

/-- Counting the columns shows that each orthogonal set misses entire rows. -/
theorem countable_hits {S : Set Index} (ho : family.Orthogonal S) :
    {a | ∃ n, P.x a n ∈ S}.Countable := by
  simpa only [mem_ofPred_eq, ofPred_exists] using countable_iUnion (P.countable_at ho)

end Panel

end Ranked.Tree

end TopologyByExample.IdealPoint
