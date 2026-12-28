/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Table
public import TopologyByExample.Theorems.HigmanCores.Side
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Spanning trees on all forty contractions

Use the parents in the original diagram, taking their image under
the quotient. The one new minimum is given the wedge vertex as parent.
A depth table checked at every retained point proves that the parent
edges form a spanning tree, with the same root for all forty orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open MapSearch Arc EdgePath

/-- The quotient on old labels, with the same formula on the entire ambient order. -/
def image (j x : ℕ) := if MapSearch.bit (keep j) x then x else j

/-- The new minimum has the first wedge vertex as parent. -/
def up (j x : ℕ) := if Nat.blt x 40 then 308 else image j (parent x)

/-- Depths in a common labelling of the trees. -/
def depths : ℕ := pack 256 [
    0x8461184611846108421084210842108421084210842108421084210842108421,
    0x5695a5695a5695a5695a5695a569184611846118461184611846118461184611,
    0x421084210842108a5294a5294a5294a5294a539c615a5695a5695a5695a5695a,
    0xa5294a5294a5294a5294a5294a31842108421084210842108421084210842108,
    0x294a5294a5294a5294a5294a5294a5294a539c425294a5294a5294a5294a5294,
    0x294a108423188231882294a5294a5294a5294a5318a5318825094a50842294a5,
    0xc6210c621129085294a52908421084c6211005]

/-- A depth decreasing along every parent edge outside the root. -/
def depth (x : ℕ) := blk 5 depths x

/-- The undirected parent edges. -/
def treeEdge (j x y : ℕ) := Nat.beq (up j x) y || Nat.beq (up j y) x

private def treeTest (j x : ℕ) :=
  let y := up j x
  !MapSearch.bit (keep j) x || Nat.beq x 308 ||
    (Nat.blt (depth y) (depth x) && (link (keep j) x y || link (keep j) y x))

set_option maxRecDepth 5000 in
-- Check the parent data on the common ambient order for each retained subset.
private theorem test_ok : natAll (fun j ↦ natAll (treeTest j) ambient.n) 40 = true :=
  by decide +kernel

variable (i : Fin 40)

/-- The natural number indexing a core point. -/
abbrev idx {i : Fin 40} (x : Core i) := x.val.val

theorem node_idx (x : Core i) : node (keep i.val) (idx x) = true :=
  node_iff.mpr ⟨x.val.lt, x.property⟩

theorem idx_injective : Function.Injective (idx (i := i)) :=
  fun _ _ e ↦ Subtype.ext (Code.Space.ext e)

theorem link_idx {x y : Core i} : link (keep i.val) (idx x) (idx y) = true ↔ x < y :=
  ⟨fun h ↦ lt_of_link h, fun h ↦ link_of_lt x.property y.property h⟩

/-- The common root of the spanning trees. -/
def root : Core i :=
  ⟨⟨308, by rw [ambient_n]; decide⟩, by
    have h : ∀ j : Fin 40, (keep j.val).testBit 308 = true := by decide +kernel
    exact h i⟩

theorem root_idx : idx (root i) = 308 := rfl

/-- Read a label in the core, with default value the root. -/
def point (x : ℕ) : Core i :=
  if h : node (keep i.val) x = true then ⟨⟨x, (node_iff.mp h).1⟩, (node_iff.mp h).2⟩
  else root i

theorem idx_point {x : ℕ} (h : node (keep i.val) x = true) : idx (point i x) = x := by
  rw [point, dite_eq_left h]

theorem point_idx (x : Core i) : point i (idx x) = x :=
  idx_injective i (idx_point i (node_idx i x))

theorem on_points {x y : ℕ} (h : link (keep i.val) x y = true) :
    point i x < point i y := by
  rw [← link_idx, idx_point i (link_iff.mp h).1, idx_point i (link_iff.mp h).2.1]
  exact h

theorem parent_spec (x : Core i) (hx : x ≠ root i) :
    depth (up i.val (idx x)) < depth (idx x) ∧
    (link (keep i.val) (idx x) (up i.val (idx x)) = true ∨
      link (keep i.val) (up i.val (idx x)) (idx x) = true) := by
  have hn : idx x ≠ 308 := fun h ↦ hx (idx_injective i h)
  have t := natAll_sound (natAll_sound test_ok i.val i.isLt) (idx x) x.val.lt
  have hm : (keep i.val).testBit (idx x) = true := x.property
  simp only [treeTest, MapSearch.bit_eq, hm, Bool.not_true, Bool.false_or,
    Bool.or_eq_true, Nat.beq_eq, Bool.and_eq_true, Nat.blt_eq] at t
  exact t.resolve_left hn

theorem parent_mem (x : Core i) (hx : x ≠ root i) :
    node (keep i.val) (up i.val (idx x)) = true := by
  rcases (parent_spec i x hx).2 with h | h
  · exact (link_iff.mp h).2.1
  exact (link_iff.mp h).1

/-- A rooted spanning tree on the comparability graph of the core. -/
def tree : RootedTree (root i) where
  parent x := point i (up i.val (idx x))
  depth x := depth (idx x)
  comparable x hx := by
    rw [← link_idx, ← link_idx, idx_point i (parent_mem i x hx), or_comm]
    exact (parent_spec i x hx).2
  depth_lt x hx := by
    rw [idx_point i (parent_mem i x hx)]
    exact (parent_spec i x hx).1

theorem connected : PathConnectedSpace (Core i) := by
  have h (x : Core i) : Joined (root i) x := by
    have q := (tree i).route x
    induction q using Quotient.inductionOn with
    | h p => exact ⟨p⟩
  exact ⟨⟨root i⟩, fun x y ↦ (h x).symm.trans (h y)⟩

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
