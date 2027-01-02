/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Supports
public import TopologyByExample.Forcing.Logic.NamedAxioms
public import TopologyByExample.Forcing.Logic.TheoryMaps
public meta import Lean.Elab.Command
public meta import Lean.Util.CollectAxioms

/-!
# Looking up proofs by their first-order conclusions

The registry stores declaration names. Registration checks the actual
statement of each theorem. A proof over a particular theory, necessity
relative to a presentation, and independence have different result types.
Use the theorem itself when applying any of these results.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Foundations.Requirements

open Lean Meta Elab Command
open TopologyByExample.Forcing

private abbrev Index := NameMap (Array Name)

private def add (index : Index) (entry : Name × Name) : Index :=
  let existing := index.getD entry.1 #[]
  if existing.contains entry.2 then index
  else index.insert entry.1 (existing.push entry.2)

private initialize registry : SimplePersistentEnvExtension (Name × Name) Index ←
  registerSimplePersistentEnvExtension {
    addImportedFn := mkStateFromImportedEntries add {}
    addEntryFn := add
  }

private partial def checkEvidence (key statement : Expr) : MetaM Unit := do
  if statement.isAppOfArity ``And 2 then
    checkEvidence key statement.appFn!.appArg!
    checkEvidence key statement.appArg!
    return
  let claim ←
    if statement.isAppOfArity ``Provable 2 ||
        statement.isAppOfArity ``AxiomSystem.Independent 2 ||
        statement.isAppOfArity ``AxiomSystem.Minimal 2 then
      pure statement.appArg!
    else if statement.isAppOfArity ``AxiomSystem.Needs 3 then
      pure statement.appFn!.appArg!
    else
      throwError "expected Provable, Needs, Minimal or Independent, got {statement}"
  unless ← isDefEq key claim do
    throwError "the evidence is for {claim}, but the index key is {key}"

private def resolve (id : Ident) : CommandElabM Name :=
  liftCoreM <| realizeGlobalConstNoOverloadWithInfo id

private def formula (id : Ident) : CommandElabM Name := do
  let n ← resolve id
  let info ← getConstInfo n
  unless info.type.isConstOf ``ZFFormula do
    throwErrorAt id "expected a named first-order formula"
  return n

/-- Evidence must not rest on `sorry` or on axioms added to Lean. -/
private def checkAxioms (n : Name) : CommandElabM Unit := do
  let bad := (← liftCoreM <| collectAxioms n).filter
    (· ∉ [``propext, ``Classical.choice, ``Quot.sound])
  unless bad.isEmpty do throwError "{n} depends on {bad}"

/-- Register checked evidence under a named first-order conclusion. -/
elab "register_requirements " key:ident " from " "[" ids:ident,+ "]" : command => do
  let k ← formula key
  let names ← ids.getElems.mapM resolve
  for n in names do
    checkAxioms n
    let info ← getConstInfo n
    liftTermElabM <| checkEvidence (mkConst k) info.type
  modifyEnv fun env => names.foldl (fun e n => registry.addEntry e (k, n)) env

/-- Add a theory comparison only when its target supplies a registered derivation. -/
elab "register_replay " key:ident " via " id:ident : command => do
  let k ← formula key
  let n ← resolve id
  checkAxioms n
  let t := (← getConstInfo n).type
  unless t.isAppOfArity ``AxiomSystem.Implies 2 do
    throwErrorAt id "expected a proof of theory implication"
  let proofs := (registry.getState (← getEnv)).getD k #[]
  let target := mkApp (mkConst ``AxiomSystem.theory) t.appArg!
  for proof in proofs do
    let decl := (← getConstInfo proof).type
    if decl.isAppOfArity ``Provable 2 then
      if ← liftTermElabM <| isDefEq target decl.appFn!.appArg! then
        modifyEnv fun env => registry.addEntry env (k, n)
        return
  throwErrorAt id "no registered derivation of {k} over {t.appArg!}"

/-- Retrieve registered proofs and their exact types. A named law's list is unpacked. -/
elab "#requirements " key:ident : command => do
  let k ← formula key
  let names := (registry.getState (← getEnv)).getD k #[]
  if names.isEmpty then
    logInfo "unknown (no registered evidence)"
  for n in names do
    let info ← getConstInfo n
    let t := info.type
    logInfo m!"{n}  {t}"
    if t.isAppOfArity ``Provable 2 then
      let theory := t.appFn!.appArg!
      if theory.isAppOfArity ``AxiomSystem.theory 1 &&
          theory.appArg!.isAppOfArity ``AxiomSystem.named 1 then
        let names := theory.appArg!.appArg!
        let expanded ← liftTermElabM <| whnf names
        logInfo m!"sufficient named axioms  {expanded}"

end TopologyByExample.Foundations.Requirements
