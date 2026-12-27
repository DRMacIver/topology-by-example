/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Lean

/-!
# Direct references in compiled declarations

Read the library's own built modules, a batch at a time, without re-elaborating
source files or importing the entire library into the same environment.
The full private part of a module includes theorem bodies hidden in the public
part. For each declaration emit the constants occurring in the type separately
from those in the body. Retain private helpers, including auxiliaries produced
by elaboration, so a dependency through such a helper can be followed.

Call from the Lean project directory with module names as arguments. The output
has one JSON array per line, with module, declaration, kind, type references
and body references. A module with no declarations gives no records.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Lean

private def kind : ConstantInfo → String
  | .axiomInfo _ => "axiom"
  | .defnInfo _ => "def"
  | .thmInfo _ => "theorem"
  | .opaqueInfo _ => "opaque"
  | .quotInfo _ => "quot"
  | .inductInfo _ => "inductive"
  | .ctorInfo _ => "ctor"
  | .recInfo _ => "recursor"

private def references (e : Expr) : Json :=
  toJson (e.getUsedConstants.map Name.toString)

/-- Read local Lean artifacts produced by the pinned toolchain. -/
def main (modules : List String) : IO Unit := do
  if modules.isEmpty then
    throw <| IO.userError "usage: lean_uses.lean MODULE ..."
  initSearchPath (← getBuildDir)
  for mod in modules do
    let file ← findOLean mod.toName
    let server := OLeanLevel.server.adjustFileName file
    let priv := OLeanLevel.private.adjustFileName file
    let parts ← readModuleDataParts (if ← priv.pathExists then #[file, server, priv] else #[file])
    let some (data, _) := parts.back? | throw <| IO.userError s!"empty module {mod}"
    if data.isModule && parts.size != 3 then
      throw <| IO.userError s!"missing private part for {mod}"
    for c in data.constants do
      let body := (c.value? (allowOpaque := true)).map references |>.getD (.arr #[])
      IO.println <| Json.compress <| .arr #[
        toJson mod, toJson c.name.toString, toJson (kind c), references c.type, body]
