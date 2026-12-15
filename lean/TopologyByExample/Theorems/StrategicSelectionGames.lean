/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Strategically Rothberger spaces with `Gδ` points are countable

Galvin's theorem: if the second player has a winning strategy in the Rothberger game and every point
is a `Gδ`, then the space is countable. The proof builds a countable tree of histories of the
game, in which the nodes are indexed by finite sequences of natural numbers. The tree
construction (`node`, `path`, `play`) is stated for an arbitrary rule `c` choosing the next move
from the history so far, and is reused for the games theorem of Telgársky in
`TopologyByExample.Theorems.TelgarskyMenger`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.SatE

variable {X : Type*}

/-- The history `p` up to turn `n`, followed by the move `U` at every later turn. -/
def extend (p : ℕ → Set (Set X)) (n : ℕ) (U : Set (Set X)) : ℕ → Set (Set X) :=
  fun i ↦ if i < n then p i else U

theorem extend_of_lt {p : ℕ → Set (Set X)} {n i : ℕ} {U : Set (Set X)} (h : i < n) :
    extend p n U i = p i := by
  simp [extend, h]

theorem extend_of_le {p : ℕ → Set (Set X)} {n i : ℕ} {U : Set (Set X)} (h : n ≤ i) :
    extend p n U i = U := by
  simp [extend, not_lt.mpr h]

/-- The history reached by following the sequence of choices `s` (most recent choice first):
the choice `k` after the history `p` of length `n` is the move `c p n k`. -/
def node (c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)) : List ℕ → ℕ → Set (Set X)
  | [] => fun _ ↦ ∅
  | k :: s => Function.update (node c s) s.length (c (node c s) s.length k)

/-- The branch of choices determined by a rule `g` choosing the next number from the previous
ones (most recent first). -/
def path (g : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => g (path g n) :: path g n

/-- The sequence of moves along the branch `path g`. -/
def play (c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)) (g : List ℕ → ℕ) (n : ℕ) : Set (Set X) :=
  c (node c (path g n)) n (g (path g n))

