/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Ranks

/-!
# Assigning distinct simultaneous limits above all prescribed entries

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

/-- The countable dense seed in the original topology. -/
def seed : Set Points := range (denseSeq Points)

theorem dense_seed : Dense seed := denseRange_denseSeq Points

theorem seed_countable : seed.Countable := countable_range _

instance : Nonempty Request := by
  refine ⟨⟨fun _ ↦ denseSeq Points, ?_⟩⟩
  change ¬ (⋂ _ : ℕ, closure seed).Countable
  rw [iInter_const, dense_seed.closure_eq, ← le_aleph0_iff_set_countable, mk_univ, mk_points]
  exact aleph0_lt_continuum.not_ge

/-- The special simultaneous limit is outside the seed and strictly
above every entry in all rows. -/
def Valid (q : Request) (x : Points) : Prop :=
  x ∈ targets q.val ∧ x ∉ seed ∧ ∀ i n, rank (q.val i n) < rank x

private theorem fresh (q : Request) (i : Stage) (old : Iio i → Points) :
    ∃ x, Valid q x ∧ x ∉ range old := by
  obtain ⟨b, hb⟩ := bound
    ((seed_countable.union (countable_iUnion fun n ↦ countable_range (q.val n))).image rank)
  have hcard : #(rank.symm '' Iio b ∪ range old : Set Points) < 𝔠 :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      (mk_image_le.trans_lt (small b)) (mk_range_le.trans_lt (small i)))
  have hn : ¬ targets q.val ⊆ rank.symm '' Iio b ∪ range old :=
    fun h ↦ hcard.not_ge ((many q).trans (mk_le_mk_of_subset h))
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
  have hbx : b ≤ rank x :=
    le_of_not_gt fun h ↦ hx' (.inl ⟨rank x, h, rank.symm_apply_apply x⟩)
  refine ⟨x, ?_⟩
  exact ⟨⟨hx, fun h ↦ (hb _ ⟨x, .inl h, rfl⟩).not_ge hbx, fun j n ↦
    lt_of_lt_of_le (hb _ ⟨_, .inr (mem_iUnion.mpr ⟨j, mem_range_self n⟩), rfl⟩) hbx⟩,
    fun h ↦ hx' (.inr h)⟩

private def run (q : Stage → Request) : Stage → Points :=
  wellFounded_lt.fix (C := fun _ : Stage ↦ Points) fun i old ↦
    (fresh (q i) i (fun j ↦ old j.val j.property)).choose

private theorem run_spec (q : Stage → Request) (i : Stage) :
    Valid (q i) (run q i) ∧ run q i ∉ range (fun j : Iio i ↦ run q j.val) := by
  rw [run, WellFounded.fix_eq]
  exact (fresh (q i) i (fun j ↦ run q j.val)).choose_spec

/-- There are enough points even if continuum is singular. No two
requests compete for the rows at one point. -/
theorem assignment : ∃ p : Request ↪ Points, ∀ q, Valid q (p q) := by
  let e := Classical.choice enumerate
  let q := Function.invFun e
  have hne : ∀ {i j}, i < j → run q i ≠ run q j := fun {i j} hij he ↦
    (run_spec q j).2 ⟨⟨i, hij⟩, he⟩
  have hi : Function.Injective (run q) := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ hne h he.symm) (le_of_not_gt fun h ↦ hne h he)
  refine ⟨⟨_, hi.comp e.injective⟩, fun r ↦ ?_⟩
  have hr : q (e r) = r := Function.leftInverse_invFun e.injective r
  have hv := (run_spec q (e r)).1
  rw [hr] at hv
  exact hv

end

end TopologyByExample.UltrafilterRows
