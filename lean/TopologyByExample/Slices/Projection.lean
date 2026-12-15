/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Sparse

/-!
# Reading balanced certificate tables

Both catalogue implications and construction recipes use immutable lookup tables.
The elaborator merely builds constructor terms from data. All entries are checked
in the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Slices.Sparse.Projection

/-- A binary search tree for kernel reduction of a static table. -/
inductive Table (α : Type) where
  /-- A single entry. -/
  | leaf (value : α)
  /-- Split at an absolute table index. -/
  | fork (cut : ℕ) (low high : Table α)

/-- Read an entry by its zero-based index. -/
def Table.get {α : Type} (i : ℕ) : Table α → α
  | .leaf x => x
  | .fork cut lo hi => if i < cut then lo.get i else hi.get i

end TopologyByExample.Slices.Sparse.Projection

public meta section
open Lean TopologyByExample.Slices.Sparse.Projection

/-- Build a subtree for an interval of absolute indices. -/
def tableRange (ty : Expr) (entries : Array Expr) (lo len : Nat) : Expr :=
  if len ≤ 1 then mkApp2 (mkConst ``Table.leaf) ty entries[lo]!
  else
    let mid := lo + len / 2
    mkApp4 (mkConst ``Table.fork) ty (mkRawNatLit mid) (tableRange ty entries lo (len / 2))
      (tableRange ty entries mid (len - len / 2))
termination_by len
decreasing_by all_goals omega

/-- Generate a balanced table of nonempty data. -/
def tableExpr (ty : Expr) (entries : Array Expr) : Expr :=
  tableRange ty entries 0 entries.size
