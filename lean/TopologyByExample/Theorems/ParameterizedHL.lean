/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.Fusion
public import TopologyByExample.Theorems.ParameterizedHL.Ranks

/-!
# Halpern–Läuchli with an infinite-set parameter

For any finite product of binary trees and any finite colouring of the level
products with the additional parameter of a subset of the level, there are
nonempty perfect sets, an infinite set of levels and a single colour. For
every infinite subsequence, infinitely many of its own levels have this
colour throughout the product, with the parameter given by the subsequence
strictly below that level.

The main result is `TopologyByExample.ParameterizedHL.parametrized_halpern_lauchli`.
The two-factor version `TopologyByExample.ParameterizedHL.two_trees` takes a separate
argument for each string. For the mathematical proof see `notes/halpern-lauchli/README.md`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set

variable {d : ℕ} {D : Type}

/-- The current grid, active requests, and a lower bound on the next level. -/
structure Stage (L : Limit d D) (G : Levels d D) (e : D) where
  /-- A finite front in each factor. -/
  front : Front d
  /-- All the rank and history pairs we need to remember. -/
  tasks : Finset Request
  /-- The least permitted level. -/
  floor : ℕ
  /-- All active requests certify the same colour throughout the grid. -/
  valid : ∀ a ∈ tasks, ∀ u ∈ boxes front, (row L G a.1 a.2).holds u e

variable {L : Limit d D} {G : Levels d D} {e : D}

/-- Conditions on two successive stages of the fusion. -/
structure Advances (η : Rank) (n b : ℕ) (p q : Stage L G e) : Prop where
  /-- The chosen level respects the previous lower bound. -/
  le : p.floor ≤ b
  /-- The next level must be strictly larger. -/
  floor : q.floor = b + 1
  /-- Every cylinder splits and diameters shrink. -/
  splits : ∀ j, Splits n (p.front j) (q.front j)
  /-- Old requests persist, and we can descend as well as restart. -/
  follows : Follows η b p.tasks q.tasks
  /-- Any active request at rank zero yields a hit at this very level. -/
  hit : ∀ t, (0, t) ∈ p.tasks → ∀ u ∈ boxes q.front, (G b t).holds u e

/-- A single grid refinement handles all requests and all rank-zero hits. -/
theorem advance {η σ : Rank} (hlt : η < σ) (heq : row L G η = row L G σ)
    (n : ℕ) (p : Stage L G e) : ∃ q b, Advances η n b p q := by
  have hsplit (a) (ha : a ∈ p.tasks) (v) (hv : v ∈ boxes (split n p.front)) :
      (row L G a.1 a.2).holds v e := by
    obtain ⟨u, hu, hvu⟩ := boxes_split hv
    exact (row L G a.1 a.2).mono (p.valid a ha u hu) hvu
  obtain ⟨i, hi, φ, hφ⟩ :=
    row_step L G p.tasks (boxes (split n p.front)) e hsplit p.floor η
  let F := refineFront (split n p.front) φ
  let P (a : Request) := ∀ u ∈ boxes F, (row L G a.1 a.2).holds u e
  have kept (a) (ha : a ∈ p.tasks) : P a := by
    intro v hv
    obtain ⟨u, hu, rfl⟩ := boxes_refineFront hv
    exact (row L G a.1 a.2).mono (hsplit a ha u hu) (φ.run_le u)
  have fresh (a) (ha : a ∈ p.tasks) (v) (hv : v ∈ boxes F) :
      (inputs L G a.1 a.2 i).holds v e := by
    obtain ⟨u, hu, rfl⟩ := boxes_refineFront hv
    exact hφ a ha u hu
  have down (a) (ha : a ∈ p.tasks) (hne : a.1 ≠ 0) : P (lower i a.1, insert i.1 a.2) := by
    intro u hu
    simpa only [inputs, hne, ↓reduceIte] using fresh a ha u hu
  have reset (t) (ht : P (η, t)) : P (σ, t) := by
    intro u hu
    change (row L G σ t).holds u e
    rw [← heq]
    exact ht u hu
  obtain ⟨S, hS, hP⟩ := exists_follows hlt hi p.tasks P kept down reset
  let q : Stage L G e := ⟨F, S, i.1 + 1, hP⟩
  refine ⟨q, i.1, hi.1, rfl, splits_refine n p.front φ, hS, ?_⟩
  intro t ht u hu
  simpa only [inputs, ↓reduceIte] using fresh (0, t) ht u hu

