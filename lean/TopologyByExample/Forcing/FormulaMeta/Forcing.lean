/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Indexed
public import TopologyByExample.Forcing.Boolean.Maximum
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
  one name working in all extensions. Add `at hp` after `for y` to restrict
  the assertion to a condition, or `if b` to restrict it to a Boolean value.
* `witnesses% P hi [a := .const σ, i := .index P hi] in V for y => y ∈ apply a i`
  chooses a ground table indexed by the set with membership proof `hi`. Parameters
  are indexed names. Use `.const` for a fixed name and `.index` for the index itself.
* `maximum% P [x := σ] in V for y => y ∈ x` supplies a name that works
  in every extension in which a witness exists.
* `cone% P [x := σ] in V => x ≠ ∅` turns truth in one generic extension
  into truth throughout a condition of its generic.

The syntax elaborates to the ordinary named-parameter API. The tactic
`uform_auto` checks definability. Supply parameters explicitly as names,
even for ground sets. Use `simp only [forcing_simps]` to reduce evaluations of the
environment of names. For a predicate already expressed as a bounded formula,
`ForcingPoset.cone_of_bounded` accepts the corresponding list of names directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

namespace ForcingPoset.Name

@[simp, forcing_simps]
theorem env_zero (σ : P.Name) (l : List P.Name) : env (σ :: l) 0 = σ := rfl

@[simp, forcing_simps]
theorem env_succ (σ : P.Name) (l : List P.Name) (i : ℕ) :
    env (σ :: l) (i + 1) = env l i := rfl

end ForcingPoset.Name

open ForcingPoset in
/-- Apply the forcing theorem to a bounded formula in a finite list of named arguments. -/
theorem ForcingPoset.cone_of_bounded (P : ForcingPoset M.carrier) (l : List P.Name)
    {R : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 R) (hg : IsGeneric P G) :
    R (fun i ↦ (Name.env l i).eval hg) →
      ∃ c ∈ G, ∀ H, ∀ hh : IsGeneric P H, c ∈ H → R (fun i ↦ (Name.env l i).eval hh) :=
  P.on_cone (Name.env l) _ (FormulaMeta.pureFormula_toUniform h.toPureFormula) hg

end TopologyByExample.Forcing

end

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean

/-- The name of a variable together with its value. -/
syntax forcingArg := ident " := " term

private def bindNames (args : TSyntaxArray ``forcingArg) (reserved : Array Ident) (body : Term)
    (indexProof : Option Term := none) : MacroM (Term × Term × Ident) := do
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
  let params ← match indexProof with
    | none => `(ForcingPoset.Name.env [$names,*])
    | some hi => `(ForcingPoset.IndexedName.env $hi [$names,*])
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

/-- Obtain a condition on which the displayed assertion remains true. -/
macro "cone% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " => " body:term :
    term => do
  let (params, expr, r) ← bindNames args.getElems #[v] body
  `(ForcingPoset.on_cone $p $params (fun $v _ $r ↦ $expr) (by
    try dsimp only
    uform_auto))

private def witnessTerm (fn p : Term) (args : TSyntaxArray ``forcingArg) (v x : Ident)
    (body : Term) (indexProof : Option Term := none) : MacroM Term := do
  if v.getId == x.getId then Macro.throwErrorAt x "witness shadows the model variable"
  let (params, expr, r) ← bindNames args #[v, x] body indexProof
  `($fn $p $params (fun $v _ $x $r ↦ $expr) (by
    try dsimp only
    uform_auto))

/-- Choose one name for a witness, optionally below a condition. -/
macro "witness% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " for " x:ident
    " => " body:term : term => do
  witnessTerm (← `(ForcingPoset.witness)) p args.getElems v x body

/-- Choose a ground table of names with a witness at each index. -/
macro "witnesses% " p:term:max hi:term:max " [" args:forcingArg,* "]" " in " v:ident " for "
    x:ident " => " body:term : term => do
  witnessTerm (← `(ForcingPoset.witnesses)) p args.getElems v x body (some hi)

/-- Restrict witness selection to a single condition. -/
macro "witness% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " for " x:ident
    " at " hp:term " => " body:term : term => do
  let e ← witnessTerm (← `(ForcingPoset.witnessAt)) p args.getElems v x body
  `($e $hp)

/-- Choose one name on the Boolean region specified by the given value. -/
macro "witness% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " for " x:ident
    " if " b:term " => " body:term : term => do
  let e ← witnessTerm (← `(ForcingPoset.witnessOn)) p args.getElems v x body
  `($e $b)

/-- Choose one name whose success is equivalent to existence of a witness. -/
macro "maximum% " p:term:max " [" args:forcingArg,* "]" " in " v:ident " for " x:ident
    " => " body:term : term => do
  witnessTerm (← `(ForcingPoset.maximum)) p args.getElems v x body

end TopologyByExample.Forcing.FormulaMeta
