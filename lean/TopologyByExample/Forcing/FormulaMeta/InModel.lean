/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Comprehension
public import TopologyByExample.Forcing.FormulaMeta.Parameters
public meta import Lean.Elab.Tactic
public meta import Lean.Util.ForEachExpr

/-!
# Membership of a set in a transitive model

`in_model` abstracts the parameters known to belong to the model and proves
that the resulting expression is a uniform term or predicate. It works for goals
`x ∈ M`, `Definable2 M P` (and other arities), `DefTerm M t` and `DefinablePred M P`.
They use the same substitution as `zfparams` and the same registrations as
`uform_auto`. In particular `ZFSet.sep` is available under binders.

Membership fields of bundles and chains of membership hypotheses are read
automatically. Supply extra proofs with `in_model [hx]`. A set with no proof
of membership in the target model is never treated as a parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

/-- Start the assignment with the empty set in every slot. -/
theorem emptyAssignment (V : Set ZFSet.{u}) [TransitiveZF V] :
    ∀ _ : ℕ, (∅ : ZFSet.{u}) ∈ V := fun _ ↦ TransitiveModel.empty_mem V

/-- Every element of an internal set is internal. -/
theorem parameter_mem {V : Set ZFSet.{u}} [TransitiveZF V] {A x : ZFSet.{u}}
    (hA : A ∈ V) (hx : x ∈ A) : x ∈ V := TransitiveModel.trans hA hx

end TopologyByExample.Forcing.FormulaMeta

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Elab Tactic Meta

private def membership? (ty : Expr) : Option (Expr × Expr) := do
  guard (ty.isAppOfArity ``Membership.mem 5)
  return (ty.getAppArgs[4]!, ty.getAppArgs[3]!)

