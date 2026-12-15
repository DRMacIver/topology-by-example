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

private def lint : CoreM UInt32 := do
  let decls ← getDeclsInPackage `TopologyByExample
  let checks ← getChecks (slow := true) (runAlways := none) (runOnly := none)
  let results ← lintCore decls checks (inIO := true) (currentModule := `TopologyByExample)
  if results.all (·.2.isEmpty) then return 0
  let report ← formatLinterResults results decls (groupByFilename := true)
    (useErrorFormat := true) "in selected modules" (runSlowLinters := true) .medium checks.size
  IO.eprintln (← report.toString)
  return 1

unsafe def main (args : List String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let imports := ("Batteries.Linter" :: args).toArray.map fun m => { module := m.toName : Import }
  let env ← try
    importModules imports {} (loadExts := true) (leakEnv := true)
  catch e =>
    IO.eprintln e
    return 2
  return (← lint.toIO { fileName := "<lint>", fileMap := default } { env }).1
