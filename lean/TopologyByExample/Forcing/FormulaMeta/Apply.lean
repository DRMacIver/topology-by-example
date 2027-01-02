/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Terms
public import TopologyByExample.Forcing.FormulaMeta.Combinators
public import TopologyByExample.Forcing.FormulaMeta.Substitution
public meta import Lean.Elab.Tactic

/-!
# Applying a definability theorem at any arity

`zfapp h` reduces definability of a relation applied to composite
arguments to definability of the individual terms. The hypothesis
`h` has the form `DefinablePred V fun ρ ↦ R (ρ 0) … (ρ n)`, with
fixed arguments allowed among the varying ones. The usual
`Definable1`, `Definable2` and similar abbreviations also work.
Each goal is a `DefTerm` and can be solved by `zfdef` or by hand.
A uniform theorem can also be used directly with `zfapp`. The target
supplies its model.

`uapp h` does the same for `TreePoset.Uniform` with the model and
its instance bound in the relation. Its goals are `CaptureFormula.Term`s.
The same tactics also work when the theorem itself proves `DefTerm` or
`CaptureFormula.Term`, as for a function of several variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

universe u

/-- A uniformly defined function specializes to a term with parameters in any model. -/
theorem CaptureFormula.TermOver.defTerm {Δ : Set ZFSet.{u} → Prop}
    {t : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V],
      (ℕ → ZFSet.{u}) → ZFSet.{u}} (h : CaptureFormula.TermOver Δ t)
    (V : Set ZFSet.{u}) [ModelOf Δ V] :
    DefTerm V (t V) :=
  ⟨h.mem V, FormulaMeta.uniform_toDefinablePred h.graph V⟩

end TopologyByExample.Forcing

end

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Meta Elab Tactic

/-- Peel off the model, instance and environment for a uniform predicate,
or just the environment for a definition with parameters. -/
private def bodyAt (e : Expr) (arity : Nat) : MetaM Expr := do
  match arity with
  | 0 => return e.consumeMData.headBeta.consumeMData
  | n + 1 =>
    let .lam _ _ b _ := e.consumeMData.headBeta.consumeMData
      | throwError "expected an explicit predicate on an environment"
    bodyAt b n

/-- Keep the arguments and binder information of the predicate. -/
private def termAt (e a : Expr) (arity : Nat) : MetaM Expr := do
  match arity with
  | 0 => return a
  | n + 1 =>
    let .lam x t b i := e.consumeMData.headBeta.consumeMData
      | throwError "expected an explicit predicate on an environment"
    return mkLambda x i t (← termAt b a n)

/-- Specialize an unrestricted lemma to the ambient model. Keep ZFC-only
lemmas available in the forcing library, and use plain ZF otherwise. -/
def modelAssumptions (model : Expr) : MetaM (Expr × Expr) := do
  let inst ← match ← synthInstance? (← mkAppM ``TransitiveModel #[model]) with
    | some h => pure h
    | none => mkAppOptM ``TransitiveZF.noExtra #[some model, none]
  let some instType ← whnfUntil (← inferType inst) ``ModelOf
    | throwError "expected a transitive model"
  return (instType.getAppArgs[0]!, inst)

/-- Apply the substitution theorem to all the varying arguments together. -/
private def applyRelation (uniform : Bool) (proof : Expr) (goal : MVarId) :
    MetaM (List MVarId) := do
  let predicate := if uniform then ``TreePoset.UniformOver else ``DefinablePred
  let term := if uniform then ``CaptureFormula.TermOver else ``DefTerm
  let ty ← goal.getType
  let isTerm := (← whnfUntil ty term).isSome
  let rel := if isTerm then term else predicate
  let some target ← whnfUntil ty rel
    | throwError "expected a {rel} goal"
  let model := target.getAppArgs[0]!
  -- `elabTermForApply` deliberately leaves the leading theory parameter
  -- unapplied. Instantiate it before inspecting the predicate's arguments.
  let (params, infos, _) ← forallMetaTelescope (← inferType proof)
  let proof := if infos.all (· == .implicit) then mkAppN proof params else proof
  let proof ← if uniform then pure proof else do
    let globalRel := if isTerm then ``CaptureFormula.TermOver else ``TreePoset.UniformOver
    if (← whnfUntil (← inferType proof) globalRel).isSome then
      let specialize :=
        if isTerm then ``CaptureFormula.TermOver.defTerm else ``uniform_toDefinablePred
      let (theory, inst) ← modelAssumptions model
      mkAppOptM specialize #[some theory, none, some proof, some model, some inst]
    else pure proof
  let some src ← whnfUntil (← inferType proof) rel
    | throwError "expected {rel}, got {← inferType proof}"
  let target ← instantiateMVars target
  let src ← instantiateMVars src
  let binders := if uniform then 3 else 1
  let body ← bodyAt target.appArg! binders
  let pat ← bodyAt src.appArg! binders
  let args := body.getAppArgs
  let vars := pat.getAppArgs
  unless args.size == vars.size do throwError "different numbers of arguments"
  if uniform then
    unless ← isDefEq src.getAppArgs[0]! model do
      throwError "the supplied theorem uses different model assumptions"
  else
    unless ← isDefEq src.getAppArgs[0]! model do
      throwError "the supplied theorem concerns a different model"
  let mut goals := #[]
  for v in vars, a in args do
    let v := v.consumeMData
    if v.hasLooseBVar 0 then
      unless v.isApp && v.appFn!.consumeMData == .bvar 0 && !v.appArg!.hasLooseBVars do
        throwError "expected a variable, found {v}"
      unless (← getNatValue? v.appArg!) == some goals.size do
        throwError "expected consecutive variables starting at index zero"
      let t ← termAt target.appArg! a binders
      let ty ← mkAppM (if uniform then ``CaptureFormula.TermOver else ``DefTerm) #[model, t]
      goals := goals.push (← mkFreshExprSyntheticOpaqueMVar ty)
  let some last := goals.back? | throwError "no variable arguments"
  let finish := if uniform then ``CaptureFormula.TermsOver.last else ``DefTerms.last
  let cons := if uniform then ``CaptureFormula.TermsOver.cons else ``DefTerms.cons
  let subst := match uniform, isTerm with
    | true, true => ``CaptureFormula.TermOver.substitute
    | true, false => ``TreePoset.UniformOver.substitute
    | false, true => ``DefTerm.substitute
    | false, false => ``DefinablePred.substitute
  let mut terms ← mkAppM finish #[last]
  for g in goals.pop.reverse do
    terms ← mkAppM cons #[g, terms]
  let applied ← mkAppM subst #[proof, terms]
  unless ← isDefEq (← inferType applied) target do
    throwError "the supplied theorem does not match this application"
  goal.assign applied
  return goals.toList.map Expr.mvarId!

/-- Split an application of a definable predicate into definability of its arguments. -/
elab "zfapp " h:term : tactic => withMainContext do
  liftMetaTactic (applyRelation false (← elabTermForApply h))

/-- Split a uniform application into the uniform terms used as arguments. -/
elab "uapp " h:term : tactic => withMainContext do
  liftMetaTactic (applyRelation true (← elabTermForApply h))

end TopologyByExample.Forcing.FormulaMeta
