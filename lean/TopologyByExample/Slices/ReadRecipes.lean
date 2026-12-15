/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Laws
public import TopologyByExample.Slices.NatTable
public import TopologyByExample.Slices.Recipe

/-!
# Reading construction DAGs

Each group contains the words, the corresponding roots, then the nodes in dependency
order. A singleton node names a base. A composite names an operation, two earlier nodes
and a program of rule indices. The decoder supplies data to the recipe verifier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public meta section

namespace TopologyByExample.Slices
open Lean Recipe Sparse.Projection

private def readGroup (file : String) (group count : Nat) : MetaM (Array (Array Nat)) := do
  let groups : Array (Array (Array Nat)) ← readData file
  let some rows := groups[group]? | throwError "missing group {group}"
  if count == 0 || rows.size < 3 || rows[0]!.size != count || rows[1]!.size != count then
    throwError "wrong group size"
  return rows

/-- Load a nonempty table of words. -/
elab "read_words%" file:str group:num size:num : term => do
  let rows ← readGroup file.getString group.getNat size.getNat
  let rec tree (lo len : Nat) : Lean.Expr :=
    if len ≤ 1 then mkApp (mkConst ``NatTable.leaf) (mkRawNatLit (rows[0]!)[lo]!)
    else
      let mid := len / 2
      mkApp3 (mkConst ``NatTable.branch) (mkRawNatLit mid)
        (tree lo mid) (tree (lo + mid) (len - mid))
  termination_by len
  decreasing_by all_goals omega
  return tree 0 size.getNat

/-- Decode the programs independently of the word table. -/
elab "read_recipes%" file:str group:num size:num : term => do
  let rows ← readGroup file.getString group.getNat size.getNat
  let mut nodes := #[]
  for row in rows.extract 2 rows.size do
    match row.toList with
    | [i] => nodes := nodes.push (mkApp (mkConst ``Recipe.Term.base) (mkRawNatLit i))
    | op :: l :: r :: steps =>
      let some x := nodes[l]? | throwError "invalid left node {l}"
      let some y := nodes[r]? | throwError "invalid right node {r}"
      nodes := nodes.push <| mkApp4 (mkConst ``Recipe.Term.node) (mkRawNatLit op) x y (toExpr steps)
    | _ => throwError "invalid construction node"
  let roots ← rows[1]!.mapM fun i => do
    let some e := nodes[i]? | throwError "invalid root {i}"
    return e
  return tableExpr (mkConst ``Recipe.Term) roots

end TopologyByExample.Slices
