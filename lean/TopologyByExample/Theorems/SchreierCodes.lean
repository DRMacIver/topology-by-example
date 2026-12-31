/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SchreierSelection

/-!
# Reflecting block tests on an ω-hitting family

A set of integers and a function together determine a test on blocks.
Every block passing the test is either contained in the given set or
has two points close together according to the function. The test is
closed under admissible unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Schreier

open Set Cardinal


/-- A set with gaps prescribed by a function. -/
def Fast (g : ℕ → ℕ) (S : Set ℕ) : Prop :=
  ∀ i ∈ S, ∀ j ∈ S, i < j → g i < j

theorem Fast.mono {g : ℕ → ℕ} {S T : Set ℕ} (h : Fast g S) (hs : T ⊆ S) : Fast g T :=
  fun i hi j hj ↦ h i (hs hi) j (hs hj)

/-- Apply the reflection principle with the codes implicit. -/
theorem Small.reflect (hs : Small) {ι : Type} (P : ι → Block → Prop)
    (hu : ∀ i (a b e : Block), e.val = a.val ∪ b.val → P i a → P i b → P i e)
    (hp : ∀ W : ℕ → Set Block, (∀ n, Late (W n)) → ∃ i, ∀ n, ∃ a ∈ W n, P i a) :
    ∃ (I : Type), #I ≤ ℵ₁ ∧ ∃ f : I → ι, ∀ W : ℕ → Set Block, (∀ n, Late (W n)) →
      ∃ i, ∀ n, ∃ a ∈ W n, P (f i) a := by
  obtain ⟨c, hc, hs⟩ := hs
  let H (i) := c '' {a | P i a}
  have hm (a i) : c a ∈ H i ↔ P i a := hc.mem_set_image
  have hd : ∀ B ∈ range H, Closed c B := by
    rintro _ ⟨i, rfl⟩ a b e he ha hb
    exact (hm ..).mpr (hu i a b e he ((hm ..).mp ha) ((hm ..).mp hb))
  obtain ⟨G, hg, he, ht⟩ := hs _ hd (catches_iff.mpr fun W hw ↦ by
    obtain ⟨i, hi⟩ := hp W hw
    exact ⟨_, mem_range_self i, fun n ↦
      let ⟨a, ha, hh⟩ := hi n; ⟨a, ha, (hm ..).mpr hh⟩⟩)
  choose f hf using fun B : G ↦ hg B.property
  refine ⟨G, he, f, fun W hw ↦ ?_⟩
  obtain ⟨B, hb, hh⟩ := catches_iff.mp ht W hw
  refine ⟨⟨B, hb⟩, fun n ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := hh n
  exact ⟨a, ha, (hm ..).mp (by rw [hf]; exact h)⟩

/-- Every block is finite. -/
theorem Block.finite (a : Block) : a.val.Finite := by
  rcases a.val.eq_empty_or_nonempty with he | ⟨i, hi⟩
  · rw [he]
    exact finite_empty
  exact finite_coe_iff.mp (mk_lt_aleph0_iff.mp
    ((a.property i hi).trans_lt natCast_lt_aleph0))

/-- The points i for which the test W has a block contained in {i}. -/
private def singles (W : Set Block) : Set ℕ :=
  {i | ∃ a ∈ W, a.val ⊆ {i}}

private theorem pair_bound {W : Set Block} (hw : Late W) (n : ℕ) :
    ∃ d, (singles W).Finite →
      ∃ a ∈ W, ∀ g : ℕ → ℕ, (∀ i ≥ n, d ≤ g i) → ¬ Fast g a.val := by
  by_cases hf : (singles W).Finite
  · obtain ⟨m, hm⟩ := hf.bddAbove
    obtain ⟨a, ha, hab⟩ := hw (max m n)
    obtain ⟨d, hd⟩ := a.finite.bddAbove
    refine ⟨d, fun _ ↦ ⟨a, ha, fun g hg h ↦ ?_⟩⟩
    have he (i) (hi : i ∈ a.val) : a.val ⊆ {i} := by
      intro j hj
      apply le_antisymm
      · exact le_of_not_gt fun hlt ↦ (h i hi j hj hlt).not_ge
          ((hd hj).trans (hg i (le_max_right _ _ |>.trans (hab i hi).le)))
      exact le_of_not_gt fun hlt ↦ (h j hj i hi hlt).not_ge
        ((hd hi).trans (hg j (le_max_right _ _ |>.trans (hab j hj).le)))
    rcases a.val.eq_empty_or_nonempty with hh | ⟨i, hi⟩
    · exact (Nat.lt_succ_self m).not_ge (hm (show m + 1 ∈ singles W from
        ⟨a, ha, hh ▸ empty_subset _⟩))
    exact (hab i hi).not_ge ((hm (show i ∈ singles W from ⟨a, ha, he i hi⟩)).trans
      (le_max_left ..))
  exact ⟨0, fun hh ↦ (hf hh).elim⟩

/-- One member of the family contains all the chosen blocks that have
large gaps according to a single function. -/
theorem catches_fast {J : Set (Set ℕ)} (hj : Alpha.OmegaHitting J)
    (W : ℕ → Set Block) (hw : ∀ n, Late (W n)) :
    ∃ p : J × (ℕ → ℕ), ∀ n, ∃ a ∈ W n, Fast p.2 a.val → a.val ⊆ p.1.val := by
  classical
  choose d hd using fun n ↦ pair_bound (hw n) n
  let g (i) := (Finset.range (i + 1)).sup d
  let A (n) := if (singles (W n)).Infinite then singles (W n) else univ
  obtain ⟨B, hb, hh⟩ := hj A (fun n ↦ by
    dsimp [A]
    split
    · assumption
    exact infinite_univ)
  refine ⟨(⟨B, hb⟩, g), fun n ↦ ?_⟩
  by_cases ht : (singles (W n)).Infinite
  · obtain ⟨i, hi, hB⟩ := (hh n).nonempty
    rw [show A n = singles (W n) from ite_eq_left ht] at hi
    obtain ⟨a, ha, hs⟩ := hi
    exact ⟨a, ha, fun _ ↦ hs.trans (singleton_subset_iff.mpr hB)⟩
  obtain ⟨a, ha, hn⟩ := hd n (not_infinite.mp ht)
  exact ⟨a, ha, fun hf ↦ (hn g (fun i hi ↦
    Finset.le_sup (f := d) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))) hf).elim⟩

end TopologyByExample.Schreier
