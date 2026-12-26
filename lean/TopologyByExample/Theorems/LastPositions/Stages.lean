/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LastPositions.Diagonal

/-!
# Extending the tests and taking unions

At a successor stage choose a point meeting the designated diagonal.
For the proposed matrix either add a point disqualifying one of its rows
or retain a selection as a new test. A union of a chain of stages preserves
richness because a patch involves only finitely many tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.LastPositions

private theorem split_patch {G : Set Test} {o : Test} {A : Set C}
    (h : Patch (insert o G) A) :
    Patch G A ∨ ∃ B, Patch G B ∧ ∃ N, A = B ∩ tail o N := by
  induction h with
  | clopen h => exact Or.inl (.clopen h)
  | @restrict A U _ h ih =>
    rcases ih with ha | ⟨B, hb, N, rfl⟩
    · exact Or.inl (ha.restrict h)
    exact Or.inr ⟨_, hb.restrict h, N, inter_right_comm _ _ _⟩
  | @cut A p _ hp N ih =>
    rcases hp with he | hp
    · have : p = o := he
      subst o
      rcases ih with ha | ⟨B, hb, L, rfl⟩
      · exact Or.inr ⟨A, ha, N, rfl⟩
      rcases le_total L N with h | h
      · exact Or.inr ⟨B, hb, L, inter_eq_self_of_subset_left
          (fun _ hx j hj ↦ hx.2 j (h.trans hj))⟩
      exact Or.inr ⟨B, hb, N, by
        rw [inter_assoc, inter_eq_self_of_subset_right
          (show tail p N ⊆ tail p L from fun _ hx j hj ↦ hx j (h.trans hj))]⟩
    rcases ih with ha | ⟨B, hb, L, rfl⟩
    · exact Or.inl (ha.cut hp N)
    exact Or.inr ⟨_, hb.cut hp N, L, inter_right_comm _ _ _⟩

private theorem at_stage {I : Type} [LinearOrder I] [Nonempty I] {G : I → Set Test}
    (hg : Monotone G) {A : Set C} (ha : Patch (⋃ i, G i) A) : ∃ i, Patch (G i) A := by
  induction ha with
  | clopen h => exact ⟨Classical.arbitrary _, .clopen h⟩
  | restrict _ h ih =>
    obtain ⟨i, hi⟩ := ih
    exact ⟨i, hi.restrict h⟩
  | cut _ h N ih =>
    obtain ⟨i, hi⟩ := ih
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact ⟨max i j, (hi.mono (hg (le_max_left _ _))).cut (hg (le_max_right _ _) hj) N⟩

/-- A stage records the imposed tests together with the points already chosen. -/
public abbrev Stage := Set Test × Set C

/-- Each stage is countable and all its tests are respected on its points. -/
@[expose] public def Sound (S : Stage) : Prop :=
  S.1.Countable ∧ Valid S.1 ∧ Rich S.1 ∧ S.2.Countable ∧ D ⊆ S.2 ∧
    ∀ x ∈ S.2, Eligible S.1 x

/-- The union of stages always contains the countable core. -/
@[expose] public def collect {I : Type} (S : I → Stage) : Stage :=
  (⋃ i, (S i).1, D ∪ ⋃ i, (S i).2)

/-- Each stage contributes all of its tests and points. -/
public theorem le_collect {I : Type} (S : I → Stage) (i : I) : S i ≤ collect S :=
  ⟨subset_iUnion (fun j ↦ (S j).1) i,
    (subset_iUnion (fun j ↦ (S j).2) i).trans subset_union_right⟩

/-- At a union, all points still respect all tests. -/
public theorem eligible_collect {I : Type} [LinearOrder I] {S : I → Stage}
    (hm : Monotone S) (hs : ∀ i, Sound (S i)) :
    ∀ x ∈ (collect S).2, Eligible (collect S).1 x := by
  intro x hx o ho
  obtain ⟨i, hi⟩ := mem_iUnion.mp ho
  rcases hx with hd | hx
  · exact ((hs i).2.1 o hi).2 x hd
  obtain ⟨j, hj⟩ := mem_iUnion.mp hx
  exact (hs (max i j)).2.2.2.2.2 x ((hm (le_max_right i j)).2 hj)
    o ((hm (le_max_left i j)).1 hi)

