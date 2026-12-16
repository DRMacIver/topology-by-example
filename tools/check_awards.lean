/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Lean

/-!
# Checking the solution ledger against compiled declarations

Each record names its statement, the claimed side, a proof and, where applicable,
the second statement or the consistency certificate. Compare types in the imported
environment. No module containing the submitted proof needs to import this checker.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Lean Meta

structure Award where
  label : String
  statement : String
  declaration : String
  side : String
  forcing : String
  other : String
  negated : Bool
  deriving FromJson

private def standard (n : Name) : MetaM Unit := do
  let bad := (← collectAxioms n).filter (· ∉ [``propext, ``Classical.choice, ``Quot.sound])
  unless bad.isEmpty do throwError "{n} depends on {bad}"

private def bundle (form : Name) (p : Expr) :=
  mkApp (mkConst (`TopologyByExample.Forcing ++ form)) p

private def consistent (ty p : Expr) : MetaM Bool := do
  isDefEq ty (bundle `ConsistentWithZFC p) <||>
    isDefEq ty (bundle `ConsistentRelativeToSupercompact p)

private def matchesSide (r : Award) (ty p : Expr) : MetaM Bool := do
  match r.side with
  | "proved" => isDefEq ty p
  | "disproved" => isDefEq ty (mkNot p)
  | "equivalent" =>
    let q ← mkConstWithFreshMVarLevels r.other.toName
    let pairs := if r.negated then [(p, mkNot q), (mkNot p, q)] else [(p, q)]
    for (x, y) in pairs do
      if ← isDefEq ty (mkApp2 (mkConst ``Iff) x y) <||>
          isDefEq ty (mkApp2 (mkConst ``Iff) y x) then return true
    return false
  | "independent" | "resolved" =>
    if r.side == "resolved" && (← isDefEq ty p <||> isDefEq ty (mkNot p)) then return true
    isDefEq ty (bundle `IndependentOfZFC p) <||>
      isDefEq ty (bundle `IndependentOfZFC (mkNot p))
  | "consistent" | "consistent_not" =>
    let target := if r.side == "consistent" then p else mkNot p
    if ← consistent ty target then return true
    if r.forcing.isEmpty then return false
    let cert ← inferType (← mkConstWithFreshMVarLevels r.forcing.toName)
    let h ← mkFreshExprMVar (mkSort .zero)
    unless ← isDefEq ty (← mkArrow h target) do return false
    let h ← instantiateMVars h
    if ← consistent cert h <||> isDefEq cert (bundle `IndependentOfZFC h) then return true
    let q ← mkFreshExprMVar (mkSort .zero)
    isDefEq cert (bundle `IndependentOfZFC q) <&&> isDefEq h (mkNot q)
  | _ => throwError "unknown award side {r.side}"

private def checkAward (r : Award) : MetaM Unit := do
  let p ← mkConstWithFreshMVarLevels r.statement.toName
  unless ← isProp p do throwError "expected a proposition"
  let ty ← inferType (← mkConstWithFreshMVarLevels r.declaration.toName)
  if r.side == "independent" && r.forcing.isEmpty then throwError "missing forcing proof"
  unless r.forcing.isEmpty do
    discard <| getConstInfo r.forcing.toName
    if r.side.startsWith "consistent" then standard r.forcing.toName
  unless ← matchesSide r ty p do
    throwError "{r.declaration} has type {ty}, incompatible with {r.side} for {p}"
  standard r.declaration.toName

unsafe def main : IO Unit := do
  let input ← (← IO.getStdin).readToEnd
  let (modules, awards) ← IO.ofExcept (Json.parse input >>= fromJson?
    (α := Array String × Array Award))
  initSearchPath (← findSysroot)
  enableInitializersExecution
  -- Load the exported axiom summaries once for the entire batch.
  let env ← importModules (modules.map fun m => { module := m.toName }) {} (loadExts := true)
  let check : MetaM Unit := do
    for award in awards do
      try
        withNewMCtxDepth <| checkAward award
      catch e =>
        throwError "{award.label}: {e.toMessageData}"
  discard <| check.toIO { fileName := "<awards>", fileMap := default, maxHeartbeats := 0 } { env }
  IO.println s!"Checked {awards.size} solution awards"
