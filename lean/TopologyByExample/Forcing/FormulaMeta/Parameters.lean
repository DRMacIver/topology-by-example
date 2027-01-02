/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Defining sets with parameters

For a goal of the form `DefinablePred V P` or `DefTerm V t`, use
`zfparams [ha, hb]` with `ha : a ∈ V` and `hb : b ∈ V`. The tactic
replaces the parameters by variables and proves uniform definability
by `uform_auto`. The remaining variables of the predicate keep their
relative order. In particular, no manual reindexing is necessary.
Supply additional uniform lemmas with `zfparams [ha, hb] using [h]`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

universe u

theorem DefTerms.variables (V : Set ZFSet.{u}) [TransitiveZF V] :
    DefTerms V fun ρ ↦ ρ := fun i ↦ .var i

end TopologyByExample.Forcing

end

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Meta Elab Tactic

/-- Bind the parameters before the original environment. Abstract the model
and its instance too, so that predicates may depend on the ambient model. -/
private def bindParams (model base theory inst rel : Expr) (xs : Array Expr) : MetaM Expr := do
  let .forallE _ envTy _ _ ← whnf (← inferType rel)
    | throwError "expected a function on environments"
  withLocalDeclD `V (← inferType model) fun v ↦ do
    withLocalDecl `h .instImplicit (← mkAppM ``ModelOf #[theory, v]) fun h ↦ do
      let hZF ← mkAppOptM ``ModelOf.toTransitiveZF #[some theory, some v, some h]
      withLocalDeclD `ρ envTy fun r ↦ do
        let body := (mkApp rel r).headBeta
        let old ← withLocalDeclD `i (mkConst ``Nat) fun i ↦ do
          mkLambdaFVars #[i] (mkApp r (mkApp2 (mkConst ``Nat.add) i (mkNatLit xs.size)))
        let body ← Meta.transform body (pre := fun e ↦ do
          if e == r then return .done old
          if e.isApp && e.appFn!.consumeMData == r then
            if let some i ← getNatValue? e.appArg! then
              return .done (mkApp r (mkNatLit (i + xs.size)))
          if e == base then return .done hZF
          if e == inst then return .done h
          if e == model then return .done v
          if let some i := xs.idxOf? e then return .done (mkApp r (mkNatLit i))
          -- A parameter can have a local name, as when a previously defined
          -- carrier is given by its defining expression in the membership proof.
          if (e.isApp || e.isFVar) && !e.hasMVar then
            let t ← inferType e
            -- The same model structure can arrive through different projections.
            -- Abstract the entire proof before changing its carrier.
            if t.isAppOf ``TransitiveZF && (← isDefEq t (← inferType base)) then
              return .done hZF
            if (t.isAppOf ``ModelOf || t.isAppOf ``TransitiveModel) &&
                (← isDefEq t (← inferType inst)) then
              return .done h
            if t.isConstOf ``ZFSet then
              for x in xs, i in [:xs.size] do
                if ← isDefEq e x then return .done (mkApp r (mkNatLit i))
          return .continue)
        check body
        mkLambdaFVars #[v, h, r] body.headBeta

/-- The membership proofs determine both the parameters and the
substitution used to recover the original predicate. -/
private def withParams (hs : Array (TSyntax `term)) (goal : MVarId) :
    TacticM (List MVarId) := do
  let ty ← instantiateMVars (← goal.getType)
  let isTerm := (← whnfUntil ty ``DefTerm).isSome
  let some target ← whnfUntil ty (if isTerm then ``DefTerm else ``DefinablePred)
    | throwError "expected a definable predicate or term"
  let model := target.getAppArgs[0]!
  let base ← synthInstance (← mkAppM ``TransitiveZF #[model])
  let (theory, inst) ← modelAssumptions model
  let mut terms ← mkAppOptM ``DefTerms.variables #[some model, some base]
  let some setTy ← whnfUntil (← inferType model) ``Set
    | throwError "expected a set as the ambient model, got {← inferType model}"
  let elem := setTy.appArg!
  let mut xs := #[]
  for h in hs.reverse do
    let x ← mkFreshExprMVar elem
    let proof ← elabTermEnsuringType h (← mkAppM ``Membership.mem #[model, x])
    let x ← instantiateMVars x
    if x.hasMVar then throwErrorAt h "could not infer the parameter"
    xs := xs.push x
    terms ← mkAppM ``DefTerms.cons #[← mkAppM ``DefTerm.const #[proof], terms]
  let f ← bindParams model base theory inst target.appArg! xs.reverse
  let rule := if isTerm then ``CaptureFormula.TermOver else ``TreePoset.UniformOver
  let sub ← mkFreshExprSyntheticOpaqueMVar (← mkAppM rule #[theory, f])
  let spec := if isTerm then ``CaptureFormula.TermOver.defTerm else ``uniform_toDefinablePred
  let fixed ← mkAppOptM spec #[some theory, none, some sub, some model, some inst]
  let subst := if isTerm then ``DefTerm.substitute else ``DefinablePred.substitute
  let proof ← mkAppM subst #[fixed, terms]
  unless ← isDefEq (← inferType proof) target do
    throwError "substitution failed to recover the predicate"
  goal.assign proof
  return [sub.mvarId!]

/-- Prove definability by treating specified parameters as additional variables. -/
syntax (name := zfParams) "zfparams " "[" term,* "]" (" using " "[" term,* "]")? : tactic

elab_rules : tactic
  | `(tactic| zfparams [$hs,*] $[using [$xs,*]]?) => withMainContext do
    let g ← getMainGoal
    replaceMainGoal (← withParams hs.getElems g)
    match xs with
    | some lemmas => evalTactic (← `(tactic| uform_auto [$lemmas,*]))
    | none => evalTactic (← `(tactic| uform_auto))

end TopologyByExample.Forcing.FormulaMeta
