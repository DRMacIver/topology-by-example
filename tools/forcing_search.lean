/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

import Lean.Data.Json
import TopologyByExample.Forcing.UniverseSpectrum.Search.Constructors
import TopologyByExample.Forcing.UniverseSpectrum.Search.Signed
meta import TopologyByExample.Forcing.UniverseSpectrum.Search.Constructors
meta import TopologyByExample.Forcing.UniverseSpectrum.Search.Signed

/-!
# Search for forcing recipes

From `lean/`, run `lake env lean --run ../tools/forcing_search.lean --help`.
All results come from the same functions used in the coverage proofs.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

open TopologyByExample.Forcing
open TopologyByExample.Forcing.UniverseProfile
open TopologyByExample.Forcing.UniverseProfile.Search
open Lean (Json Name toJson)

private def codes := (signs (continuumHypothesis false)).map Prod.fst

private def extraCodes : List Extra :=
  (jointIndex.{0}.flatMap fun a ↦ a.literals.map Prod.fst).eraseDups

private def declarations : List Name :=
  (((full.{0}.paths 4 .initial).flatMap fun p ↦ p.steps.map fun s ↦ s.2.declaration) ++
    jointIndex.{0}.map fun a ↦ a.entry.declaration).eraseDups

private def resolve (arg : String) : Except String Name :=
  match declarations.filter (fun n ↦ n.toString == arg || n.toString.endsWith ("." ++ arg)) with
  | [n] => .ok n
  | [] => .error s!"Unknown constructor {arg}. Use --list to see the registered names."
  | _ => .error s!"Ambiguous constructor {arg}. Give the full declaration name."

private structure Query where
  ground : Option String := none
  depth : Nat := 4
  joint : Bool := false
  wanted : List (String × Bool) := []
  extra : List Literal := []
  via : List Name := []
  hidden : List Name := []
  terms : List String := []
  details : Bool := false
  json : Bool := false
  summary : Bool := false

private def parse (q : Query) : List String → Except String Query
  | [] => do
    let needsDiamond := q.joint || !q.extra.isEmpty
    let ground := q.ground.getD (if needsDiamond then "diamond" else "common")
    if needsDiamond && ground != "diamond" then
      throw "Joint requests require the diamond ground."
    if q.summary && (q.json || q.details) then
      throw "Use --summary alone or choose --json or --details for individual paths."
    return { q with ground := some ground }
  | "--joint" :: rest => parse { q with joint := true } rest
  | "--json" :: rest => parse { q with json := true } rest
  | "--summary" :: rest => parse { q with summary := true } rest
  | "--details" :: rest => parse { q with details := true } rest
  | "--ground" :: g :: rest => do
    unless ["common", "power", "prepared", "diamond"].contains g do
      throw "Choose --ground common, power, prepared or diamond."
    parse { q with ground := some g } rest
  | "--depth" :: k :: rest => do
    let some n := k.toNat? | throw "Expected a natural number after --depth."
    parse { q with depth := n } rest
  | "--without" :: s :: rest => do
    let n ← resolve s
    parse { q with hidden := n :: q.hidden } rest
  | "--via" :: s :: rest => do
    let n ← resolve s
    parse { q with via := n :: q.via } rest
  | "--match" :: term :: rest => parse { q with terms := term.toLower :: q.terms } rest
  | arg :: rest => do
    if arg.startsWith "--" then
      throw s!"Unknown option or missing argument at {arg}. See --help."
    let positive := !arg.startsWith "~"
    let code := if positive then arg else (arg.drop 1).toString
    if codes.contains code then
      parse { q with wanted := (code, positive) :: q.wanted } rest
    else
      let some f := extraCodes.find? (fun x ↦ x.code == code)
        | throw s!"Unknown sign {arg}. See --help for the available names."
      parse { q with extra := (f, positive) :: q.extra } rest

private def signedText (x : String × Bool) : String := if x.2 then x.1 else "~" ++ x.1

private def profileText (v : UniverseProfile) : String :=
  String.intercalate " " ((signs v).map signedText)

private def stageText : Stage → String
  | .initial => "GCH and a binary Souslin tree"
  | .power => "CH, diamond and 2^ℵ₁ > ℵ₂"
  | .prepared => "Cohen preparation with old labels, GCH and a tree"
  | .raised x sh => "𝔠 = ℵ₂ and " ++ profileText (x.ordinary true sh)
  | .endpoint v => profileText v

private def diamondText := "GCH and diamond"

private structure Result where
  profile : UniverseProfile
  additional : List String
  steps : List (String × Entry)

private def paths (q : Query) (s : Stage) : List Result :=
  let book := q.hidden.foldl Index.hide full.{0}
  (book.find q.depth s q.wanted).map fun p ↦
    ⟨p.profile, [], p.steps.map fun step ↦ (stageText step.1, step.2)⟩