/-- Soundness persists at every countable limit. -/
public theorem sound_collect {I : Type} [LinearOrder I] [Countable I] {S : I → Stage}
    (hm : Monotone S) (hs : ∀ i, Sound (S i)) : Sound (collect S) := by
  refine ⟨countable_iUnion fun i ↦ (hs i).1, ?_, ?_, ScaleSets.countable_finiteSupport.union
    (countable_iUnion fun i ↦ (hs i).2.2.2.1), subset_union_left, eligible_collect hm hs⟩
  · intro o ho
    obtain ⟨i, hi⟩ := mem_iUnion.mp ho
    exact (hs i).2.1 o hi
  change Rich (⋃ i, (S i).1)
  rcases isEmpty_or_nonempty I with he | hne
  · rw [iUnion_of_empty]
    exact rich_empty
  intro A ha
  obtain ⟨i, hi⟩ := at_stage (G := fun i ↦ (S i).1) (fun _ _ h ↦ (hm h).1) ha
  exact (hs i).2.2.1 _ hi

/-- The stage meets a diagonal and either records a successful selection
or includes a point testifying that a row is defective. -/
@[expose] public def Meets (S : Stage) (M : Matrix) (g : ℕ → ℕ) : Prop :=
  (∃ x ∈ S.2, ∀ n, ∃ j ≥ n, x ∈ label (Nat.pair j (g j))) ∧
  ((∀ n x, x ∈ S.2 → ∀ᶠ m in atTop, x ∈ (M n m).val) →
    ∃ k, selected M k ∈ S.1)

/-- A single step meeting a designated diagonal and matrix. -/
public theorem extend_stage (S : Stage) (M : Matrix) (g : ℕ → ℕ) :
    ∃ T : Stage, S ≤ T ∧ (Sound S → Sound T ∧ Meets T M g) := by
  classical
  by_cases hs : Sound S
  · obtain ⟨hc, hv, hr, hp, hd, he⟩ := hs
    obtain ⟨x, hx, hh⟩ := exists_hits_diagonal hc hv hr g
    let B := insert x S.2
    have hb : B.Countable := hp.insert _
    have hd' : D ⊆ B := hd.trans (subset_insert _ _)
    have he' : ∀ y ∈ B, Eligible S.1 y := by
      rintro y (rfl | hy)
      · exact hx
      exact he y hy
    by_cases ha : Active S.1 M
    · obtain ⟨k, hsel, hkeep⟩ := diagonal hc hv hr ha B hb he'
      refine ⟨(insert (selected M k) S.1, B), ⟨subset_insert _ _, subset_insert _ _⟩, fun _ ↦
        ⟨⟨hc.insert _, ?_, ?_, hb, hd', ?_⟩, ⟨x, mem_insert _ _, hh⟩, fun _ ↦
          ⟨k, mem_insert _ _⟩⟩⟩
      · rintro o (rfl | ho)
        · exact ⟨fun n ↦ (M n (k n)).property.1, fun y hy ↦ hsel y (hd' hy)⟩
        exact hv o ho
      · intro A hA s
        rcases split_patch hA with h | ⟨E, hE, N, rfl⟩
        · exact hr A h s
        exact hkeep E hE s N
      · rintro y hy o (rfl | ho)
        · exact hsel y hy
        exact he' y hy o ho
    unfold Active at ha
    obtain ⟨n, hn⟩ := not_forall.mp ha
    obtain ⟨y, hy⟩ := not_forall.mp hn
    obtain ⟨hy', hfail⟩ := not_imp.mp hy
    refine ⟨(S.1, insert y B), ⟨Subset.rfl, (subset_insert _ _).trans (subset_insert _ _)⟩,
      fun _ ↦ ⟨⟨hc, hv, hr, hb.insert _, hd'.trans (subset_insert _ _), ?_⟩,
        ⟨x, mem_insert_of_mem _ (mem_insert _ _), hh⟩,
        fun h ↦ (hfail (h n y (mem_insert _ _))).elim⟩⟩
    rintro z (rfl | hz)
    · exact hy'
    exact he' z hz
  exact ⟨S, le_rfl, fun h ↦ (hs h).elim⟩

end TopologyByExample.LastPositions
