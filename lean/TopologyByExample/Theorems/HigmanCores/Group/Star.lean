/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Chart
public import TopologyByExample.Theorems.HigmanCores.Group.Regions

/-!
# An attaching loop above the merged point

The new minimum lies under an entire graph circle. The tree
normalization makes both labels from the wedge vertex to the graph
edges trivial. The triangle rule first determines the labels from
the minimum to those edges, then the label to the opposite vertex.
In particular the fourth incidence of the circle also has label one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch Arc

/-- A vertex above the minimum with a direct or two-edge tree path from it. -/
def reached (j x : ℕ) : Bool :=
  link (keep j) j x &&
    (treeEdge j j x || (link (keep j) 308 x && treeEdge j 308 x))

/-- The minimum, the vertices reached directly, and vertices accessible
by returning along a parent edge. -/
def star (j x : ℕ) : Bool :=
  Nat.beq x j || reached j x ||
    (link (keep j) j x && link (keep j) x (up j x) && treeEdge j x (up j x) &&
      reached j (up j x))

/-- An image of a first-wing edge known to be trivial in any normalized chart. -/
def trivialImage (j x y : ℕ) : Bool :=
  treeEdge j (image j x) (image j y) ||
    (star j (image j x) && star j (image j y))

/-- Two bits per contraction, recording the circle above the new minimum. -/
def circles : ℕ := pack 256 [
    0xff0f0aafaf55a5a00505]

/-- The generator killed by the contraction. -/
def hit (i : Fin 40) : Fin 4 := ⟨blk 2 circles i.val, blk_lt _ _ _⟩

variable (i : Fin 40)

theorem root_edge : link (keep i.val) i.val 308 = true ∧ treeEdge i.val i.val 308 = true := by
  have h : ∀ j : Fin 40, link (keep j.val) j.val 308 = true ∧
      treeEdge j.val j.val 308 = true := by decide +kernel
  exact h i

theorem chosen : link left.nodes (left.generators (hit i)).1 (left.generators (hit i)).2 = true ∧
    trivialImage i.val (left.generators (hit i)).1 (left.generators (hit i)).2 = true := by
  have h : ∀ j : Fin 40,
      link left.nodes (left.generators (hit j)).1 (left.generators (hit j)).2 = true ∧
      trivialImage j.val (left.generators (hit j)).1 (left.generators (hit j)).2 = true := by
    decide +kernel
  exact h i

private def allParents (j x : ℕ) : Bool :=
  !MapSearch.bit left.nodes x || trivialImage j x (parent x)

set_option maxRecDepth 6000 in
-- Check that all original tree edges on this side are still trivial after quotienting.
private theorem parents_ok : natAll (fun j ↦ natAll (allParents j) ambient.n) 40 = true :=
  by decide +kernel

theorem parent_trivial {x : ℕ} (h : node left.nodes x = true) :
    trivialImage i.val x (parent x) = true := by
  have t := natAll_sound (natAll_sound parents_ok i.val i.isLt) x (node_iff.mp h).1
  rwa [allParents, MapSearch.bit_eq, (node_iff.mp h).2, Bool.not_true, Bool.false_or] at t

theorem forced_trivial {x y : ℕ} (h : link left.nodes x y = true)
    (hm : left.forced x y = true) : trivialImage i.val x y = true := by
  have hz : left.locked = 0 := rfl
  rw [Region.forced, hz, MapSearch.bit_eq, Nat.zero_testBit, Bool.false_and,
    Bool.or_false, marked, Bool.or_eq_true, Nat.beq_eq, Nat.beq_eq] at hm
  rcases hm with h' | h'
  · rw [← h']
    exact parent_trivial i (link_iff.mp h).1
  rw [← h', trivialImage, treeEdge, Bool.or_comm (Nat.beq _ _), Bool.and_comm]
  exact parent_trivial i (link_iff.mp h).2.1

namespace Normal

variable {i} {G : Type*} [Group G] {L : ℕ → ℕ → G} (h : Normal i L)

include h

theorem reached_one {x : ℕ} (hx : reached i.val x = true) : L i.val x = 1 := by
  rw [reached, Bool.and_eq_true, Bool.or_eq_true, Bool.and_eq_true] at hx
  rcases hx with ⟨hx, e | ⟨hv, hm⟩⟩
  · exact h.unit hx e
  rw [← h.mul (root_edge i).1 hv, h.unit (root_edge i).1 (root_edge i).2, h.unit hv hm,
    one_mul]

theorem star_one {x : ℕ} (hx : star i.val x = true) :
    x = i.val ∨ link (keep i.val) i.val x = true ∧ L i.val x = 1 := by
  simp only [star, Bool.or_eq_true, Nat.beq_eq, Bool.and_eq_true] at hx
  rcases hx with (hx | hx) | ⟨⟨⟨he, hxy⟩, ht⟩, hr⟩
  · exact Or.inl hx
  · refine Or.inr ⟨?_, h.reached_one hx⟩
    rw [reached, Bool.and_eq_true] at hx
    exact hx.1
  refine Or.inr ⟨he, ?_⟩
  have hmul := h.mul he hxy
  rwa [h.unit hxy ht, mul_one, h.reached_one hr] at hmul

theorem star_edge {x y : ℕ} (he : link (keep i.val) x y = true)
    (hx : star i.val x = true) (hy : star i.val y = true) : L x y = 1 := by
  have hn := (link_iff.mp he).2.2.1
  rcases h.star_one hy with rfl | ⟨_, hv⟩
  · rcases h.star_one hx with h | ⟨ht, _⟩
    · exact (hn.ne h).elim
    exact (hn.asymm (link_iff.mp ht).2.2.1).elim
  rcases h.star_one hx with rfl | ⟨ht, hu⟩
  · exact hv
  have hmul := h.mul ht he
  rwa [hu, one_mul, hv] at hmul

end Normal

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
