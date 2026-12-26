/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Substitution
public meta import Lean.Elab.Tactic

/-!
# Applying a definability theorem at any arity

`zfapp h` reduces definability of a relation applied to composite
arguments to definability of the individual terms. The hypothesis
`h` has the form `DefinablePred V fun ρ ↦ R (ρ 0) … (ρ n)`, with
any number of fixed arguments before the varying ones. The usual
`Definable1`, `Definable2` and similar abbreviations also work.
Each goal is a `DefTerm` and can be solved by `zfdef` or by hand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Meta Elab Tactic

/-- Split an application of a definable predicate into definability of its arguments. -/
elab "zfapp " h:term : tactic => withMainContext do
  let proof ← elabTermForApply h
  liftMetaTactic fun goal ↦ do
    let some target ← whnfUntil (← goal.getType) ``DefinablePred
      | throwError "zfapp expects a definability goal"
    let some src ← whnfUntil (← inferType proof) ``DefinablePred
      | throwError "the supplied theorem must prove definability"
    let target ← instantiateMVars target
    let src ← instantiateMVars src
    let model := target.getAppArgs[0]!
    unless ← isDefEq src.getAppArgs[0]! model do
      throwError "the supplied theorem concerns a different model"
    let .lam _ ty body _ := target.appArg!.consumeMData.headBeta.consumeMData
      | throwError "expected a predicate on an environment"
    let .lam _ _ pat _ := src.appArg!.consumeMData.headBeta.consumeMData
      | throwError "expected a predicate on an environment in the theorem"
    let args := body.consumeMData.headBeta.consumeMData.getAppArgs
    let vars := pat.consumeMData.headBeta.consumeMData.getAppArgs
    unless args.size == vars.size do
      throwError "different numbers of arguments"
    let mut goals := #[]
    for v in vars, a in args do
      let v := v.consumeMData
      if v.hasLooseBVars then
        unless v.isApp && v.appFn!.consumeMData == .bvar 0 && !v.appArg!.hasLooseBVars do
          throwError "expected a variable, found {v}"
        unless (← getNatValue? v.appArg!) == some goals.size do
          throwError "expected consecutive variables starting at index zero"
        let term := mkLambda `ρ .default ty a
        let m ← mkFreshExprSyntheticOpaqueMVar (← mkAppM ``DefTerm #[model, term])
        goals := goals.push m
    let some last := goals.back? | throwError "no variable arguments"
    let mut terms ← mkAppM ``DefTerms.last #[last]
    for g in goals.pop.reverse do
      terms ← mkAppM ``DefTerms.cons #[g, terms]
    let applied ← mkAppM ``DefinablePred.substitute #[proof, terms]
    unless ← isDefEq (← inferType applied) target do
      throwError "the supplied theorem does not match this application"
    goal.assign applied
    return goals.toList.map Expr.mvarId!

end TopologyByExample.Forcing.FormulaMeta
