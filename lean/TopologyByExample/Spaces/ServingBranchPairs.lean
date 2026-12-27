/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ServingBranchCut

/-!
# Choosing pairs subject to countably many covers

Each cover can swallow the points chosen so far in a member that still
leaves room to choose further points. A decreasing sequence of permissible
sets ensures that each such member contains every point eventually chosen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ServingBranch

open SplitBranch

variable {X : Type} [Levels X] {S : Set (Branch X)} {K : Set X} {t : ℝ}

/-- A family has a member covering any specified finite set of points and
leaving room for further choices near the cut. -/
def Ample (S : Set (Branch X)) (t : ℝ) (D : Set (Set X)) : Prop :=
  ∀ F : Finset X, ∃ U ∈ D, ↑F ⊆ U ∧ Room S t U

private structure Condition (S : Set (Branch X)) (t : ℝ) where
  seen : Finset X
  allowed : Set X
  room : Room S t allowed
  subset : ↑seen ⊆ allowed

private def Step (K : Set X) (a : ℝ) (W : Set X) (D : Set (Set X))
    (p q : Condition S t) : Prop :=
  p.seen ⊆ q.seen ∧ q.allowed ⊆ p.allowed ∧ (∃ U ∈ D, q.allowed ⊆ U) ∧
    (∃ x ∈ q.seen, x ∈ W ∩ K ∧ 0 < height x ∧ a < height x) ∧
    ∃ y ∈ q.seen, y ∈ W \ K ∧ t < height y

private theorem extend (h : Supply S K t) {a : ℝ} (ha : a < t) {W : Set X}
    (hw : Room S t W) {D : Set (Set X)} (hd : Ample S t D) (p : Condition S t) :
    ∃ q : Condition S t, Step K a W D p q := by
  classical
  obtain ⟨U, hu, hsub, hr⟩ := hd p.seen
  have hroom := p.room.inter hr
  obtain ⟨⟨x, ⟨hx, hx'⟩, hxK, hx0, hxa⟩, ⟨y, ⟨hy, hy'⟩, hyK, hyt⟩⟩ :=
    h.2 _ (hroom.inter hw) a ha
  let q : Condition S t := {
    seen := insert x (insert y p.seen)
    allowed := p.allowed ∩ U
    room := hroom
    subset := by
      rw [Finset.coe_insert, Finset.coe_insert]
      exact insert_subset hx (insert_subset hy (subset_inter p.subset hsub)) }
  exact ⟨q, (Finset.subset_insert _ _).trans (Finset.subset_insert _ _), inter_subset_left,
    ⟨U, hu, inter_subset_right⟩, ⟨x, Finset.mem_insert_self _ _, ⟨hx', hxK⟩, hx0, hxa⟩,
    y, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _), ⟨hy', hyK⟩, hyt⟩

/-- Given one ample family per stage, select pairs of points so that each
family has a member containing the entire collection of selected points. -/
theorem pairs (h : Supply S K t) {a : ℕ → ℝ} (ha : ∀ i, a i < t) {W : ℕ → Set X}
    (hw : ∀ i, Room S t (W i)) {D : ℕ → Set (Set X)} (hd : ∀ i, Ample S t (D i)) :
    ∃ l u : ℕ → X, (∀ i, l i ∈ W i ∩ K ∧ 0 < height (l i) ∧ a i < height (l i)) ∧
      (∀ i, u i ∈ W i \ K ∧ t < height (u i)) ∧
      ∀ i, ∃ U ∈ D i, range l ∪ range u ⊆ U := by
  choose f hf using fun i ↦ extend h (ha i) (hw i) (hd i)
  let p : ℕ → Condition S t := Nat.rec ⟨∅, univ, room_univ S t, subset_univ _⟩ f
  have hp (i) : Step K (a i) (W i) (D i) (p i) (p (i + 1)) := hf i (p i)
  have hseen : Monotone fun i ↦ (p i).seen := monotone_nat_of_le_succ fun i ↦ (hp i).1
  have hallowed : Antitone fun i ↦ (p i).allowed := antitone_nat_of_succ_le fun i ↦ (hp i).2.1
  have hs (i j : ℕ) : ↑(p i).seen ⊆ (p j).allowed := by
    rcases le_total i j with hij | hij
    · exact fun _ hx ↦ (p j).subset (hseen hij hx)
    exact (p i).subset.trans (hallowed hij)
  choose l hl hl' using fun i ↦ (hp i).2.2.2.1
  choose u hu hu' using fun i ↦ (hp i).2.2.2.2
  refine ⟨l, u, hl', hu', fun i ↦ ?_⟩
  obtain ⟨U, hU, hsub⟩ := (hp i).2.2.1
  refine ⟨U, hU, ?_⟩
  rintro _ (⟨j, rfl⟩ | ⟨j, rfl⟩)
  · exact hsub (hs (j + 1) (i + 1) (hl j))
  exact hsub (hs (j + 1) (i + 1) (hu j))

end TopologyByExample.ServingBranch
