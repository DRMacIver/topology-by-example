/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosGlobalBases

/-!
# Propagation of a ladder row through later blocks

Every new tail contains centres at all lower heights. A selected ladder row
therefore accumulates at every point in its own next block at that height or
above. Cofinality of the ladders propagates this closed rectangle through every
later ordinal block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The chosen ladder at a nonzero block boundary, placed in one horizontal row. -/
def ladderRow (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ) : Set (BlockSpace E G) :=
  range (fun n ↦ physicalEquiv.symm
    ((G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩).point n, k))

/-- The prescribed centres lie in the corresponding global tail neighbourhoods. -/
theorem centre_mem_basic (a : OmegaOne) (ha : 0 < a.toOrd.val)
    (j : NewIndex) (m n : ℕ) (hmn : m ≤ n) (i : Fin (j.2 + 1)) :
    physicalEquiv.symm
      ((G.ladder ⟨blockCoordinate a 0, isSuccLimit_blockStart a ha⟩).point
        (tripleEquiv (j, n)), i.val) ∈ basic E G a j m :=
  (stageFamily_selected E G a).centres ha j m n hmn i

/-- A ladder row accumulates at every point of the immediately attached block above its height. -/
theorem mem_closure_ladderRow_same (a : OmegaOne) (ha : 0 < a.toOrd.val)
    (k : ℕ) (j : NewIndex) (hkj : k ≤ j.2) :
    (show BlockSpace E G from (a, j)) ∈ closure (ladderRow E G a ha k) := by
  apply (mem_closure_iff_nhds_basis (hasBasis_basic E G a j)).2
  intro m _
  exact ⟨_, ⟨tripleEquiv (j, m), rfl⟩,
    centre_mem_basic E G a ha j m m le_rfl ⟨k, Nat.lt_succ_of_le hkj⟩⟩

/-- The closure of a chosen ladder row contains every later block at the same or greater height. -/
theorem mem_closure_ladderRow_later (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ)
    (b : OmegaOne) (hab : a ≤ b) (j : NewIndex) (hkj : k ≤ j.2) :
    (show BlockSpace E G from (b, j)) ∈ closure (ladderRow E G a ha k) := by
  induction b using
      (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
      generalizing j with
  | h b ih =>
    rcases eq_or_lt_of_le hab with rfl | hab
    · exact mem_closure_ladderRow_same E G a ha k j hkj
    · have hb : 0 < b.toOrd.val := ha.trans ((toOrd_lt_iff a b).2 hab)
      let L := G.ladder ⟨blockCoordinate b 0, isSuccLimit_blockStart b hb⟩
      have hbound : blockCoordinate a 0 < blockCoordinate b 0 :=
        (blockCoordinate_lt_start_iff a b 0).2 hab
      obtain ⟨N, hN⟩ := partition_eventually_above L j hbound
      have hclose : (show BlockSpace E G from (b, j)) ∈
          closure (closure (ladderRow E G a ha k)) := by
        apply (mem_closure_iff_nhds_basis (hasBasis_basic E G b j)).2
        intro m _
        let n := max m N
        let y : BlockSpace E G := physicalEquiv.symm (L.point (tripleEquiv (j, n)), k)
        have hy : physicalEquiv y = (L.point (tripleEquiv (j, n)), k) :=
          physicalEquiv.apply_symm_apply _
        have hyb : y.1 < b := by
          apply (blockCoordinate_lt_start_iff y.1 b y.2.1).1
          change (physicalEquiv y).1 < blockCoordinate b 0
          rw [hy]
          exact L.below _
        have hay : a ≤ y.1 := by
          by_contra hn
          have hlt := (blockCoordinate_lt_start_iff y.1 a y.2.1).2 (lt_of_not_ge hn)
          have hlt' : (physicalEquiv y).1 < blockCoordinate a 0 := hlt
          rw [hy] at hlt'
          exact (not_lt_of_ge (hN n (le_max_right m N)).le) hlt'
        have hyheight : y.2.2 = k := congrArg Prod.snd hy
        refine ⟨y, ?_, ?_⟩
        · exact ih y.1 hyb hay y.2 (by rw [hyheight])
        · exact centre_mem_basic E G b hb j m n (le_max_left m N)
            ⟨k, Nat.lt_succ_of_le hkj⟩
      simpa only [closure_closure] using hclose

/-- In original ordinal coordinates, the ladder row closes over the whole upper-right rectangle. -/
theorem upper_rectangle_subset_closure_ladderRow
    (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ) :
    {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
      closure (ladderRow E G a ha k) := by
  intro x hx
  have hax : a ≤ x.1 := by
    by_contra h
    have hlt := (blockCoordinate_lt_start_iff x.1 a x.2.1).2 (lt_of_not_ge h)
    exact (not_lt_of_ge hx.1) hlt
  exact mem_closure_ladderRow_later E G a ha k x.1 hax x.2 hx.2

end TopologyByExample.NyikosDowker
