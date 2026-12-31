/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchRows
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Theorems.LocalProperties

/-!
# Each branch is an Arens–Fort space

Use column zero for the tip and the row of the empty word.
Every other column goes unchanged to the corresponding row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.BranchRows

open Space

/-- Send a column of the Arens–Fort space to the corresponding row. -/
def arm (x : ℕ → Bool) (p : ArensFort) : Space :=
  match ArensFort.equivProd p with
  | (0, 0) => tip x
  | (0, k + 1) => row x 0 k
  | (n + 1, k) => row x (n + 1) k

private def toColumn (z : Space) : ArensFort :=
  ArensFort.equivProd.symm (match z with
  | tip _ => (0, 0)
  | dot (⟨0, _⟩, k) => (0, k + 1)
  | dot (⟨n + 1, _⟩, k) => (n + 1, k))

private theorem leftInverse_arm (x : ℕ → Bool) : Function.LeftInverse toColumn (arm x) := by
  intro p
  obtain ⟨⟨_ | n, _ | k⟩, rfl⟩ := ArensFort.equivProd.symm.surjective p <;> rfl

private theorem arm_pos (x : ℕ → Bool) {n : ℕ} (hn : 0 < n) (k : ℕ) :
    arm x (ArensFort.equivProd.symm (n, k)) = row x n k := by
  cases n
  · exact False.elim (lt_irrefl _ hn)
  rfl

/-- The range consists of the tip and all the rows of its prefixes. -/
theorem range_arm (x : ℕ → Bool) : range (arm x) = branch x := by
  refine Subset.antisymm ?_ ?_
  · rintro _ ⟨p, rfl⟩
    obtain ⟨⟨_ | n, _ | k⟩, rfl⟩ := ArensFort.equivProd.symm.surjective p
    · exact Or.inl rfl
    · exact Or.inr ⟨0, k, rfl⟩
    · exact Or.inr ⟨n + 1, 0, rfl⟩
    · exact Or.inr ⟨n + 1, k + 1, rfl⟩
  · rintro z (rfl | ⟨_ | n, k, rfl⟩)
    · exact ⟨ArensFort.basePoint, rfl⟩
    · exact ⟨ArensFort.equivProd.symm (0, k + 1), rfl⟩
    · exact ⟨ArensFort.equivProd.symm (n + 1, k), rfl⟩

/-- Each branch is an open copy of the Arens–Fort space. -/
theorem isOpenEmbedding_arm (x : ℕ → Bool) : IsOpenEmbedding (arm x) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ (leftInverse_arm x).injective ?_
  · refine continuous_def.mpr fun U ho ↦ ArensFort.isOpen_iff.mpr fun hx ↦ ?_
    rw [Nat.cofinite_eq_atTop]
    filter_upwards [(isOpen_iff _).mp ho x hx, eventually_gt_atTop 0] with n hn h
    exact hn.mono fun k hk ↦ show arm x _ ∈ U from (arm_pos x h k).symm ▸ hk
  · refine fun U ho ↦ (isOpen_iff _).mpr ?_
    rintro y ⟨p, hp, he⟩
    have hy : tip y ∈ branch x := (range_arm x).subset ⟨p, he⟩
    obtain rfl := tip_mem_branch.mp hy
    have hp' : p = ArensFort.basePoint := (leftInverse_arm y).injective he
    have ht := ArensFort.isOpen_iff.mp ho (hp' ▸ hp)
    rw [Nat.cofinite_eq_atTop] at ht
    filter_upwards [ht, eventually_gt_atTop 0] with n hn h
    exact hn.mono fun k hk ↦ ⟨_, hk, arm_pos y h k⟩

/-- Each clopen branch is the image of an open embedding of the Arens–Fort space. -/
theorem branch_copy (x : ℕ → Bool) :
    IsClopen (branch x) ∧ ∃ f : ArensFort → Space, IsOpenEmbedding f ∧ range f = branch x :=
  ⟨isClopen_branch x, arm x, isOpenEmbedding_arm x, range_arm x⟩

instance : LocallyCountableSpace Space := by
  constructor
  rintro (x | a)
  · refine ⟨branch x, (isClopen_branch x).isOpen.mem_nhds (tip_mem_branch.mpr rfl), ?_⟩
    rw [← range_arm]
    exact countable_range _
  exact ⟨{dot a}, (isOpen_dot a).mem_nhds rfl, countable_singleton _⟩

end TopologyByExample.BranchRows
