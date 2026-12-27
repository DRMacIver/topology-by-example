/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Carriers

/-!
# Data for an edge-labelling argument on a suborder

The predecessor lists need only cover the strictly comparable pairs.
Each record carries a vertex, a short word number, a rank and, for
a rank reduction, a third vertex. Coverage is checked by comparing
the predecessor masks to the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch Arc

/-- The parent table on the original diagram, including arbitrary
values on indices below forty. -/
def parents : ℕ := pack 256 [
    0x49a4d269349a4d269349a4d269349a4d269349a4d269349a4d269349a4d26934,
    0x3482cd2093482cd21534854d20934854d209349a4d269349a4d269349a4d2693,
    0xf3585cd60f35834d20d34854d20d34854d20b3482cd20d3482cd20d34824d209,
    0x133585cd61135844d61335844d6133583cd60f35844d60f35844d6173585cd60,
    0xa4b4a86c364b0d9b4da953686c364b0d9b4da9536a649a153484cd6133585cd6,
    0xf6793d9f4fe7b3c9fcfa753b9d4ee793d9dcea7b3ca351e8d479d4ee8f469dce,
    0x50e8340a1d0a9149a45268141a4d22834041a027d3f9f4fe8d479fcfa8f469e4,
    0x6d328f46a25168945a45268b44a4d228543a150e8945a1d0a8b44a05068141a1,
    0x9b4da95369bcde97379b4da953694ca64b29a753a954e94ca64b29a753a954ea,
    0xea7d3e974fa753a954e40202974a45a20f278a4d1e8b43a0cfe7b3b9bcde9737,
    0x883c9e4f53437190b450230f0642841a00f27841a00f278a7d3e974fa753a954,
    0x100803c9e500803c9e66b359a4d26b359acd66b359a4d269349a4d110]

/-- Parent of an old point. -/
def parent (x : ℕ) : ℕ := blk 9 parents x

/-- The unoriented tree edges. -/
def marked (x y : ℕ) : Bool := Nat.beq (parent x) y || Nat.beq (parent y) x

/-- Membership in a specified part of the ambient order. -/
def node (s x : ℕ) : Bool := Nat.blt x ambient.n && MapSearch.bit s x

/-- A strict comparison in the indicated part. -/
def link (s x y : ℕ) : Bool :=
  node s x && node s y && Nat.blt x y && MapSearch.bit (ambient.row y) x

theorem node_iff {s x : ℕ} : node s x = true ↔ x < ambient.n ∧ s.testBit x = true := by
  rw [node, Bool.and_eq_true, Nat.blt_eq, MapSearch.bit_eq]

theorem link_iff {s x y : ℕ} :
    link s x y = true ↔ node s x = true ∧ node s y = true ∧ x < y ∧
      (ambient.row y).testBit x = true := by
  simp only [link, Bool.and_eq_true, Nat.blt_eq, MapSearch.bit_eq, and_assoc]

