/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Slices.S1.Complete
import TopologyByExample.Slices.S2.Complete
import TopologyByExample.Slices.S3.Complete
import TopologyByExample.Slices.S4.Complete
import TopologyByExample.Slices.S5.Complete
import TopologyByExample.Slices.S5.Conditional
import TopologyByExample.Slices.S6.Complete

/-!
# Read the six handwritten decision procedures

Report the data and the order-sensitive outcome of each decision. The catalogue
test compares these values with the independent Python implementation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Lean TopologyByExample.Slices

private def snapshot {n m : Nat} (data : SliceData n m) (holes : List (Row n) := [])
    (exceptions : List (Row n) := []) : Json :=
  let outcomes := (List.range (2 ^ n)).map fun r =>
    match (data.solveExceptNat holes r).code data with
    | .refuted i => toJson i
    | .witness bs => toJson bs
    | .open => Json.null
  Json.mkObj [
    ("clauses", toJson (data.clauses.map fun c => (c.hyps.map Fin.val, c.concl.map Fin.val))),
    ("bases", toJson ((List.finRange m).map fun i => (data.baseRow i).toList)),
    ("top", toJson data.top.val),
    ("open", toJson (holes.map Row.toList)),
    ("exceptions", toJson (exceptions.map Row.toList)),
    ("outcomes", toJson outcomes)]

def main : IO Unit := do
  let studies := Json.mkObj [
    ("S1", snapshot S1.data), ("S2", snapshot S2.data),
    ("S3", snapshot S3.data S3.openRows), ("S4", snapshot S4.data),
    ("S5", snapshot S5.data S5.openRows S5.nonNormalOpenRows), ("S6", snapshot S6.data)]
  IO.println studies.compress
