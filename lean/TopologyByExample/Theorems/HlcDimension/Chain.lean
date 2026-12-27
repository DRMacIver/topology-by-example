/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Walk
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.TypeStar

/-!
# A shortest chain of closed links

Shortening a walk shows that nonconsecutive links in a shortest
chain are disjoint, and only the first and last links can reach
the corresponding ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

namespace Domain

variable {d : Domain X}

/-- A shortest walk between the ends. -/
structure Chain (d : Domain X) where
  /-- Index of the last link before padding. -/
  n : ℕ
  /-- Sequence of links. -/
  links : ℕ → d.Link
  /-- Successive links intersect. -/
  walk : Walk n links
  /-- The last link meets the second end. -/
  finish : ((links n).piece ∩ d.goal).Nonempty
  /-- No shorter walk can reach the second end. -/
  least : ∀ m < n, ¬d.Through m

theorem exists_chain [LocallyConnectedSpace X] (d : Domain X) (h : NoLocalCuts X) :
    Nonempty (Chain d) := by
  classical
  let hh := exists_through d h
  obtain ⟨K, hw, he⟩ := Nat.find_spec hh
  exact ⟨⟨_, K, hw, he, fun _ hm ↦ Nat.find_min hh hm⟩⟩

namespace Chain

variable (c : Chain d) {i j : ℕ}

private theorem start_only (hi : i ≤ c.n)
    (hm : ((c.links i).piece ∩ d.start).Nonempty) : i = 0 := by
  by_contra hn
  apply c.least (c.n - i) (by omega)
  refine ⟨fun j ↦ c.links (i + j), ⟨by simpa, fun j hj ↦ ?_⟩, ?_⟩
  · exact c.walk.adj (i + j) (by omega)
  · simpa [Nat.add_sub_of_le hi] using c.finish

private theorem goal_only (hi : i ≤ c.n)
    (hm : ((c.links i).piece ∩ d.goal).Nonempty) : i = c.n := by
  by_contra hn
  exact c.least i (by omega) ⟨_, ⟨c.walk.start, fun j hj ↦ c.walk.adj j (hj.trans_le hi)⟩, hm⟩

private theorem near (hi : i ≤ c.n)
    (hm : ((c.links i).piece ∩ (c.links j).piece).Nonempty) : i ≤ j + 1 := by
  by_contra hn
  let m := c.n - (i - j - 1)
  let K (k : ℕ) := if k ≤ j then c.links k else c.links (k + (i - j - 1))
  apply c.least m (by unfold m; omega)
  refine ⟨K, ⟨by simpa [K] using c.walk.start, ?_⟩, ?_⟩
  · intro k hk
    unfold m at hk
    rcases lt_trichotomy k j with h | rfl | h
    · simp only [K, ite_eq_left h.le, ite_eq_left (Nat.succ_le_of_lt h)]
      exact c.walk.adj k (by omega)
    · rw [show K k = c.links k by simp [K],
        show K (k + 1) = c.links i by
          simp only [K, ite_eq_right (by omega : ¬ k + 1 ≤ k)]
          rw [show k + 1 + (i - k - 1) = i by omega]]
      rwa [inter_comm]
    · simp only [K, ite_eq_right h.not_ge, ite_eq_right (by omega : ¬ k + 1 ≤ j)]
      rw [show k + 1 + (i - j - 1) = k + (i - j - 1) + 1 by omega]
      exact c.walk.adj _ (by omega)
  · have he : K m = c.links c.n := by
      simp only [K, ite_eq_right (by unfold m; omega : ¬m ≤ j)]
      rw [show m + (i - j - 1) = c.n by unfold m; omega]
    exact he.symm ▸ c.finish

/-- Last ordinary label, with a margin of ten before the first label. -/
abbrev last : ℕ := c.n + 10

/-- Formal label for a connection made directly to the second end. -/
abbrev stop : ℕ := c.n + 20

/-- Ordinary labels. Zero and the stop label are reserved for the two
ends when reached without using a link. -/
def Ordinary (i : ℕ) : Prop := 10 ≤ i ∧ i ≤ c.last

/-- The link numbered i. -/
abbrev atIndex (i : ℕ) : d.Link := c.links (i - 10)

/-- The closed connected set at label i. -/
abbrev piece (i : ℕ) : Set X := (c.atIndex i).piece

theorem first_ordinary : c.Ordinary 10 := ⟨le_rfl, Nat.le_add_left _ _⟩

theorem last_ordinary : c.Ordinary c.last := ⟨Nat.le_add_left _ _, le_rfl⟩

theorem start : (c.piece 10 ∩ d.start).Nonempty := c.walk.start

theorem goal : (c.piece c.last ∩ d.goal).Nonempty := by
  simpa [piece, atIndex, last] using c.finish

theorem label_start (hi : c.Ordinary i) (hm : (c.piece i ∩ d.start).Nonempty) : i = 10 := by
  unfold Ordinary last at hi
  have := c.start_only (i := i - 10) (by omega) hm
  omega

theorem label_goal (hi : c.Ordinary i) (hm : (c.piece i ∩ d.goal).Nonempty) : i = c.last := by
  unfold Ordinary last at hi
  have := c.goal_only (i := i - 10) (by omega) hm
  unfold last
  omega

theorem close_labels (hi : c.Ordinary i) (hj : c.Ordinary j)
    (hm : (c.piece i ∩ c.piece j).Nonempty) : i ≤ j + 1 := by
  unfold Ordinary last at hi hj
  have := c.near (i := i - 10) (j := j - 10) (by omega) hm
  omega

theorem adjacent (hi : 10 ≤ i) (hj : i < c.last) :
    (c.piece i ∩ c.piece (i + 1)).Nonempty := by
  unfold last at hj
  unfold piece atIndex
  rw [show i + 1 - 10 = i - 10 + 1 by omega]
  exact c.walk.adj _ (by omega)

end Chain

end Domain

end TopologyByExample.HlcDimension
