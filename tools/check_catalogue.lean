/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Lean
import TopologyByExample.Prelude
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Slices.Open

/-!
# Tests of the mathematical records against the compiled library

The test input supplies the original property expressions, carriers, hypotheses and
proof fields. Only terms from those records are parsed. The checker interprets signs,
logical connectives and binder roles, then asks the kernel to typecheck each result.
No declaration is installed in the library.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Lean Elab Term Meta Set Filter Topology Cardinal
open TopologyByExample.Crosswalk
set_option maxRecDepth 8000
set_option maxHeartbeats 0
set_option autoImplicit false

namespace Catalogue

structure Claim where
  label : String
  vars : Array Json
  target : Json
  proof : String
  args : Array String
  deriving FromJson, Inhabited

private def parse (src : String) : TermElabM Term := do
  return ⟨← ofExcept (Parser.runParserCategory (← getEnv) `term src)⟩

private partial def substitute (s : Syntax) (n : Name) (v : Syntax) : Syntax :=
  if s.isIdent && s.getId == n then v else s.modifyArgs (·.map fun a => substitute a n v)

private def txt (j : Json) : TermElabM String := ofExcept j.getStr?

private def existsSpace (body : Term) : TermElabM Term := do
  let template ← parse "∃ (X : Type) (_ : TopologicalSpace X), property"
  return ⟨substitute template.raw `property body.raw⟩

-- The declarations in the original six studies have three possible conclusions.
-- Supply the actual data and property functions, so a different study's theorem
-- cannot stand in for a missing result with the same number of coordinates.
private def studyGoal (a : Array Json) : TermElabM Term := do
  let ns := (← txt a[1]!).toName
  let d := mkIdent (ns ++ `data)
  let p := mkIdent (ns ++ `prop)
  let lib := mkIdent (ns ++ `library)
  let n := Syntax.mkNumLit (toString (← ofExcept a[2]!.getNat?))
  let row ← `(TopologyByExample.Slices.Row $n)
  let holes := mkIdent (← txt a[4]!).toName
  let univ := mkIdent `u
  match ← txt a[3]! with
  | "sum" =>
    `(∀ r : $row, (($d).solve r).Correct $d $p ($lib).space r)
  | "product" =>
    `(∀ r : $row, (($d).solve r).CorrectBy .prod $d $p ($lib).space r)
  | "except" =>
    `(∀ r : $row, (($d).solveExcept $holes r).Correct $d $holes $p ($lib).space r)
  | "complete" =>
    `(∀ r : $row, (∃ X : TopCat.{$univ}, TopologyByExample.Slices.Realises $p X r) ↔
      ($d).Consistent r)
  | "partial" =>
    `(∀ {r : $row}, r ∉ $holes →
      ((∃ X : TopCat.{$univ}, TopologyByExample.Slices.Realises $p X r) ↔ ($d).Consistent r))
  | "count" =>
    let lo := Syntax.mkNumLit (toString (← ofExcept a[5]!.getNat?))
    let hi := Syntax.mkNumLit (toString (← ofExcept a[6]!.getNat?))
    let size ← `({r : $row | ∃ X : TopCat.{$univ}, TopologyByExample.Slices.Realises $p X r}.ncard)
    if a[5]! == a[6]! then `($size = $hi) else `($size ∈ Set.Icc $lo $hi)
  | _ => throwError "invalid study claim"

private partial def formula (j : Json) : TermElabM Term := do
  if let .str s := j then return ← parse s
  let a ← ofExcept j.getArr?
  let op ← txt a[0]!
  if op == "study" then return ← studyGoal a
  if op == "op" then
    return ← parse (((← txt a[1]!).replace "{arg1}" "X").replace "{arg2}" "Y")
  let x ← formula a[1]!
  match op with
  | "at" => return ⟨substitute x.raw `X (← formula a[2]!).raw⟩
  | "assign" =>
    let n := mkIdent (← txt a[2]!).toName
    `(let $n := $(← formula a[3]!); $x)
  | "not" => `(¬ $x)
  | "existsSpace" => existsSpace x
  | "coordinate" =>
    let i := Syntax.mkNumLit (toString (← ofExcept a[2]!.getNat?))
    `(($x $i).Holds $(mkIdent `X))
  | "topology" => `(TopologicalSpace $x)
  | "equiv" => `($x ≃ₜ $(← formula a[2]!))
  | "local" => `(letI : TopologicalSpace $x := $(← formula a[2]!); $(← formula a[3]!))
  | "homeo" => `(Nonempty ($x ≃ₜ $(← formula a[2]!)))
  | "and" => `($x ∧ $(← formula a[2]!))
  | "or" => `($x ∨ $(← formula a[2]!))
  | "mem" => `($x ∈ $(← formula a[2]!))
  | "iff" => `($x ↔ $(← formula a[2]!))
  | "implies" => `($x → $(← formula a[2]!))
  | "apply" => `($x $(← formula a[2]!))
  | "cardinal" => `(($x : Cardinal))
  | "≤" => `($x ≤ $(← formula a[2]!))
  | "<" => `($x < $(← formula a[2]!))
  | "=" => `($x = $(← formula a[2]!))
  | _ => throwError "unknown catalogue relation {op}"