/-- Use the project's substitution proof for both predicates and terms. -/
private def definability (ty t : Expr) (known : Array (Expr × Expr)) : TacticM Expr := do
  let ps := known.filter fun (x, _) ↦ (t.find? (· == x)).isSome
  let hs ← ps.mapM fun (_, h) ↦ Term.exprToSyntax h
  let goal ← mkFreshExprMVar ty
  let saved ← getGoals
  setGoals [goal.mvarId!]
  try
    evalTactic (← `(tactic| zfparams [$hs,*]))
    unless (← getGoals).isEmpty do throwError "unsolved definability subgoals"
  finally
    setGoals saved
  instantiateMVars goal

private def proveTerm (v inst t : Expr) (known : Array (Expr × Expr)) : TacticM Expr := do
  if let some (_, h) := known.find? (·.1 == t) then return h
  let ty ← inferType t
  let rel ← withLocalDeclD `ρ (← mkArrow (mkConst ``Nat) ty) fun ρ ↦
    mkLambdaFVars #[ρ] t
  let h ← definability (← mkAppM ``DefTerm #[v, rel]) t known
  let env ← withLocalDeclD `i (mkConst ``Nat) fun i ↦ do
    mkLambdaFVars #[i] (← mkAppOptM ``EmptyCollection.emptyCollection #[some ty, none])
  let hm ← mkAppOptM ``emptyAssignment #[some v, some inst]
  mkAppM ``DefTerm.mem #[h, env, hm]

/-- Read direct membership hypotheses, including fields of internal
objects. A projected expression like `f.range.val` also exposes the
membership field of `f.range`, even when the latter is no local variable. -/
private def evidence (v t : Expr) : MetaM (Array (Expr × Expr)) := do
  let env ← getEnv
  let mut facts := #[]
  let mut objects := #[]
  for d in ← getLCtx do
    if d.isImplementationDetail then continue
    let ty := (← instantiateMVars d.type).consumeMData
    if (membership? ty).isSome then
      facts := facts.push (d.toExpr, ty)
    else if let .const name _ := ty.getAppFn then
      if isStructure env name && !isClass env name && (ty.find? (· == v)).isSome then
        objects := objects.push d.toExpr
  let refs ← IO.mkRef objects
  t.forEach fun e ↦ do
    unless e.isApp && !e.hasLooseBVars do return
    let .const name _ := e.getAppFn | return
    let some proj := env.getProjectionFnInfo? name | return
    unless !proj.fromClass && e.getAppNumArgs == proj.numParams + 1 do return
    let obj := e.appArg!
    unless (← refs.get).contains obj do refs.modify (·.push obj)
  for obj in ← refs.get do
    let ty ← whnf (← inferType obj)
    let .const name _ := ty.getAppFn | continue
    for field in getStructureFields env name do
      let h ← mkProjection obj field
      let type := (← inferType h).headBeta.consumeMData
      if (membership? type).isSome then facts := facts.push (h, type)
  return facts

/-- Follow just those membership chains relevant to a subterm of the goal.
Try the outer sets first, so one transitivity pass suffices on a simple chain. -/
private def dependencies (t : Expr) (edges : Array (Expr × Expr × Expr)) :
    MetaM (Array (Expr × Expr × Expr)) := do
  let mut byElem : Std.HashMap Expr (Array (Expr × Expr)) := {}
  for (x, a, h) in edges do
    byElem := byElem.insert x ((byElem.getD x #[]).push (a, h))
  let pending ← IO.mkRef #[t]
  let needed ← IO.mkRef #[]
  let seen ← IO.mkRef (∅ : Std.HashSet Expr)
  for i in [:edges.size + 1] do
    let some term := (← pending.get)[i]? | break
    term.forEach fun e ↦ do
      let some links := byElem[e]? | return
      if (← seen.get).contains e then return
      seen.modify (·.insert e)
      for (a, h) in links do
        needed.modify (·.push (e, a, h))
        pending.modify (·.push a)
  return (← needed.get).reverse

/-- Obtain membership proofs from the context and close under transitivity. -/
private def parameters (v inst t : Expr) (extra : Array Expr) :
    TacticM (Array (Expr × Expr)) := do
  let mut known := #[]
  let mut edges := #[]
  for h in extra do
    let ty ← instantiateMVars (← inferType h)
    let some (x, a) := membership? ty
      | throwError "in_model expected a proof of membership, got {ty}"
    unless ← isDefEq a v do throwError "in_model expected {x} ∈ {v}, got {ty}"
    known := known.push (x, h)
  for (h, ty) in ← evidence v t do
    let some (x, a) := membership? ty | continue
    if a == v then known := known.push (x, h)
    else if ty.getAppArgs[1]!.isConstOf ``ZFSet then
      edges := edges.push (x, a, h)
  let needed ← dependencies t edges
  for _ in [:needed.size] do
    let n := known.size
    for (x, a, h) in needed do
      if known.any (·.1 == x) then continue
      let saved ← saveState
      try
        let ha ← proveTerm v inst a known
        known := known.push (x, ← mkAppM ``parameter_mem #[ha, h])
      catch _ =>
        restoreState saved
    if n == known.size then break
  return known

/-- Prove membership or definability in a transitive model.
The optional arguments supply additional proofs of membership in this model. -/
syntax (name := inModelTac) "in_model" ("[" term,* "]")? : tactic

/-- Read the model and the expression whose parameters must belong to it. -/
private def target (ty : Expr) : MetaM (Expr × Expr × Bool) := do
  if let some (t, v) := membership? ty then return (t, v, true)
  for name in [``DefinablePred, ``DefTerm] do
    if let some e ← whnfUntil ty name then return (e.appArg!, e.getAppArgs[0]!, false)
  throwError "in_model expected membership in a model, DefinablePred or DefTerm, got {ty}"

/-- Elaborator for `in_model`. -/
@[tactic inModelTac] def evalInModel : Tactic := fun stx ↦ withMainContext do
  let ty := (← instantiateMVars (← getMainTarget)).consumeMData
  let (t, v, mem) ← target ty
  let inst ← synthInstance (← mkAppM ``TransitiveZF #[v])
  let extras ← match stx with
    | `(tactic| in_model [$xs,*]) => xs.getElems.mapM fun x ↦ elabTerm x none
    | _ => pure #[]
  let known ← parameters v inst t extras
  let solve (ty t : Expr) (hs : Array (Expr × Expr)) : TacticM Unit := do
    let h ← if mem then proveTerm v inst t hs else definability ty t hs
    closeMainGoal `in_model h
  let saved ← saveState
  let run : TacticM Unit := do
    try
      solve ty t known
    catch ex =>
      restoreState saved
      let mut lets := #[]
      for d in ← getLCtx do
        if !d.isLet || known.any (·.1 == d.toExpr) then continue
        let type ← instantiateMVars d.type
        if type.isConstOf ``ZFSet || type.isForall then lets := lets.push d.fvarId
      let expanded ← zetaDeltaFVars ty lets
      if expanded == ty then throw ex
      let (term, _, _) ← target expanded
      solve expanded term (← parameters v inst term extras)
  try run catch ex =>
    throwError "in_model could not prove {ty}.\n\
      Check the parameters belong to {v} and the operations have uniformity lemmas.\n\
      Use in_model [hx] to supply x ∈ {v}.\n{ex.toMessageData}"

end TopologyByExample.Forcing.FormulaMeta