theorem link_trans {s x y z : ℕ} (h : link s x y = true) (h' : link s y z = true) :
    link s x z = true := by
  obtain ⟨hx, hy, hxy, e⟩ := link_iff.mp h
  obtain ⟨_, hz, hyz, e'⟩ := link_iff.mp h'
  refine link_iff.mpr ⟨hx, hz, hxy.trans hyz, ?_⟩
  exact lor_eq_right_iff.mp
    ((ambient.wf_spec (node_iff.mp hz).1).2.2 _ (node_iff.mp hy).1 e') _ e

theorem link_of_lt {s : ℕ} {x y : ambient.Space} (hx : x ∈ carrier s) (hy : y ∈ carrier s)
    (h : x < y) : link s x.val y.val = true := by
  have he := Code.le_iff_testBit.mp h.le
  have hn : x.val ≠ y.val := fun e ↦ h.ne (Code.Space.ext e)
  exact link_iff.mpr ⟨node_iff.mpr ⟨x.lt, hx⟩, node_iff.mpr ⟨y.lt, hy⟩,
    lt_of_le_of_ne (ambient.le_of_testBit_row y.lt he) hn, he⟩

theorem lt_of_link {s : ℕ} {x y : ambient.Space} (h : link s x.val y.val = true) : x < y := by
  obtain ⟨_, _, hxy, e⟩ := link_iff.mp h
  exact lt_of_le_of_ne (Code.le_iff_testBit.mpr e) fun t ↦ hxy.ne (congrArg Code.Space.val t)

/-- A region of the diagram and data for triangular elimination. -/
structure Region where
  /-- The mask of vertices. -/
  nodes : ℕ
  /-- Vertices of a suborder where all edge labels are trivial. -/
  locked : ℕ
  /-- The four edges whose labels are inverse generator images. -/
  generators : Fin 4 → ℕ × ℕ
  /-- The four triangles left for the four relations. -/
  closingFaces : Fin 4 → ℕ × ℕ × ℕ
  /-- For each vertex, the records of edges ending there. -/
  rows : List (List ℕ)

namespace Region

variable (r : Region)

/-- The listed predecessors of y. -/
def preds (y : ℕ) := (r.rows.getD y []).map (fun a ↦ Nat.mod a 512)

/-- The record on the edge from x to y, with zero as a default. -/
def entry (x y : ℕ) : ℕ :=
  ((r.rows.getD y []).find? (fun a ↦ Nat.beq (Nat.mod a 512) x)).getD 0

/-- Word index of an edge. -/
def word (x y : ℕ) := Nat.mod (Nat.shiftRight (r.entry x y) 9) 32

/-- Rank for the triangular elimination. -/
def rank (x y : ℕ) := Nat.mod (Nat.shiftRight (r.entry x y) 14) 256

/-- Third vertex in the triangle equation used in elimination. -/
def pivot (x y : ℕ) := Nat.shiftRight (r.entry x y) 22

/-- Tree edges and edges with both endpoints in the locked set. -/
def forced (x y : ℕ) := marked x y || (MapSearch.bit r.locked x && MapSearch.bit r.locked y)

/-- Mask of a list of indices. -/
def mask : List ℕ → ℕ
  | [] => 0
  | x :: xs => Nat.lor (Nat.shiftLeft 1 x) (mask xs)

theorem mask_spec (l : List ℕ) (i : ℕ) : (mask l).testBit i = true ↔ i ∈ l := by
  induction l with
  | nil => simp [mask]
  | cons a l ih =>
    change (1 <<< a ||| mask l).testBit i = true ↔ _
    rw [Nat.testBit_lor, Bool.or_eq_true, Nat.one_shiftLeft, Nat.testBit_two_pow,
      decide_eq_true_eq, ih, List.mem_cons, eq_comm (a := a)]

/-- The lists include all strict predecessors in the region. -/
def covers : Bool :=
  natAll (fun y ↦ !MapSearch.bit r.nodes y ||
    Nat.beq (mask (y :: r.preds y)) (Nat.land (ambient.row y) r.nodes)) ambient.n

/-- A test over all the listed edges. -/
def every (p : ℕ → ℕ → Bool) : Bool :=
  natAll (fun y ↦ (r.preds y).all fun x ↦ p x y) ambient.n

variable {r}

theorem listed (hc : r.covers = true) {x y : ℕ} (h : link r.nodes x y = true) :
    x ∈ r.preds y := by
  obtain ⟨hx, hy, hxy, e⟩ := link_iff.mp h
  obtain ⟨hy, hy'⟩ := node_iff.mp hy
  have hn := natAll_sound hc y hy
  rw [MapSearch.bit_eq, hy', Bool.not_true, Bool.false_or, Nat.beq_eq] at hn
  have he : x ∈ y :: r.preds y := by
    rw [← mask_spec, hn]
    change (ambient.row y &&& r.nodes).testBit x = true
    rw [Nat.testBit_and, Bool.and_eq_true]
    exact ⟨e, (node_iff.mp hx).2⟩
  exact (List.mem_cons.mp he).resolve_left hxy.ne

theorem every_sound {p : ℕ → ℕ → Bool} (hc : r.covers = true) (hp : r.every p = true)
    {x y : ℕ} (h : link r.nodes x y = true) : p x y = true :=
  List.all_eq_true.mp (natAll_sound hp y (node_iff.mp (link_iff.mp h).2.1).1) x (listed hc h)

end Region

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