/-- Infinite-set parametrisation for arbitrary persistent decisions, with the
successful levels drawn from the given infinite subsequence. -/
theorem simultaneous_levels [Finite D] [Nonempty D] (G : Levels d D) :
    ∃ (P : Fin d → Set Path) (A : Set ℕ) (e : D),
      (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧ A.Infinite ∧
      ∀ B ⊆ A, B.Infinite →
      {k ∈ B | ∀ x : Fin d → Path, (∀ j, x j ∈ P j) →
        ∃ u, (∀ j, x j ∈ cone (u j)) ∧ (G k (cut B k)).holds u e}.Infinite := by
  classical
  obtain ⟨L⟩ := exists_jointLimit d D Index
  obtain ⟨η, σ, hlt, heq⟩ := repeat_row L G
  obtain ⟨u, _, e, he⟩ := (row L G σ ∅).dense default
  let p₀ : Stage L G e := ⟨fun j ↦ {u j}, {(σ, ∅)}, 0, by
    intro a ha v hv
    obtain rfl := Finset.mem_singleton.mp ha
    have h : v = u := funext fun j ↦ Finset.mem_singleton.mp (mem_boxes.mp hv j)
    exact h.symm ▸ he⟩
  choose next b hnext using fun (n : ℕ) (p : Stage L G e) ↦ advance hlt heq n p
  let p : ℕ → Stage L G e := Nat.rec p₀ next
  let a (n : ℕ) := b n (p n)
  have step (n : ℕ) : Advances η n (a n) (p n) (p (n + 1)) := hnext n (p n)
  have ha : StrictMono a := by
    apply strictMono_nat_of_lt_succ
    intro n
    have h := (step (n + 1)).le
    rw [(step n).floor] at h
    exact h
  let P (j : Fin d) := branches (fun n ↦ (p n).front j)
  refine ⟨P, range a, e, ?_, infinite_range_of_injective ha.injective, ?_⟩
  · intro j
    exact branches_perfect (Finset.singleton_nonempty (u j)) (fun n ↦ (step n).splits j)
  intro B hB hinf
  apply infinite_iff_exists_gt.mpr
  intro N
  obtain ⟨m, hm, hb, hz⟩ := rank_zero_hits ha hB hinf
    (S := fun n ↦ (p n).tasks) (η := η) ⟨σ, hlt, Finset.mem_singleton_self _⟩
    (fun n ↦ (step n).follows) N
  refine ⟨a m, ⟨hb, ?_⟩, hm⟩
  intro x hx
  obtain ⟨v, hv, hxv⟩ := exists_box_for_paths (p (m + 1)).front x
    (fun j ↦ mem_iInter.mp (hx j) (m + 1))
  exact ⟨v, hxv, (step m).hit _ hz v hv⟩

/-- Initial segment of length `k` of a branch in Cantor space. -/
def initial (k : ℕ) (x : Path) : Fin k → Bool := fun i ↦ x i

/-- A colouring parametrised by an arbitrary subset of the current level. -/
abbrev Colouring (d : ℕ) (D : Type) :=
  ∀ k : ℕ, Set (Fin k) → (Fin d → Fin k → Bool) → D

/-- Each level colouring yields a decision by extending the cylinders until
all their branches have the same initial segments at that level. -/
def levelDecisions (g : Colouring d D) : Levels d D := fun k t ↦
  ⟨fun u e ↦ ∀ x : Fin d → Path, (∀ j, x j ∈ cone (u j)) →
      g k {i | i.val ∈ t} (fun j ↦ initial k (x j)) = e,
    by
      intro p
      choose x hx using fun j ↦ cone_nonempty (p j)
      choose n hn using fun j ↦ node_le_of_mem (hx j)
      refine ⟨fun j ↦ node (x j) (max k (n j)), fun j ↦ hn j _ (le_max_right ..),
        g k {i | i.val ∈ t} (fun j ↦ initial k (x j)), fun y hy ↦ ?_⟩
      apply congrArg (g k {i | i.val ∈ t})
      funext j i
      exact hy j i.val (i.isLt.trans_le (le_max_left ..)),
    fun h hle x hx ↦ h x fun j ↦ cone_mono (hle j) (hx j)⟩

/-- **Parametrised Halpern–Läuchli for finite products.** There are nonempty
perfect sets and an infinite set `A` such that every infinite subset `B` of
`A` has infinitely many levels in `B` at which the entire product has one
fixed colour, with the parameter given by the elements of `B` below that level.
The colour is the same for all `B` and all these levels. -/
theorem parametrized_halpern_lauchli [Finite D] [Nonempty D]
    (g : ∀ k : ℕ, Set (Fin k) → (Fin d → Fin k → Bool) → D) :
    ∃ (P : Fin d → Set (ℕ → Bool)) (A : Set ℕ) (e : D),
      (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧ A.Infinite ∧
      ∀ B ⊆ A, B.Infinite →
      {k ∈ B | ∀ u : Fin d → Fin k → Bool, (∀ j, u j ∈ initial k '' P j) →
        g k {i | i.val ∈ B} u = e}.Infinite := by
  obtain ⟨P, A, e, hp, hA, h⟩ := simultaneous_levels (levelDecisions g)
  refine ⟨P, A, e, hp, hA, fun B hB hinf ↦ (h B hB hinf).mono ?_⟩
  rintro k ⟨hb, hk⟩
  refine ⟨hb, fun u hu ↦ ?_⟩
  choose x hx he using hu
  obtain ⟨v, hxv, hg⟩ := hk x hx
  have hcut : {i : Fin k | i.val ∈ cut B k} = {i : Fin k | i.val ∈ B} := by
    ext i
    simp only [mem_ofPred_eq, mem_cut, i.isLt, true_and]
  rw [← funext he, ← hcut]
  exact hg x hxv

/-- The two-tree case with separate arguments for the two strings. -/
theorem two_trees [Finite D] [Nonempty D]
    (g : ∀ k : ℕ, Set (Fin k) → (Fin k → Bool) → (Fin k → Bool) → D) :
    ∃ (P Q : Set (ℕ → Bool)) (A : Set ℕ) (e : D),
      P.Nonempty ∧ Perfect P ∧ Q.Nonempty ∧ Perfect Q ∧ A.Infinite ∧
      ∀ B ⊆ A, B.Infinite →
      {k ∈ B | ∀ u ∈ initial k '' P, ∀ v ∈ initial k '' Q,
        g k {i | i.val ∈ B} u v = e}.Infinite := by
  obtain ⟨P, A, e, hp, hA, hall⟩ :=
    parametrized_halpern_lauchli (d := 2) (fun k t x ↦ g k t (x 0) (x 1))
  refine ⟨P 0, P 1, A, e, (hp 0).1, (hp 0).2, (hp 1).1, (hp 1).2, hA,
    fun B hB hinf ↦ (hall B hB hinf).mono ?_⟩
  rintro k ⟨hb, hk⟩
  refine ⟨hb, fun u hu v hv ↦ ?_⟩
  let x : Fin 2 → Fin k → Bool := Fin.cons u (fun _ ↦ v)
  have hx (j : Fin 2) : x j ∈ initial k '' P j := by
    cases j using Fin.cases with
    | zero => exact hu
    | succ j =>
      obtain rfl := Subsingleton.elim j 0
      exact hv
  exact hk x hx

end TopologyByExample.ParameterizedHL
