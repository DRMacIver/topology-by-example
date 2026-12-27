/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.OrdinalGuessHull
public import TopologyByExample.OpenProblems.Resolved.OrdinalLadders

/-!
# Projecting a ladder onto common limit points

Projection sends each entry to the largest common limit point below or
equal to it, allowing zero. When these limit points are cofinal, the
projected list contains a strictly increasing cofinal ladder. In a
decreasing sequence of ω₂ such projections, all ω₁ entries stabilize
by a single stage.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section
open Set

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests.Guess

/-- Common limit points of H below or equal to x. -/
def points (H : Set (Set Big)) (x : Big) : Set Big :=
  {y | y ≤ x ∧ ∀ A ∈ H, Hit A y}

/-- Round x down to a common limit point for H. -/
noncomputable def project (H : Set (Set Big)) (x : Big) : Big := sSup (points H x)

private theorem project_ge (H : Set (Set Big)) (x y : Big) (h : y ≤ x)
    (hy : ∀ A ∈ H, Hit A y) : y ≤ project H x :=
  le_csSup (s := points H x) ⟨x, fun _ hz ↦ hz.1⟩ ⟨h, hy⟩

private theorem project_le (H : Set (Set Big)) (x : Big) : project H x ≤ x := by
  have hb : ⊥ ∈ points H x := ⟨bot_le, fun _ _ _ h ↦ (not_lt_bot h).elim⟩
  exact csSup_le ⟨_, hb⟩ (fun _ hz ↦ hz.1)

theorem project_hit (H : Set (Set Big)) (x : Big) (A : Set Big) (ha : A ∈ H) :
    Hit A (project H x) := by
  have hb : ⊥ ∈ points H x := ⟨bot_le, fun _ _ _ h ↦ (not_lt_bot h).elim⟩
  intro y hy
  obtain ⟨z, hz, hyz⟩ := exists_lt_of_lt_csSup (s := points H x) ⟨_, hb⟩ hy
  obtain ⟨u, hu, h₁, h₂⟩ := hz.2 A ha y hyz
  exact ⟨u, hu, h₁, h₂.trans_le (project_ge H x z hz.1 hz.2)⟩

private theorem project_anti {H H' : Set (Set Big)} (h : H ⊆ H') (x : Big) :
    project H' x ≤ project H x :=
  project_ge H x _ (project_le H' x) fun A ha ↦ project_hit H' x A (h ha)

private theorem bound (i : OmegaOne) (v : ∀ k, k < i → OmegaOne) :
    ∃ u, i ≤ u ∧ ∀ k, ∀ h : k < i, v k h ≤ u := by
  have := (OmegaOne.countable_Iio i).to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun k : Iio i ↦ v k k.property)
  exact ⟨max i b, le_max_left _ _, fun k h ↦
    (hb (mem_range_self (f := fun a : Iio i ↦ v a a.property) ⟨k, h⟩)).trans (le_max_right _ _)⟩

/-- A cofinal sequence of common limit points makes the projection cofinal.
Thin this projection to get a strictly increasing sequence. -/
theorem thin (H : Set (Set Big)) {d : Big} {f t : OmegaOne → Big}
    (hf : Ladder d f) (ht : Ladder d t) (h : ∀ i, ∀ A ∈ H, Hit A (t i)) :
    ∃ s, Ladder d s ∧ ∀ i, ∃ k, s i = project H (f k) := by
  have rise (i : OmegaOne) : ∃ k, f i < project H (f k) := by
    obtain ⟨j, hj⟩ := ht.2.2 _ (hf.2.1 i)
    obtain ⟨k, hk⟩ := hf.2.2 _ (ht.2.1 j)
    exact ⟨k, hj.trans_le (project_ge H _ _ hk.le (h j))⟩
  let step (i : OmegaOne) (v : ∀ k, k < i → OmegaOne) : OmegaOne :=
    (rise (bound i v).choose).choose
  let a := wellFounded_lt.fix (C := fun _ : OmegaOne ↦ OmegaOne) step
  have gt (i) : f (bound i (fun k _ ↦ a k)).choose < project H (f (a i)) := by
    rw [show a i = step i (fun k _ ↦ a k) from wellFounded_lt.fix_eq step i]
    exact (rise _).choose_spec
  refine ⟨fun i ↦ project H (f (a i)), ⟨?_, ?_, ?_⟩, fun i ↦ ⟨a i, rfl⟩⟩
  · intro i j hij
    exact (project_le H _).trans_lt ((hf.1.monotone
      ((bound j (fun k _ ↦ a k)).choose_spec.2 i hij)).trans_lt (gt j))
  · exact fun i ↦ (project_le H _).trans_lt (hf.2.1 _)
  · intro x hx
    obtain ⟨i, hi⟩ := hf.2.2 _ hx
    exact ⟨i, (hi.trans_le (hf.1.monotone
      (bound i (fun k _ ↦ a k)).choose_spec.1)).trans (gt i)⟩

/-- A single stage at which every projected entry has reached its minimum. -/
theorem stable (H : Stage → Set (Set Big)) (hm : Monotone H) (f : OmegaOne → Big) :
    ∃ j, ∀ k, j ≤ k → ∀ i, project (H j) (f i) = project (H k) (f i) := by
  have : Nonempty Stage := by
    obtain ⟨b, _⟩ := bound_stage (fun _ ↦ Ordinal.ToType.mk ⟨0,
      Cardinal.ord_pos.mpr (Order.bot_lt_succ _)⟩)
    exact ⟨b⟩
  have least (i) : ∃ j, ∀ k, project (H j) (f i) ≤ project (H k) (f i) := by
    let S := range (fun j ↦ project (H j) (f i))
    have hs : S.Nonempty := range_nonempty _
    obtain ⟨j, hj⟩ := wellFounded_lt.min_mem S hs
    refine ⟨j, fun k ↦ ?_⟩
    change project (H j) (f i) = _ at hj
    rw [hj]
    exact le_of_not_gt (wellFounded_lt.not_lt_min S (mem_range_self k))
  choose u hu using least
  obtain ⟨j, hj⟩ := bound_stage u
  refine ⟨j, fun k hk i ↦ le_antisymm ?_ (project_anti (hm hk) _)⟩
  exact (project_anti (hm (hj i).le) _).trans (hu i k)

end TopologyByExample.OpenProblems.Resolved.OrdinalTests.Guess
