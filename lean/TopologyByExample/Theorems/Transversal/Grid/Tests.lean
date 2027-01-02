/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Tests for convergence on a grid

The basic test asks for finite intersection with a given set.
Two elementary forms of unboundedness will give obstructions to
the full and partial transversal dichotomies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

variable {I R : Type}

/-- The vertical section in row `r`. -/
def sectionAt (A : Set (R × ℕ)) (r : R) : Set ℕ := {m | (r, m) ∈ A}

/-- Each test meets each row only finitely. -/
def RowFinite (E : I → Set (R × ℕ)) : Prop :=
  ∀ i r, (sectionAt (E i) r).Finite

/-- A set passes the tests if it meets each one finitely. -/
def Passes (E : I → Set (R × ℕ)) (A : Set (R × ℕ)) : Prop :=
  ∀ i, (A ∩ E i).Finite

/-- A partial graph whose domain is `J`. -/
def graph (g : R → ℕ) (J : Set R) : Set (R × ℕ) := (fun r ↦ (r, g r)) '' J

/-- An increasing unbounded family can beat any prescribed bounds at
infinitely many indices of a prescribed infinite set. -/
theorem often {f : I → ℕ → ℕ} (hm : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    {S : Set ℕ} (hs : S.Infinite) (g : ℕ → ℕ) :
    ∃ i, {n ∈ S | g n ≤ f i n}.Infinite := by
  choose r hr he using fun n ↦ hs.exists_gt n
  by_contra! hn
  apply hu
  refine ⟨g ∘ r, ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨N, hN⟩ := (hn i).bddAbove
  filter_upwards [eventually_gt_atTop N] with n h
  exact ((hm i (he n)).le).trans (le_of_not_ge fun hl ↦
    (h.trans (he n)).not_ge (hN (show r n ∈ {n ∈ S | g n ≤ f i n} from ⟨hr n, hl⟩)))

/-- An unbounded family must escape a recursive upper bound infinitely
often along the graph of at least one member. -/
theorem jumps {f : I → ℕ → ℕ} (hu : IsUnbounded (range f)) (g : ℕ × ℕ → ℕ) :
    ∃ i, {n | g (n, f i n) ≤ f i (n + 1)}.Infinite := by
  classical
  choose u hm hb using fun n ↦ exists_strictMono_majorant (fun k ↦ g (n, k))
  let a (p : ℕ × ℕ) : ℕ → ℕ :=
    Nat.rec p.2 fun n y ↦ if n < p.1 then y else u n y
  obtain ⟨b, hb'⟩ := exists_bound_sequence (fun n ↦ a (Nat.unpair n))
  by_contra! hn
  apply hu
  refine ⟨b, ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨N, hN⟩ := (hn i).bddAbove
  let p := (N + 1, f i (N + 1))
  have ha (n) (h : n ≤ p.1) : a p n = p.2 := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change (if n < p.1 then a p n else u n (a p n)) = p.2
      rw [ite_eq_left (show n < p.1 from h), ih (Nat.le_of_succ_le h)]
  have he (n) (h : p.1 ≤ n) : f i n ≤ a p n := by
    induction n, h using Nat.le_induction with
    | base => rw [ha _ le_rfl]
    | succ n h ih =>
      change f i (n + 1) ≤ if n < p.1 then a p n else u n (a p n)
      rw [ite_eq_right (not_lt.mpr h)]
      exact le_trans (le_of_not_ge fun hl ↦ (show N < n from h).not_ge (hN hl))
        ((hb n _).trans ((hm n).monotone ih))
  have co := hb' (Nat.pair p.1 p.2)
  rw [Nat.unpair_pair, Prod.mk.eta] at co
  exact EventuallyLE.trans (eventually_atTop.mpr ⟨p.1, he⟩) co

end TopologyByExample.Alpha.Transversal.Grid
