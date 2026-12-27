/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Regions
public import TopologyByExample.Theorems.HigmanCores.Group.Tree

/-!
# The two upper regions of a contracted diagram

The enlarged first wing and the outer region are upper sets covering
the ambient order. The second is retained in every core. The intersection
is exactly the upper closure of the four attaching vertices in the
first wing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch

theorem relink {s t x y : ℕ} (h : link s x y = true)
    (hx : node t x = true) (hy : node t y = true) : link t x y = true :=
  link_iff.mpr ⟨hx, hy, (link_iff.mp h).2.2⟩

private def upper (s : ℕ) : Bool :=
  natAll (fun y ↦ MapSearch.bit s y || Nat.beq (Nat.land (ambient.row y) s) 0) ambient.n

set_option maxRecDepth 5000 in
private theorem first_upper : upper first.piece = true := by decide +kernel

set_option maxRecDepth 5000 in
private theorem outer_upper : upper outer.nodes = true := by decide +kernel

private theorem upwards {s t x y : ℕ} (hu : upper t = true) (h : link s x y = true)
    (hx : node t x = true) : node t y = true := by
  have hy := (node_iff.mp (link_iff.mp h).2.1).1
  have ht := natAll_sound hu y hy
  rw [Bool.or_eq_true, MapSearch.bit_eq, Nat.beq_eq] at ht
  refine node_iff.mpr ⟨hy, ht.resolve_right ?_⟩
  intro he
  have hc : (ambient.row y &&& t).testBit x = true := by
    rw [Nat.testBit_and, Bool.and_eq_true]
    exact ⟨(link_iff.mp h).2.2.2, (node_iff.mp hx).2⟩
  rw [show ambient.row y &&& t = 0 from he, Nat.zero_testBit] at hc
  exact Bool.false_ne_true hc

theorem first_link {s x y : ℕ} (h : link s x y = true)
    (hx : node first.piece x = true) : link first.piece x y = true :=
  relink h hx (upwards first_upper h hx)

theorem outer_link {s x y : ℕ} (h : link s x y = true)
    (hx : node outer.nodes x = true) : link outer.nodes x y = true :=
  relink h hx (upwards outer_upper h hx)

theorem cover {s x : ℕ} (hx : node s x = true) :
    node first.piece x = true ∨ node outer.nodes x = true := by
  have h : first.piece ||| outer.nodes = full 338 := by decide +kernel
  have ht := (node_iff.mp hx).1
  have hm : (first.piece ||| outer.nodes).testBit x = true := by
    rw [h, testBit_full, decide_eq_true (show x < 338 from ambient_n ▸ ht)]
  rw [Nat.testBit_lor, Bool.or_eq_true] at hm
  exact hm.imp (fun h ↦ node_iff.mpr ⟨ht, h⟩) (fun h ↦ node_iff.mpr ⟨ht, h⟩)

theorem locked {x : ℕ} (hx : node outer.nodes x = true) :
    MapSearch.bit outer.locked x = true ↔ node first.piece x = true := by
  have h : outer.locked = first.piece &&& outer.nodes := by decide +kernel
  rw [MapSearch.bit_eq, h, Nat.testBit_and, (node_iff.mp hx).2, Bool.and_true, node_iff,
    and_iff_right (node_iff.mp hx).1]

theorem forced_overlap {x y : ℕ} (h : link first.piece x y = true)
    (e : link outer.nodes x y = true) : outer.forced x y = true := by
  rw [Region.forced, (locked (link_iff.mp e).1).mpr (link_iff.mp h).1,
    (locked (link_iff.mp e).2.1).mpr (link_iff.mp h).2.1, Bool.true_and, Bool.or_true]

theorem left_iff {x : ℕ} : node left.nodes x = true ↔ node first.piece x = true ∧ 40 ≤ x := by
  have h : left.nodes = diff first.piece (full 40) := by decide +kernel
  rw [node_iff, node_iff, h, testBit_diff, Bool.and_eq_true, testBit_full, Bool.not_eq_true',
    decide_eq_false_iff_not, not_lt, and_assoc]

theorem outer_old {x : ℕ} (h : node outer.nodes x = true) : 40 ≤ x := by
  have hm : outer.nodes &&& full 40 = 0 := by decide +kernel
  have ht := congrArg (fun n : ℕ ↦ n.testBit x) hm
  rw [Nat.testBit_and, (node_iff.mp h).2, Bool.true_and, testBit_full, Nat.zero_testBit,
    decide_eq_false_iff_not, not_lt] at ht
  exact ht

variable (i : Fin 40)

theorem retained {x : ℕ} (hx : node outer.nodes x = true) : node (keep i.val) x = true := by
  have h : ∀ j : Fin 40, outer.nodes ||| keep j.val = keep j.val := by decide +kernel
  exact node_iff.mpr ⟨(node_iff.mp hx).1, lor_eq_right_iff.mp (h i) _ (node_iff.mp hx).2⟩

theorem retained_link {x y : ℕ} (h : link outer.nodes x y = true) :
    link (keep i.val) x y = true :=
  relink h (retained i (link_iff.mp h).1) (retained i (link_iff.mp h).2.1)

private theorem same_up {x y : ℕ} (hx : node outer.nodes x = true)
    (hy : node outer.nodes y = true) : up i.val x = y ↔ parent x = y := by
  rw [up, ite_eq_right (mt Nat.blt_eq.mp (not_lt.mpr (outer_old hx))), image]
  split
  · rfl
  rename_i h
  have hn : i.val ≠ y := (i.isLt.trans_le (outer_old hy)).ne
  refine iff_of_false hn (fun he ↦ h ?_)
  rw [he, MapSearch.bit_eq]
  exact (node_iff.mp (retained i hy)).2

theorem same_mark {x y : ℕ} (h : link outer.nodes x y = true) :
    treeEdge i.val x y = true ↔ marked x y = true := by
  obtain ⟨hx, hy, _⟩ := link_iff.mp h
  simp only [treeEdge, marked, Bool.or_eq_true, Nat.beq_eq, same_up i hx hy, same_up i hy hx]

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