theorem length_path (g : List ℕ → ℕ) (n : ℕ) : (path g n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [path, ih]

theorem node_cons_self {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {s : List ℕ} {k : ℕ} :
    node c (k :: s) s.length = c (node c s) s.length k := by
  simp [node]

theorem play_def {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {g : List ℕ → ℕ} {n : ℕ} :
    play c g n = c (node c (path g n)) n (g (path g n)) := by
  simp [play]

theorem node_cons_of_lt {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {s : List ℕ} {k i : ℕ}
    (h : i < s.length) : node c (k :: s) i = node c s i := by
  simp [node, Function.update_of_ne h.ne]

/-- The history along the branch agrees with the moves played. -/
theorem node_path_of_lt {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} {g : List ℕ → ℕ}
    {i m : ℕ} (h : i < m) : node c (path g m) i = play c g i := by
  have h' : i + 1 ≤ m := h
  induction m, h' using Nat.le_induction with
  | base =>
    simp [path, node, play, length_path]
  | succ m hm ih =>
    rw [path, node_cons_of_lt (by rw [length_path]; omega)]
    exact ih (by omega)

/-- A history-dependent response to the branch only sees the history so far and the current move. -/
theorem response_play {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)}
    {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hF : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n) (g : List ℕ → ℕ) (n : ℕ) :
    F (play c g) n = F (extend (node c (path g n)) n (play c g n)) n := by
  refine hF _ _ n fun i hi ↦ ?_
  rcases hi.lt_or_eq with hi | rfl
  · simp [extend, hi, node_path_of_lt hi]
  · simp [extend]

variable [TopologicalSpace X]

/-- The legal moves along the branch, if the rule always makes legal moves after legal
histories. -/
theorem play_legal {c : (ℕ → Set (Set X)) → ℕ → ℕ → Set (Set X)} (g : List ℕ → ℕ)
    (hc : ∀ p n k, (∀ i < n, CoverGames.Legal .point (p i)) → CoverGames.Legal .point (c p n k)) :
    ∀ n, CoverGames.Legal .point (play c g n) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    refine hc _ _ _ fun i hi ↦ ?_
    rw [node_path_of_lt hi]
    exact ih i hi

/-- **Galvin's theorem.** A strategically Rothberger space with `Gδ` points is countable. -/
theorem countable_of_strategicallyRothberger_gdeltaPoints
    (hG : ∀ x : X, IsGδ ({x} : Set X)) (h : CoverGames.Wins .point .one .history X) :
    Countable X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  choose V hVo hV using fun x : X ↦ (hG x).eq_iInter_nat
  have claim : ∀ (p : ℕ → Set (Set X)) (n : ℕ), ∃ (x : X) (c : ℕ → Set (Set X)),
      (∀ i < n, CoverGames.Legal .point (p i)) → ∀ k, CoverGames.Legal .point (c k) ∧
        ∃ w ∈ F (extend p n (c k)) n, w ⊆ V x k := by
    intro p n
    by_cases hp : ∀ i < n, CoverGames.Legal .point (p i)
    · have sub : ∃ x : X, ∀ W : Set X, IsOpen W → x ∈ W → ∃ U, CoverGames.Legal .point U ∧
          ∃ w ∈ F (extend p n U) n, w ⊆ W := by
        by_contra hcon
        push Not at hcon
        choose W hWo hxW hW using hcon
        have hL : CoverGames.Legal .point (range W) := by
          refine ⟨⟨_, ⟨hX.some, rfl⟩⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
          · rintro _ ⟨x, rfl⟩
            exact hWo x
          · rintro _ ⟨x, rfl⟩
            exact ⟨_, ⟨x, rfl⟩, singleton_subset_iff.mpr (hxW x)⟩
        have hLe : ∀ i, CoverGames.Legal .point (extend p n (range W) i) := by
          intro i
          by_cases hi : i < n
          · simpa [extend, hi] using hp i hi
          · simpa [extend, hi] using hL
        obtain ⟨hs, -⟩ := hw _ hLe
        obtain ⟨a, ha⟩ : ∃ a, F (extend p n (range W)) n = {a} := (hs n).2
        have hmem : a ∈ range W := by
          have := (hs n).1 (show a ∈ F (extend p n (range W)) n by rw [ha]; rfl)
          simpa [extend] using this
        obtain ⟨y, rfl⟩ := hmem
        exact hW y (range W) hL (W y) (by rw [ha]; rfl) subset_rfl
      obtain ⟨x, hx⟩ := sub
      have hxk : ∀ k, x ∈ V x k := fun k ↦ by
        have : x ∈ ({x} : Set X) := rfl
        rw [hV x] at this
        exact mem_iInter.mp this k
      choose c hc using fun k ↦ hx (V x k) (hVo x k) (hxk k)
      exact ⟨x, c, fun _ k ↦ hc k⟩
    · exact ⟨hX.some, fun _ ↦ ∅, fun hp' ↦ absurd hp' hp⟩
  choose xs cs hxc using claim
  refine Function.Surjective.countable (f := fun s : List ℕ ↦ xs (node cs s) s.length) ?_
  intro y
  by_contra hy
  push Not at hy
  have hk : ∀ s : List ℕ, ∃ k, y ∉ V (xs (node cs s) s.length) k := by
    intro s
    by_contra hcon
    push Not at hcon
    have : y ∈ ({xs (node cs s) s.length} : Set X) := by
      rw [hV]
      exact mem_iInter.mpr hcon
    exact hy s this.symm
  choose g hg using hk
  have hlegal : ∀ n, CoverGames.Legal .point (play cs g n) :=
    play_legal g fun p n k hp ↦ (hxc p n hp k).1
  obtain ⟨hs, hcov⟩ := hw (play cs g) hlegal
  obtain ⟨u, hu, hyu⟩ := hcov {y} ⟨y, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hpre : ∀ i < n, CoverGames.Legal .point (node cs (path g n) i) := fun i hi ↦ by
    rw [node_path_of_lt hi]
    exact hlegal i
  obtain ⟨w, hw1, hw2⟩ := (hxc _ n hpre (g (path g n))).2
  have hplay : play cs g n = cs (node cs (path g n)) n (g (path g n)) := rfl
  rw [← hplay, ← response_play hF'] at hw1
  obtain ⟨a, ha⟩ : ∃ a, F (play cs g) n = {a} := (hs n).2
  rw [ha] at hn hw1
  have hua : u = a := hn
  have hwa : w = a := hw1
  have := hg (path g n)
  rw [length_path] at this
  exact this (hw2 (hwa.trans hua.symm ▸ hyu rfl))

end TopologyByExample.SatE
