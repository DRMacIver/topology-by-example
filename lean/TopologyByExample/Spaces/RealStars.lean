/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Stars indexed by directed edges on the real line

Roots see rows on the ends of nearby edges. Two arms on each edge
link those rows through a middle row. In the permanent version each
root keeps an isolated point and each arm keeps its full rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.RealStars

/-- Left and right depths specify how long the rows remain visible. -/
structure Edge where
  /-- Initial point. -/
  x : ℝ
  /-- Final point. -/
  y : ℝ
  /-- Depth at the initial point. -/
  k : ℕ
  /-- Depth at the final point. -/
  m : ℕ
  /-- The left depth controls the length of the edge. -/
  close : dist y x < 1 / ((k : ℝ) + 1)

/-- The endpoint on one side of an edge. -/
def Edge.atSide (e : Edge) (b : Bool) : ℝ := if b then e.y else e.x

/-- The depth on the corresponding side. -/
def Edge.depth (e : Edge) (b : Bool) : ℕ := if b then e.m else e.k

/-- Nonisolated points. -/
inductive Node
  /-- A root for each real number. -/
  | root (x : ℝ)
  /-- A point linking an end row to the middle row. -/
  | arm (e : Edge) (b : Bool)

/-- Isolated points. -/
inductive Leaf
  /-- A private point for a root. -/
  | single (x : ℝ)
  /-- A point in one of the three rows, with none labelling the middle. -/
  | row (e : Edge) (b : Option Bool) (j : ℕ)

/-- The flag specifies whether the nodes keep permanent isolated points. -/
inductive Space (v : Bool)
  /-- A nonisolated point. -/
  | node (p : Node)
  /-- An isolated point. -/
  | leaf (a : Leaf)

open Node Leaf Space

variable {v : Bool}

/-- Incidence of a leaf at depth n. -/
def sees (v : Bool) (n : ℕ) : Node → Leaf → Prop
  | root x, single y => v = true ∧ x = y
  | root x, row e (some b) _ => x = e.atSide b ∧ n ≤ e.depth b
  | root _, row _ none _ => False
  | arm _ _, single _ => False
  | arm e b, row f c j =>
    e = f ∧ (c = none ∨ c = some b) ∧ (v = true ∨ n ≤ j)

theorem sees_mono {n m : ℕ} (hm : n ≤ m) (p : Node) (a : Leaf) :
    sees v m p a → sees v n p a := by
  cases p <;> cases a with
  | single => exact id
  | row e c j =>
    cases c <;> simp only [sees] <;> grind

instance (v : Bool) : TopologicalSpace (Space v) where
  IsOpen U := ∀ p, node p ∈ U → ∃ n, ∀ a, sees v n p a → leaf a ∈ U
  isOpen_univ _ _ := ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hw p hp := by
    obtain ⟨n, hn⟩ := hu p hp.1
    obtain ⟨m, hm⟩ := hw p hp.2
    exact ⟨max n m, fun a ha ↦ ⟨hn a (sees_mono (le_max_left _ _) p a ha),
      hm a (sees_mono (le_max_right _ _) p a ha)⟩⟩
  isOpen_sUnion _ h p hp := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := h _ hu p hx
    exact ⟨n, fun a ha ↦ mem_sUnion.mpr ⟨_, hu, hn _ ha⟩⟩

instance (v : Bool) : Nonempty (Space v) := ⟨node (root 0)⟩

instance (v : Bool) : Nontrivial (Space v) :=
  ⟨node (root 0), leaf (single 0), by simp⟩

/-- A basic neighbourhood of a node. -/
def basic (v : Bool) (p : Node) (n : ℕ) : Set (Space v) :=
  insert (node p) (leaf '' {a | sees v n p a})

theorem node_mem {p q : Node} {n : ℕ} :
    node q ∈ basic v p n ↔ q = p := by simp [basic]

theorem leaf_mem {p : Node} {a : Leaf} {n : ℕ} :
    leaf a ∈ basic v p n ↔ sees v n p a := by simp [basic]

theorem open_basic (v : Bool) (p : Node) (n : ℕ) : IsOpen (basic v p n) := by
  intro q hq
  obtain rfl := node_mem.mp hq
  exact ⟨n, fun _ ha ↦ leaf_mem.mpr ha⟩

theorem open_leaf (a : Leaf) : IsOpen ({leaf a} : Set (Space v)) :=
  fun _ h ↦ by simp at h

theorem exists_basic {U : Set (Space v)} (ho : IsOpen U) {p : Node} (hp : node p ∈ U) :
    ∃ n, basic v p n ⊆ U := by
  obtain ⟨n, hn⟩ := ho p hp
  exact ⟨n, insert_subset hp (image_subset_iff.mpr fun a ha ↦ hn _ ha)⟩

theorem submaximal (v : Bool) : SubmaximalSpace (Space v) := by
  intro D hd _ _
  refine ⟨0, fun a _ ↦ ?_⟩
  obtain ⟨_, ha, hx⟩ := hd.inter_open_nonempty _ (open_leaf a) (singleton_nonempty _)
  exact (mem_singleton_iff.mp ha) ▸ hx

theorem t1 : T1Space (Space false) := by
  constructor
  intro x
  rw [← isOpen_compl_iff]
  intro p _
  cases x with
  | node => exact ⟨0, fun _ _ ↦ by simp⟩
  | leaf a =>
    suffices ∃ n, ¬sees false n p a by
      obtain ⟨n, hn⟩ := this
      exact ⟨n, fun _ ha he ↦ hn (Space.leaf.inj he ▸ ha)⟩
    cases a with
    | single => cases p <;> exact ⟨0, by simp [sees]⟩
    | row e c j =>
      cases p with
      | arm => exact ⟨j+1, by simp [sees]⟩
      | root =>
        cases c with
        | none => exact ⟨0, id⟩
        | some b => exact ⟨e.depth b + 1, by simp [sees]⟩

theorem almostP : AlmostPSpace (Space true) := by
  rintro A hg ⟨x, hx⟩
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  suffices ∃ a, leaf a ∈ ⋂ n, U n by
    obtain ⟨a, ha⟩ := this
    exact ⟨_, interior_maximal (singleton_subset_iff.mpr ha) (open_leaf a) (mem_singleton _)⟩
  cases x with
  | leaf a => exact ⟨a, hx⟩
  | node p =>
    have h : ∃ a, ∀ n, sees true n p a := by
      cases p with
      | root x => exact ⟨single x, fun _ ↦ ⟨rfl, rfl⟩⟩
      | arm e b => exact ⟨row e none 0, fun _ ↦ ⟨rfl, .inl rfl, .inl rfl⟩⟩
    obtain ⟨a, ha⟩ := h
    refine ⟨a, mem_iInter.mpr fun n ↦ ?_⟩
    obtain ⟨m, hm⟩ := ho n p (mem_iInter.mp hx n)
    exact hm _ (ha m)

end TopologyByExample.RealStars
