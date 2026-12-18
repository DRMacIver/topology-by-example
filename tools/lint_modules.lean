/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Batteries.Linter

/-!
# Lint several compiled modules in one environment

Independent solutions may have conflicting imports. Exit status 2 asks the caller
to split a batch. A lint failure always exits with status 1.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Lean Batteries.Linter

private def lint (onlyModules : Option (Std.HashSet Name)) : CoreM UInt32 := do
  let env ← getEnv
  let pkgDecls ← getDeclsInPackage `TopologyByExample
  let decls := match onlyModules with
    | none => pkgDecls
    | some modSet =>
      pkgDecls.filter fun declName =>
        match env.getModuleIdxFor? declName with
        | some idx =>
          match env.header.moduleNames[idx.toNat]? with
          | some modName => modSet.contains modName
          | none => false
        | none => false
  let checks ← getChecks (slow := true) (runAlways := none) (runOnly := none)
  let results ← lintCore decls checks (inIO := true) (currentModule := `TopologyByExample)
  if results.all (·.2.isEmpty) then return 0
  let report ← formatLinterResults results decls (groupByFilename := true)
    (useErrorFormat := true) "in selected modules" (runSlowLinters := true) .medium checks.size
  IO.eprintln (← report.toString)
  return 1

unsafe def main (args : List String) : IO UInt32 := do
  let (onlyListed, modArgs) := match args with
    | "--only" :: rest => (true, rest)
    | rest => (false, rest)
  if modArgs.isEmpty then return 0
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let modNames := modArgs.map String.toName
  let imports := ("Batteries.Linter" :: modArgs).toArray.map fun m => { module := m.toName : Import }
  let env ← try
    importModules imports {} (loadExts := true) (leakEnv := true)
  catch e =>
    IO.eprintln e
    return 2
  let onlySet := if onlyListed then
    some (modNames.foldl (init := {}) fun s n => s.insert n)
  else
    none
  return (← (lint onlySet).toIO { fileName := "<lint>", fileMap := default } { env }).1
