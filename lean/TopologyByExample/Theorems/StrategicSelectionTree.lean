/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A point that cannot be avoided in a tree of plays

Restrict the first player in a point-cover game to moves whose histories
belong to a fixed family. For a winning strategy and each point there is
a reachable history at which every permitted move forces the second player
to cover that point. Otherwise a recursive play avoids the point forever.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.CoverGames.PointTree

/-- A length and a sequence of covers, relevant only below that length. -/
abbrev Node (X : Type*) := ℕ × (ℕ → Set (Set X))

variable {X : Type*}

/-- Empty history. -/
def root : Node X := (0, fun _ ↦ ∅)

/-- Append a move and repeat it at all subsequent indices. -/
def extend (p : Node X) (W : Set (Set X)) : Node X :=
  (p.1 + 1, fun i ↦ if i < p.1 then p.2 i else W)

variable [TopologicalSpace X]

/-- The initial segment consists of legal moves. -/
def Valid (p : Node X) : Prop := ∀ i < p.1, Legal .point (p.2 i)

private theorem extension_legal {p : Node X} (h : Valid p) {W : Set (Set X)}
    (hw : Legal .point W) (i : ℕ) : Legal .point ((extend p W).2 i) := by
  by_cases hi : i < p.1
  · simpa only [extend, ite_eq_left hi] using h i hi
  simpa only [extend, ite_eq_right hi] using hw

/-- A winning strategy has a history that forces coverage of any prescribed point,
relative to the allowed continuations. -/
theorem force_point {r : Size} (h : Wins .point r .history X) :
    ∃ F : Node X → Set (Set X) → Set (Set X),
      (∀ p, Valid p → ∀ W, Legal .point W → F p W ⊆ W ∧ r.allows (F p W)) ∧
      ∀ x (T : Set (Node X)), root ∈ T →
        ∃ p ∈ T, Valid p ∧ ∀ W, Legal .point W → extend p W ∈ T →
          ∃ A ∈ F p W, x ∈ A := by
  classical
  obtain ⟨g, hg, hw⟩ := h.out
  let F (p : Node X) (W : Set (Set X)) := g (extend p W).2 p.1
  refine ⟨F, fun p hp W hW ↦ ?_, fun x T ht ↦ ?_⟩
  · have ha := (hw _ (extension_legal hp hW)).1 p.1
    exact ⟨by simpa only [F, extend, lt_self_iff_false, ite_false] using ha.1, ha.2⟩
  by_contra! hn
  choose! W hW he hm using hn
  let p : ℕ → Node X := Nat.rec root fun _ q ↦ extend q (W q)
  have hp (n) : p (n + 1) = extend (p n) (W (p n)) := rfl
  have hlen (n) : (p n).1 = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  have hs (n) : p n ∈ T ∧ Valid (p n) := by
    induction n with
    | zero => exact ⟨ht, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
    | succ n ih =>
      exact ⟨he _ ih.1 ih.2, fun i _ ↦ extension_legal ih.2 (hW _ ih.1 ih.2) i⟩
  let U (i : ℕ) := (p (i + 1)).2 i
  have hu (i) : Legal .point (U i) :=
    (hs (i + 1)).2 i (lt_of_lt_of_eq (Nat.lt_succ_self _) (hlen _).symm)
  have heq (i n : ℕ) (hin : i ≤ n) : U i = (p (n + 1)).2 i := by
    induction n, hin using Nat.le_induction with
    | base => rfl
    | succ n hin ih =>
      have hi : i < (p (n + 1)).1 :=
        lt_of_lt_of_eq (Nat.lt_succ_of_le hin) (hlen _).symm
      rw [hp (n + 1)]
      exact ih.trans (ite_eq_left hi).symm
  obtain ⟨A, ha, hx⟩ := (hw U hu).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hA⟩ := mem_iUnion.mp ha
  rw [hg U (p (n + 1)).2 n (heq · n ·)] at hA
  have ht' : A ∈ g (p (n + 1)).2 (p n).1 := (hlen n).symm ▸ hA
  exact hm _ (hs n).1 (hs n).2 A ht' (hx rfl)

end TopologyByExample.CoverGames.PointTree
