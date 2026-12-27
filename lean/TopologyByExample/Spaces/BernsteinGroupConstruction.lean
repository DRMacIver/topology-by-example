/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupRequests
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# The subgroup construction along the first uncountable ordinal

Under CH each earlier chain has countable union. Its upper bound
can therefore absorb a new closed-set request and a new pair of
countable dense sets at the same stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open BernsteinRecursion Cardinal CDHBernstein

namespace Position

variable (F : Index → Closed ℝ) (d : Index → Test ℝ × Test ℝ)

/-- Under CH every prescribed list of closed sets and dense pairs
is satisfied by one invariant subgroup. -/
theorem realize (ch : continuum.{0} = ℵ₁) {B : Set ℝ} (hc : B.Countable) :
    ∃ p : BernsteinGroup.Position, B ⊆ p.X ∧ ∀ i, Split (F i) p ∧ Match (d i) p := by
  obtain ⟨p, hb, hp⟩ := initial hc
  let Ready (q : BernsteinGroup.Position) := B ⊆ q.X ∧ q.Small
  let Good (i : Index) (f : ∀ j, j < i → BernsteinGroup.Position) : Prop :=
    Monotone (fun j : Iio i ↦ f j.val j.property) ∧ ∀ j h, Ready (f j h)
  have step (i : Index) (f : ∀ j, j < i → BernsteinGroup.Position) :
      ∃ r, Good i f → (∀ j h, f j h ≤ r) ∧ Ready r ∧ Split (F i) r ∧ Match (d i) r := by
    by_cases hg : Good i f
    · have bound : ∃ q : BernsteinGroup.Position, (∀ j h, f j h ≤ q) ∧ Ready q := by
        rcases isEmpty_or_nonempty (Iio i) with ht | ht
        · exact ⟨p, fun j h ↦ isEmptyElim (⟨j, h⟩ : Iio i), hb, hp⟩
        obtain ⟨q, hq, hc⟩ := upper hg.1
        have hi : Countable (Iio i) :=
          mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((cardinal_initial i).trans_eq ch))
        obtain ⟨j⟩ := ht
        exact ⟨q, fun j h ↦ hq ⟨j, h⟩, (hg.2 _ j.property).1.trans (hq j).1,
          hc (fun j ↦ (hg.2 _ _).2) hi⟩
      obtain ⟨q, hq, hB, hc⟩ := bound
      obtain ⟨r, hr, hrc, hs⟩ := perform hc (F i) (d i)
      exact ⟨r, fun _ ↦ ⟨fun j hj ↦ (hq j hj).trans hr, ⟨hB.trans hr.1, hrc⟩, hs⟩⟩
    · exact ⟨p, fun h ↦ (hg h).elim⟩
  choose nextStage hnext using step
  let s := wellFounded_lt.fix (C := fun _ : Index ↦ BernsteinGroup.Position) nextStage
  have hs (i : Index) : (∀ j < i, s j ≤ s i) ∧ Ready (s i) ∧
      Split (F i) (s i) ∧ Match (d i) (s i) := by
    induction i using (wellFounded_lt (α := Index)).induction with
    | h i ih =>
      have he : s i = nextStage i (fun j _ ↦ s j) :=
        WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ BernsteinGroup.Position) nextStage i
      rw [he]
      apply hnext
      refine ⟨?_, fun j hj ↦ (ih j hj).2.1⟩
      intro j k hjk
      exact (lt_or_eq_of_le hjk).elim
        (fun hl ↦ (ih k.val k.property).1 j.val hl) (fun heq ↦ heq ▸ le_rfl)
  have hm : Monotone s := fun i j hij ↦
    (lt_or_eq_of_le hij).elim ((hs j).1 i) (fun heq ↦ heq ▸ le_rfl)
  have : Nonempty Index := mk_ne_zero_iff.mp (cardinal_index.trans_ne continuum_ne_zero)
  obtain ⟨q, hq, -⟩ := upper hm
  let j := Classical.arbitrary Index
  exact ⟨q, (hs j).2.1.1.trans (hq j).1,
    fun i ↦ ⟨split_mono _ (hq i) (hs i).2.2.1, match_mono _ (hq i) (hs i).2.2.2⟩⟩

end Position

end TopologyByExample.BernsteinGroup
