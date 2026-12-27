/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.DiscreteSubset

/-!
# Transversal fans on a tree of sequences

Each partial transversal picks branches through distinct successors
of a single prefix. Give it an isolated point. A branch is a tip
whose neighbourhoods use all its incident transversals at
sufficiently high levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set

variable {K : Type}

/-- Two branches split at level n. -/
def Split (n : ℕ) (x y : ℕ → K) : Prop :=
  (∀ i < n, x i = y i) ∧ x n ≠ y n

theorem Split.ne {n : ℕ} {x y : ℕ → K} (h : Split n x y) : x ≠ y :=
  fun he ↦ h.2 (congrFun he _)

theorem Split.unique {n m : ℕ} {x y : ℕ → K} (h : Split n x y) (g : Split m x y) :
    n = m :=
  le_antisymm (le_of_not_gt fun hm ↦ g.2 (h.1 m hm))
    (le_of_not_gt fun hn ↦ h.2 (g.1 n hn))

theorem split_of_ne {x y : ℕ → K} (h : x ≠ y) : ∃ n, Split n x y := by
  classical
  obtain ⟨n, hn, hm⟩ := wellFounded_lt.has_min {i | x i ≠ y i}
    (show {i | x i ≠ y i}.Nonempty from Function.ne_iff.mp h)
  exact ⟨n, fun i hi ↦ Classical.byContradiction fun hne ↦ hm i hne hi, hn⟩

/-- At most one branch through each successor of a common prefix. -/
def Transversal (n : ℕ) (B : Set (ℕ → K)) : Prop := B.Pairwise (Split n)

/-- A family of partial transversals at every level. -/
structure Data (K : Type) where
  /-- The selected sets of branches. -/
  level : ℕ → Set (Set (ℕ → K))
  /-- Branches in a given set first differ at the specified level. -/
  valid : ∀ n, ∀ B ∈ level n, Transversal n B

namespace Data

/-- An isolated point, recording the level and one selected transversal. -/
@[ext] structure Node (M : Data K) where
  /-- The level of the node. -/
  n : ℕ
  /-- Its incident branches. -/
  points : Set (ℕ → K)
  /-- The selected set is present on this level. -/
  mem_level : points ∈ M.level n

/-- The underlying set of a transversal fan. -/
inductive Space (M : Data K)
  | tip : (ℕ → K) → Space M
  | node : M.Node → Space M

open Space

variable (M : Data K)

/-- A basic neighbourhood at a tip. -/
def basic (x : ℕ → K) (k : ℕ) : Set M.Space :=
  {p | match p with
    | tip y => y = x
    | node u => k ≤ u.n ∧ x ∈ u.points}

variable {M} {x y : ℕ → K} {u : M.Node} {k l : ℕ}

@[simp] theorem tip_mem_basic : tip y ∈ M.basic x k ↔ y = x := Iff.rfl

@[simp] theorem node_mem_basic :
    node u ∈ M.basic x k ↔ k ≤ u.n ∧ x ∈ u.points := Iff.rfl

theorem basic_mono (h : k ≤ l) : M.basic x l ⊆ M.basic x k := by
  rintro (z | v) hv
  · exact tip_mem_basic.mpr (tip_mem_basic.mp hv)
  exact node_mem_basic.mpr ⟨h.trans (node_mem_basic.mp hv).1, (node_mem_basic.mp hv).2⟩

theorem Node.split (u : M.Node) (hx : x ∈ u.points) (hy : y ∈ u.points) (hne : x ≠ y) :
    Split u.n x y :=
  M.valid _ _ u.mem_level hx hy hne

theorem Node.subsingleton {v : M.Node} (h : u.n ≠ v.n) :
    (u.points ∩ v.points).Subsingleton := by
  intro x hx y hy
  exact Classical.byContradiction fun he ↦ h
    ((u.split hx.1 hy.1 he).unique (v.split hx.2 hy.2 he))

end Data

end TopologyByExample.TransversalFans
