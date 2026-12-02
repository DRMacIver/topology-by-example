/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Lean.Elab.ParseImportsFast
import Lean.Util.Path

/-!
# Resolved imports for study certificate fingerprints

This standalone program uses the pinned compiler's header parser and module resolvers. It never
builds a dependency or loads a saved dependency list. The Python caller hashes the reported files
and checks the exact parsed header prefix against the bytes it hashes. Readiness and proof checking
remain the verifier's responsibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

open Lean System

private structure ResolvedModule where
  name : String
  source : String
  olean : String
  sourceHeader : String
  sourceSize : Nat
  header : ModuleHeader
  sourceCandidates : Array String
  oleanCandidates : Array String
  deriving ToJson

private def candidates (paths : Lean.SearchPath) (mod : Name) (ext : String) :
    IO (Array String) := do
  let mut result := #[]
  for path in paths do
    let file := modToFilePath path mod ext
    if ← file.pathExists then
      result := result.push file.toString
  return result

private def environment : IO Json := do
  let names := #["LEAN_PATH", "LEAN_SRC_PATH", "LEAN_SYSROOT", "LEAN_GITHASH", "LEAN_CC",
    "LEAN_ABORT_ON_PANIC", "LEAN_NUM_THREADS", "LEAN_STACK_SIZE", "LEAN_OPTS", "LEAN_OPTIONS",
    "LD_LIBRARY_PATH", "DYLD_LIBRARY_PATH", "DYLD_FALLBACK_LIBRARY_PATH", "LD_PRELOAD",
    "DYLD_INSERT_LIBRARIES", "PATH"]
  let values ← names.mapM fun name => do
    return (name, toJson (← IO.getEnv name))
  return Json.mkObj values.toList

/-- Resolve a fresh transitive source closure in the current Lake environment. -/
def main (args : List String) : IO Unit := do
  let sysroot ← getBuildDir
  initSearchPath sysroot
  let searchPath ← searchPathRef.get
  let sourcePath ← getSrcSearchPath
  let helperRoots := #[`Lean.Elab.ParseImportsFast, `Lean.Util.Path]
  let mut pending := args.toArray.map String.toName ++ helperRoots
  let mut seen : Std.HashSet Name := {}
  let mut modules : Array ResolvedModule := #[]
  let mut i := 0
  while i < pending.size do
    let mod := pending[i]!
    i := i + 1
    if seen.contains mod then
      continue
    seen := seen.insert mod
    let source ← findLean sourcePath mod
    let olean ← findOLean mod
    unless ← source.pathExists do
      throw <| IO.userError s!"missing source for {mod}: {source}"
    unless ← olean.pathExists do
      throw <| IO.userError s!"missing compiled import for {mod}: {olean}"
    let input ← IO.FS.readFile source
    let header ← parseImports' input source.toString
    let state := ParseImports.main input (ParseImports.whitespace input {})
    -- `manyImports` rolls back a failed public/meta/import lookahead. Preserve
    -- that lookahead too, so replacing the first body command with an import
    -- between parsing and hashing cannot leave the reported prefix unchanged.
    let tail := (ParseImports.keywordCore "public" ParseImports.skip ParseImports.setExported >>
      ParseImports.keywordCore "meta" ParseImports.skip ParseImports.setMeta >>
      ParseImports.keyword "import") input state
    let mut stop := tail.pos
    for _ in [:6] do
      if !stop.atEnd input then
        stop := stop.next input
    modules := modules.push {
      name := mod.toString
      source := source.toString
      olean := olean.toString
      sourceHeader := String.Pos.Raw.extract input 0 stop
      sourceSize := input.utf8ByteSize
      header
      sourceCandidates := ← candidates sourcePath mod "lean"
      oleanCandidates := ← candidates searchPath mod "olean"
    }
    pending := pending ++ header.imports.map (·.module)
  IO.println <| Json.compress <| Json.mkObj [
    ("format", toJson (1 : Nat)),
    ("roots", toJson args),
    ("helperRoots", toJson (helperRoots.map Name.toString)),
    ("compiler", toJson (← IO.appPath).toString),
    ("sysroot", toJson sysroot.toString),
    ("searchPath", toJson (searchPath.map FilePath.toString)),
    ("sourcePath", toJson (sourcePath.map FilePath.toString)),
    ("environment", ← environment),
    ("modules", toJson modules)]