private def joints (q : Query) : List Result :=
  let book := jointIndex.{0}.filter fun a ↦ !(q.hidden.contains a.entry.declaration)
  (findJoint book q.wanted q.extra).map fun a ↦
    ⟨a.joint.profile, a.literals.map fun x ↦ signedText (x.1.code, x.2),
      [(diamondText, a.entry)]⟩

private def searchText (s : String × Entry) : String :=
  let e := s.2
  (String.intercalate " " ([s.1, e.declaration.toString, e.witnesses, e.preservation, e.limits] ++
    (e.density ++ e.symmetry ++ e.references.witnesses ++ e.references.preservation ++
      e.references.limits).map Name.toString)).toLower

private def results (q : Query) : List Result :=
  let ordinary := if q.joint || !q.extra.isEmpty then [] else
    match q.ground with
    | some "power" => paths q .power
    | some "prepared" => paths q .prepared
    | _ => paths q .initial
  let stronger := if q.ground == some "diamond" && q.depth > 0 then joints q else []
  (ordinary ++ stronger).filter fun r ↦
    q.via.all (fun n ↦ r.steps.any fun s ↦ s.2.declaration == n) &&
    q.terms.all (fun t ↦ r.steps.any fun s ↦ (searchText s).contains t)

private def stepJson (s : String × Entry) : Json :=
  let e := s.2
  .mkObj [
    ("requires", toJson s.1),
    ("declaration", toJson e.declaration.toString),
    ("witnesses", toJson e.witnesses),
    ("witnessReferences", toJson (e.references.witnesses.map Name.toString)),
    ("preservation", toJson e.preservation),
    ("preservationReferences", toJson (e.references.preservation.map Name.toString)),
    ("limits", toJson e.limits),
    ("limitReferences", toJson (e.references.limits.map Name.toString)),
    ("density", toJson (e.density.map Name.toString)),
    ("symmetry", toJson (e.symmetry.map Name.toString))]

private def resultJson (r : Result) : Json :=
  .mkObj [
    ("profile", toJson ((signs r.profile).map signedText)),
    ("additional", toJson r.additional),
    ("steps", toJson (r.steps.map stepJson))]

private def showResult (q : Query) (r : Result) : IO Unit := do
  if q.json then return ← IO.println (resultJson r).compress
  let names := String.intercalate " → " (r.steps.map fun s ↦ s.2.declaration.getString!)
  IO.println s!"{profileText r.profile}    {names}"
  unless r.additional.isEmpty do
    IO.println ("  " ++ String.intercalate " " r.additional)
  if q.details then
    for (ground, e) in r.steps do
      IO.println s!"  {e.declaration}"
      IO.println s!"    Requires       {ground}"
      IO.println s!"    Witnesses      {e.witnesses}"
      for w in e.references.witnesses do IO.println s!"                   {w}"
      IO.println s!"    Preserves      {e.preservation}"
      for p in e.references.preservation do IO.println s!"                   {p}"
      IO.println s!"    Limits         {e.limits}"
      for l in e.references.limits do IO.println s!"                   {l}"
      for d in e.density do IO.println s!"    Density        {d}"
      for h in e.symmetry do IO.println s!"    Symmetry       {h}"

private def help : IO Unit := do
  IO.println "Usage  lake env lean --run ../tools/forcing_search.lean [options] [sign ...]"
  IO.println ""
  IO.println "Give codes for positive signs and quote '~CODE' for negative signs."
  IO.println ("Exact codes  " ++ String.intercalate " " codes)
  IO.println ("Additional predicates  " ++ String.intercalate " " (extraCodes.map Extra.code))
  IO.println ""
  IO.println "--ground G   Start from common (default), power, prepared or diamond."
  IO.println "--depth N    Use up to N registered constructors (default 4)."
  IO.println "--without C  Exclude constructor C before composing paths."
  IO.println "--via C      Keep paths using C."
  IO.println "--match S    Match text in any step, ignoring case."
  IO.println "--joint      Show only joint requirements. Extra predicates imply this."
  IO.println "             Joint searches default to the diamond ground."
  IO.println "--list       List registered constructor names."
  IO.println "--details    Describe each step and show supporting declarations."
  IO.println "--json       Print one JSON object per path."
  IO.println "--summary    Count paths and distinct profiles."

/-- Search one ground and report only matching paths. -/
public def main (args : List String) : IO UInt32 := do
  if args == ["--help"] then
    help
    return 0
  if args == ["--list"] then
    for n in declarations do IO.println n
    return 0
  match parse {} args with
  | .error msg =>
    IO.eprintln msg
    return 2
  | .ok q =>
    let rows := results q
    if q.summary then
      let n := (rows.map Result.profile).eraseDups.length
      IO.println s!"{rows.length} paths, {n} distinct profiles"
    else
      for r in rows do showResult q r
    return if rows.isEmpty then 1 else 0