private def standard (verified : IO.Ref (Std.HashSet Name)) (n : Name) : TermElabM Unit := do
  if (← verified.get).contains n then return
  discard <| getConstInfo n
  let bad := (← collectAxioms n).filter (· ∉ standardAxioms)
  unless bad.isEmpty do throwError "{n} depends on {bad}"
  verified.modify (·.insert n)

private def proofTerm (c : Claim) : TermElabM Term := do
  let mut pr ← parse c.proof
  -- Keep an explicit application in one syntax node. In ((@f X) t), the
  -- elaborator may insert implicit arguments after X before it sees t.
  if let `(@$f:ident) := pr then
    if c.args.all (fun n ↦ n != "_" && n != "@X") then
      let args : Array Term := c.args.map fun n ↦ mkIdent n.toName
      return ← `(@$f $args*)
  for name in c.args do
    let v := mkIdent name.toName
    pr ← match name with
      | "@X" => `($pr (X := $(mkIdent `X)))
      | "_" => `($pr _)
      | _ => `($pr $v)
  return pr

private def checkErrors : MetaM Unit := do
  if (← Core.getMessageLog).hasErrors then
    for msg in (← Core.getMessageLog).toList do
      if msg.severity == .error then
        throwError "{msg.pos.line}:{msg.pos.column + 1}: {← msg.data.toString}"

