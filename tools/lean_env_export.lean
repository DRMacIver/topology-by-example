/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Lean

/-!
# Kernel-exact declaration signature exporter

Loads one or more compiled Lean modules via `importModules` (never building or editing any
library) and prints JSON records of every non-internal constant defined in those modules,
including its fully elaborated type, kind, docstring, and universe parameter names.

Usage from `lean/`:
```sh
lake env lean --run ../tools/lean_env_export.lean TopologyByExample.Theorems.Paracompactness
```

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Lean

private def constantKind : ConstantInfo → String
  | .axiomInfo _ => "axiom"
  | .defnInfo _ => "def"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "ctor"
  | .recInfo _ => "recursor"

private def isUserDecl (n : Name) : Bool :=
  !n.isInternal && !n.isInternalDetail

/-- Export elaborated constant signatures for the requested compiled modules as JSON. -/
def main (args : List String) : IO Unit := do
  if args.isEmpty then
    throw <| IO.userError "usage: lean_env_export.lean <ModuleName> [<ModuleName> ...]"
  let sysroot ← getBuildDir
  initSearchPath sysroot
  let modNames := args.toArray.map String.toName
  let imports := modNames.map fun m => { module := m : Import }
  let env ← importModules imports {} (trustLevel := 1024)
  let targetSet : Std.HashSet Name := modNames.foldl (init := {}) fun s m => s.insert m
  let mut records : Array Json := #[]
  let mut selected := #[]
  for modName in modNames do
    let some idx := env.getModuleIdx? modName | throw <| IO.userError s!"missing module {modName}"
    selected := selected ++ env.header.moduleData[idx.toNat]!.constNames
  for name in selected do
    let some cinfo := env.find? name | continue
    if !isUserDecl name then
      continue
    let some modIdx := env.getModuleIdxFor? name | continue
    let modName := env.allImportedModuleNames[modIdx.toNat]!
    if !targetSet.contains modName then
      continue
    let doc? ← findDocString? env name
    let typeStr := toString cinfo.type
    records := records.push <| Json.mkObj [
      ("name", toJson name.toString),
      ("module", toJson modName.toString),
      ("kind", toJson (constantKind cinfo)),
      ("levelParams", toJson (cinfo.levelParams.map Name.toString)),
      ("type", toJson typeStr),
      ("docstring", toJson (doc?.getD ""))
    ]
  IO.println <| Json.compress <| Json.mkObj [
    ("format", toJson (1 : Nat)),
    ("modules", toJson args),
    ("declarations", toJson records)
  ]
