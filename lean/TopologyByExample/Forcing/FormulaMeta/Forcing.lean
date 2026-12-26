/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Language
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Named parameters in forcing expressions

In `forcing% P [x := σ, y := τ] in V => x ∈ powersetIn V y` the variables
`x` and `y` denote the interpretations of the names `σ` and `τ` in the
generic extension `V`. The result belongs to `P.completion`.

* `name% P [x := σ] in V => powersetIn V x` produces a name.
* `witness% P [x := σ] in V for y => y ∈ x` gives the maximum principle for
  this predicate. Supply a proof of existence in each extension to obtain
  one name working in all extensions.

The syntax elaborates to the ordinary named-parameter API. The tactic
`uform_auto` checks definability. Supply parameters explicitly as names,
even for ground sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean

syntax forcingArg := ident " := " term

private def bindNames (args : TSyntaxArray ``forcingArg) (reserved : Array Ident) (body : Term) :
    MacroM (Term × Term × Ident) := do
  let r := mkIdent (← MonadQuotation.addMacroScope `ρ)
  let mut names := #[]
  let mut keys : Array Ident := #[]
  for arg in args do
    let `(forcingArg| $x:ident := $e) := arg | Macro.throwUnsupported
    if reserved.any (fun k ↦ k.getId == x.getId) then
      Macro.throwErrorAt x "forcing parameter shadows a bound variable"
    if keys.any (fun k ↦ k.getId == x.getId) then
      Macro.throwErrorAt x "duplicate forcing parameter"
    names := names.push e
    keys := keys.push x
  let mut expr := body
  for i in (List.range keys.size).reverse do
    let x := keys[i]!
    let idx := Syntax.mkNumLit (toString i)
    expr ← `(let $x := $r $idx; $expr)
  let params ← `(ForcingPoset.Name.env [$names,*])
  return (params, expr, r)

/-- Boolean value of an assertion about named sets in the extension. -/
macro "forcing% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " => " body:term :
    term => do
  let (params, expr, r) ← bindNames args.getElems #[v] body
  `(ForcingPoset.boolean $p $params (fun $v _ $r ↦ $expr) (by
    try dsimp only
    uform_auto))

/-- A name for a definable expression in named sets. -/
macro "name% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " => " body:term :
    term => do
  let (params, expr, r) ← bindNames args.getElems #[v] body
  `(ForcingPoset.nameOfTerm $p $params (fun $v _ $r ↦ $expr) (by
    try dsimp only
    uform_auto))

/-- Choose a single name witnessing a predicate in every extension. -/
macro "witness% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " for " x:ident
    " => " body:term : term => do
  if v.getId == x.getId then Macro.throwErrorAt x "witness shadows the model variable"
  let (params, expr, r) ← bindNames args.getElems #[v, x] body
  `(ForcingPoset.witness $p $params (fun $v _ $x $r ↦ $expr) (by
    try dsimp only
    uform_auto))

end TopologyByExample.Forcing.FormulaMeta