private def verify (verified : IO.Ref (Std.HashSet Name)) (c : Claim) (xs : Array Expr) :
    TermElabM Unit := do
  let expected ← elabType (← formula c.target)
  let pr ← proofTerm c
  -- Tactics use the positions in the parsed proof to format diagnostics, including
  -- suggestions. Those byte offsets refer to this field, not the surrounding JSON.
  let source := FileMap.ofString c.proof
  let e ← withTheReader Core.Context ({ · with fileMap := source }) do
    let e ← try
      let e ← elabTermEnsuringType pr expected
      synthesizeSyntheticMVarsNoPostponing
      pure e
    catch ex =>
      let some offset := ex.getRef.getPos? | throw ex
      let pos := source.toPosition offset
      throwError "{pos.line}:{pos.column + 1}: {ex.toMessageData}"
    -- A failed tactic may log its error and leave a placeholder in the term.
    checkErrors
    pure e
  -- Check the expected type and its inhabitant together, in a closed context.
  let t ← instantiateMVars (← mkLambdaFVars xs (.letE `w expected e (.bvar 0) false))
  let t ← levelMVarToParam t
  if t.hasMVar || t.hasFVar || t.hasSorry then throwError "incomplete proof"
  if let .error _ := Kernel.check (← getEnv) {} t then
    throwError "kernel rejected the proof of {expected}"
  for n in t.getUsedConstants do standard verified n

private def parameters (b : String) : TermElabM (Array Syntax) := do
  let env ← getEnv
  let ctx := Parser.mkInputContext b "<parameters>"
  let p := Parser.andthenFn Parser.whitespace
    (Parser.many1 (Parser.Term.bracketedBinder false)).fn
  let s := p.run ctx {env, options := {}} (Parser.getTokenTable env) (Parser.mkParserState b)
  unless s.allErrors.isEmpty && ctx.atEnd s.pos do throwError "invalid parameters {b}"
  return s.stxStack.back.getArgs

private def binders (inputs : Array Json) : TermElabM (Array Syntax) := do
  let mut out := #[]
  for input in inputs do
    if let .str b := input then
      out := out ++ (← parameters b)
    else
      let a ← ofExcept input.getArr?
      let role ← txt a[0]!
      let n := mkIdent (← txt a[1]!).toName
      let ty ← formula a[2]!
      let b ← match role with
      | "inst" => `(bracketedBinder| [$n : $ty])
      | "hyp" => `(bracketedBinder| ($n : $ty))
      | _ => throwError "unknown binder kind {role}"
      out := out.push b.raw
  return out

private def checkClaim (verified : IO.Ref (Std.HashSet Name)) (c : Claim) : TermElabM Unit :=
    withLevelNames [`u, `v] do
  if c.target == .null then
    let n := c.proof.toName
    standard verified n
    if let #[kind, mod] := c.args then
      let env ← getEnv
      let some i := env.getModuleIdxFor? n | throwError "no defining module for {n}"
      unless (← declKind n) == kind && env.header.moduleNames[i.toNat]! == mod.toName do
        throwError "expected {kind} {n} in {mod}"
  else
    elabBinders (← binders c.vars) (verify verified c)

-- A structural index for problem matching. This deliberately discards universe
-- levels and binder names. It is never used to decide whether a proof passes.
private partial def encode (e : Expr) : Json := Id.run do
  match e with
  | .forallE _ a b bi => return toJson #[toJson "all", encode a, encode b, toJson (reprStr bi)]
  | .lam _ a b _ => return toJson #[toJson "lam", encode a, encode b]
  | .letE _ _ v b _ => return encode (b.instantiate1 v)
  | .mdata _ b => return encode b
  | .app .. => return toJson (#[encode e.getAppFn] ++ e.getAppArgs.map encode)
  | .const n _ => return toJson n.toString
  | .bvar n => return toJson n
  | _ => return toJson (toString e)

private def indexTerm (c : Claim) : TermElabM Json := do
  if c.target == .null then
    let .defnInfo info ← getConstInfo c.proof.toName | throwError "expected a definition"
    return encode info.value
  let ty ← elabType (← existsSpace (← parse c.proof))
  synthesizeSyntheticMVarsNoPostponing
  return encode (← instantiateMVars ty)

def test (checks : Array Claim) (scopes : List Name) (mode : String) : MetaM Nat := do
  for ns in scopes do activateScoped ns
  let verified ← IO.mkRef (∅ : Std.HashSet Name)
  let mut failures := 0
  for c in checks do
    try
      withoutModifyingState do
        let data ← if mode == "terms" then
            (withoutErrToSorry <| indexTerm c).run'
          else do
            (withoutErrToSorry <| checkClaim verified c).run'
            pure Json.null
        checkErrors
        if mode != "check" then IO.println (toJson (c.label, data)).compress
    catch e =>
      if mode != "probe" && failures < 30 then
        IO.eprintln s!"{c.label}: {← e.toMessageData.toString}"
      failures := failures + 1
  return failures

def probeIndices (checks : Array (Nat × Claim)) (scopes : List Name) : MetaM (Array Nat) := do
  for ns in scopes do activateScoped ns
  let verified ← IO.mkRef (∅ : Std.HashSet Name)
  let mut passed : Array Nat := #[]
  for (idx, c) in checks do
    let ok ← try
      withoutModifyingState do
        (withoutErrToSorry <| checkClaim verified c).run'
        return !(← Core.getMessageLog).hasErrors
    catch _ =>
      pure false
    if ok then
      passed := passed.push idx
  return passed

end Catalogue

-- Without Lake's import plan even an exported import maps every private olean
-- part. For the whole library this can exceed the system's file mapping limit.
-- A cached setup may come from another checkout. Resolve each module locally.
private def publicArtifacts (modules : Array String) : IO (NameMap ImportArtifacts) := do
  let path : System.FilePath := ".lake/build/ir/TopologyByExample.setup.json"
  if !modules.contains "TopologyByExample" || !(← path.pathExists) then return {}
  let setup ← ModuleSetup.load path
  unless setup.isModule && setup.name == `TopologyByExample do return {}
  let mut arts : NameMap ImportArtifacts := {}
  for (name, files) in setup.importArts do
    if files.olean? == some (← findOLean name) then arts := arts.insert name files
  return arts

-- Lake's plan for the library root omits private olean parts. An `import all`
-- can need those parts even on a transitive dependency. Let Lean load the
-- requested full imports first, then extend the same import state with the
-- ordinary imports using Lake's plan. This avoids mapping every private part
-- of the library for a proof that unfolds a few definitions.
private def importForChecks (modules full : Array String) (useModules : Bool) : IO Environment := do
  let ordinary := modules.filter fun m => !full.contains m
  let deps : Array Import := ordinary.map fun m => { module := m.toName }
  let extra : Array Import := full.map fun m =>
    { module := m.toName, importAll := true, isExported := false }
  let level := if useModules then OLeanLevel.exported else OLeanLevel.private
  let arts ← if useModules then publicArtifacts ordinary else pure {}
  if extra.isEmpty || Std.TreeMap.isEmpty arts then
    return ← importModules (deps ++ extra) {} (loadExts := true) (level := level) (arts := arts)
  let imports := extra ++ deps
  for i in imports do
    if i.module.isAnonymous then throw <| IO.userError "expected a module name"
  withImporting do
    let (_, s) ← (importModulesCore extra level).run
    let (_, s) ← (importModulesCore deps level arts).run s
    finalizeImport s imports {} (leakEnv := false) (loadExts := true) (level := level)

unsafe def main (args : List String) : IO UInt32 := do
  let path :: imports :: modes := args | throw <| IO.userError "expected claim and module lists"
  -- A published statement must work for a reader using the Lean module system.
  -- Import only what the named modules expose, retaining the kernel and axiom checks.
  let mode := modes.headD "check"
  let useModules := modes[1]? == some "--public"
  unless modes.length ≤ 1 || useModules do throw <| IO.userError "unexpected checker option"
  -- A proof may need a definition that Lean keeps opaque across an ordinary
  -- module boundary. Honour explicit `import all` directives for proofs only.
  let mut full : Array String := #[]
  for arg in modes.drop 2 do
    let flag := "--import-all="
    let name := (arg.drop flag.length).toString
    unless (mode == "probe" || mode == "stream") && arg.startsWith flag && !name.isEmpty do
      throw <| IO.userError s!"unexpected checker option: {arg}"
    full := full.push name
  unless ["check", "terms", "probe", "probe-indices", "stream"].contains mode do
    throw <| IO.userError "invalid mode"
  let checks : Array Catalogue.Claim ← if mode == "stream" then do
      unless path == "-" do throw <| IO.userError "stream expects - for standard input"
      pure #[]
    else do
      IO.ofExcept (Json.parse (← IO.FS.readFile path) >>= fromJson?)
  let modules : Array String ← IO.ofExcept (Json.parse (← IO.FS.readFile imports) >>= fromJson?)
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let env ← importForChecks modules full useModules
  let scopes := [`Cardinal, `Topology, `Filter, `Set]
  let ctx : Core.Context := {
    fileName := path, fileMap := default, maxHeartbeats := 0,
    maxRecDepth := 8000, openDecls := scopes.map fun n => .simple n [] }
  if mode == "stream" then
    -- Reuse imports for interactive proof development. Each line still gets a
    -- fresh checker state, including the cache of audited declarations.
    let input ← IO.getStdin
    let output ← IO.getStdout
    let mut failed := false
    repeat
      let line ← input.getLine
      if line.isEmpty then break
      let batch : Array Catalogue.Claim ← IO.ofExcept (Json.parse line >>= fromJson?)
      let (count, _, _) ← (Catalogue.test batch scopes mode).toIO ctx {env}
      output.putStrLn (Json.mkObj [("failures", toJson count)]).compress
      output.flush
      failed := failed || count != 0
    return if failed then 1 else 0
  if mode == "probe-indices" then
    let nWorkers := ((← IO.getEnv "TBX_CHECK_WORKERS").bind String.toNat?).getD 4 |>.max 1 |>.min 8
    let mut buckets : Array (Array (Nat × Catalogue.Claim)) := Array.replicate nWorkers #[]
    for i in [:checks.size] do
      let b := i % nWorkers
      buckets := buckets.set! b (buckets[b]!.push (i, checks[i]!))
    let mut tasks : Array (Task (Except IO.Error (Array Nat))) := #[]
    for chunk in buckets do
      let t ← IO.asTask (prio := .dedicated) do
        let (arr, _, _) ← (Catalogue.probeIndices chunk scopes).toIO ctx {env}
        return arr
      tasks := tasks.push t
    let mut passed : Array Nat := #[]
    for t in tasks do
      passed := passed ++ (← IO.ofExcept t.get)
    IO.println (toJson passed).compress
    return 0
  let count ← if mode == "check" && checks.size >= 256 then do
    let nWorkers := ((← IO.getEnv "TBX_CHECK_WORKERS").bind String.toNat?).getD 4 |>.max 1 |>.min 8
    let mut buckets : Array (Array Catalogue.Claim) := Array.replicate nWorkers #[]
    for i in [:checks.size] do
      let b := i % nWorkers
      buckets := buckets.set! b (buckets[b]!.push checks[i]!)
    let mut tasks : Array (Task (Except IO.Error Nat)) := #[]
    for chunk in buckets do
      let t ← IO.asTask (prio := .dedicated) do
        let (c, _, _) ← (Catalogue.test chunk scopes mode).toIO ctx {env}
        return c
      tasks := tasks.push t
    let mut total := 0
    for t in tasks do
      total := total + (← IO.ofExcept t.get)
    pure total
  else do
    let (c, _, _) ← (Catalogue.test checks scopes mode).toIO ctx {env}
    pure c
  if mode == "probe" then return 0
  if mode == "check" then IO.println s!"Checked {checks.size} claims with {count} failures"
  return if count == 0 then 0 else 1
