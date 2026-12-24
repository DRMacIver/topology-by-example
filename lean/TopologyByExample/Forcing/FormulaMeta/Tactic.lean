/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Combinators
public meta import Lean.Elab.Tactic
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Automated `MetaM` synthesis tactics for ZF definability

Provides four genuine Lean 4 `MetaM` elaborator tactics (not fixed-arity
`macro_rules`) that track De Bruijn indices, flatten terms, apply arbitrary
registered `@[zf_formula]` / `@[zf_term]` lemmas, and handle optional
extra lemma lists `[h₁, h₂, ...]`:

- `pure_delta0`: synthesizes `PureDelta0 (fun ρ ↦ ...)`.
- `pure_formula`: synthesizes `PureFormula (fun T ρ ↦ ...)`.
- `uform_auto`: synthesizes `TreePoset.Uniform (fun V _ ρ ↦ ...)` and
  `CaptureFormula.Term (fun V _ ρ ↦ ...)`.
- `zf_sentence`: synthesizes closed `ZFFormula.IsSentence` existence proofs
  via `uniform_toSentence` or `pureFormula_toSentence` and `closeAll`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Elab Tactic Meta

/-! ### Shared `MetaM` helpers -/

/-- Run `t` focused solely on the current main goal, preserving all sibling goals. -/
private def onMainGoal (t : TacticM Unit) : TacticM Unit := do
  let gs ← getGoals
  let g :: rest := gs | return
  setGoals [g]
  t
  setGoals ((← getGoals) ++ rest)

/-- Run `t` silently; return `true` iff it succeeded without throwing or logging errors. -/
private def tryTactic (t : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  let prevMsgs ← Core.getMessageLog
  Core.setMessageLog {}
  try
    t
    let msgs ← Core.getMessageLog
    if msgs.hasErrors then
      Core.setMessageLog prevMsgs
      restoreState s
      return false
    Core.setMessageLog (prevMsgs ++ msgs)
    return true
  catch _ =>
    Core.setMessageLog prevMsgs
    restoreState s
    return false

/-- Try a list of tactics in order, returning `true` on the first success. -/
private def firstOk (ts : List (TacticM Unit)) : TacticM Bool := do
  for t in ts do
    if ← tryTactic t then
      return true
  return false

/-- Unfold/beta-reduce the main goal target without unfolding heavy defs. -/
private def simplifyHead : TacticM Unit := do
  let _ ← tryTactic (evalTactic (← `(tactic| beta_reduce)))
  let _ ← tryTactic (evalTactic (← `(tactic| dsimp only [Function.comp_def,
    envCons_zero, envCons_succ])))

/-- Get the current main goal target type after `whnfR` and beta reduction. -/
private def mainTarget : TacticM Expr := do
  let g ← getMainGoal
  let ty ← instantiateMVars (← g.getType)
  return ty.headBeta

/-- Check whether `e` is a `Uniform` goal. -/
private def isUniformGoal (ty : Expr) : Bool :=
  ty.getAppFn.constName? == some `TopologyByExample.Forcing.TreePoset.Uniform

/-- Check whether `e` is a `CaptureFormula.Term` goal. -/
private def isTermGoal (ty : Expr) : Bool :=
  ty.getAppFn.constName? == some `TopologyByExample.Forcing.CaptureFormula.Term

/-- Check whether `e` is a `PureDelta0` goal. -/
private def isPureDelta0Goal (ty : Expr) : Bool :=
  ty.getAppFn.constName? == some `TopologyByExample.Forcing.PureDelta0

/-- Check whether `e` is a `PureFormula` goal. -/
private def isPureFormulaGoal (ty : Expr) : Bool :=
  ty.getAppFn.constName? == some `TopologyByExample.Forcing.PureFormula

/-- Extract the body `P` of `PureDelta0 (fun ρ ↦ P)` or `Uniform (fun V _ ρ ↦ P)`. -/
private def extractLambdaBody (ty : Expr) (skip : Nat) : MetaM (Option Expr) := do
  let some arg := ty.getAppArgs.back? | return none
  let mut e := arg
  for _ in [:skip] do
    match e with
    | .lam _ _ b _ => e := b
    | _ =>
      let e' ← whnfR e
      match e' with
      | .lam _ _ b _ => e := b
      | _ => return none
  return some e

/-- Build a syntax identifier for a constant name, avoiding hygiene surprises. -/
private def mkCIdent (n : Name) : TSyntax `term :=
  mkIdentFrom (Syntax.missing) n

/-- Check if a constant's type ends in a given head name (after forall binders). -/
private def hasTargetHead (n : Name) (head : Name) : MetaM Bool := do
  let some ci := (← getEnv).find? n | return false
  forallTelescopeReducing ci.type fun _ body ↦ do
    return body.getAppFn.constName? == some head

/-- Inspect a candidate term's return head and number of explicit arguments (without
modifying elaboration state or logging errors). -/
private def inspectCandidate (c : TSyntax `term) : TacticM (Option (Name × Nat)) := do
  let s ← saveState
  let prevMsgs ← Core.getMessageLog
  Core.setMessageLog {}
  try
    let ty ← withAssignableSyntheticOpaque do
      let e ← Term.elabTerm c none
      inferType e
    let info ← forallTelescopeReducing ty fun xs body ↦ do
      let mut explicitCount := 0
      for x in xs do
        if (← x.fvarId!.getDecl).binderInfo.isExplicit then
          explicitCount := explicitCount + 1
      return body.getAppFn.constName?.map (·, explicitCount)
    Core.setMessageLog prevMsgs
    restoreState s
    return info
  catch _ =>
    Core.setMessageLog prevMsgs
    restoreState s
    return none

/-- Check whether a candidate's return head matches `head`, and try applying it cleanly. -/
private def tryApplyUniformCandidate (c : TSyntax `term) (solveSub : TacticM Unit) :
    TacticM Bool := do
  if let some (head, _) ← inspectCandidate c then
    if head != `TopologyByExample.Forcing.TreePoset.Uniform then
      return false
  let arities : List (TSyntax `term → TacticM Unit) := [
    fun c ↦ do evalTactic (← `(tactic| with_reducible exact $c)),
    fun c ↦ do evalTactic (← `(tactic| with_reducible refine $c)),
    fun c ↦ do
      evalTactic (← `(tactic| with_reducible apply CaptureFormula.app₁ $c))
      solveSub,
    fun c ↦ do
      evalTactic (← `(tactic| with_reducible apply CaptureFormula.app₂ $c))
      solveSub,
    fun c ↦ do
      evalTactic (← `(tactic| with_reducible apply CaptureFormula.app₃ $c))
      solveSub,
    fun c ↦ do
      evalTactic (← `(tactic| with_reducible apply app₄ $c))
      solveSub,
    fun c ↦ do
      evalTactic (← `(tactic| with_reducible apply app₅ $c))
      solveSub,
    fun c ↦ do
      evalTactic (← `(tactic| with_reducible apply app₆ $c))
      solveSub,
    fun c ↦ do
      evalTactic (← `(tactic| with_reducible apply $c))
      solveSub
  ]
  firstOk (arities.map (· c))

/-- Try applying a `Term` lemma using its inspected explicit arity (avoiding bogus
`refine` probes on mismatched arities or non-`Term` lemmas). -/
private def tryApplyTermCandidate (c : TSyntax `term) (solveSub : TacticM Unit) :
    TacticM Bool := do
  let some (head, arity) ← inspectCandidate c | return false
  if head != `TopologyByExample.Forcing.CaptureFormula.Term then
    return false
  let attempts : List (TacticM Unit) :=
    match arity with
    | 0 => [do evalTactic (← `(tactic| with_reducible exact $c))]
    | 1 => [do
        evalTactic (← `(tactic| with_reducible refine $c ?_))
        solveSub]
    | 2 => [do
        evalTactic (← `(tactic| with_reducible refine $c ?_ ?_))
        solveSub]
    | 3 => [do
        evalTactic (← `(tactic| with_reducible refine $c ?_ ?_ ?_))
        solveSub]
    | _ => [do
        evalTactic (← `(tactic| with_reducible apply $c))
        solveSub]
  firstOk attempts

/-- Collect registered `@[zf_formula]` names matching a target head (e.g., `Uniform`). -/
private def registeredFormulas (head : Name) : MetaM (Array Name) := do
  let env ← getEnv
  let mut out := #[]
  for n in getZFFormulas env do
    if ← hasTargetHead n head then
      out := out.push n
  return out

/-- Collect registered `@[zf_term]` names matching `CaptureFormula.Term`. -/
private def registeredTerms : MetaM (Array Name) := do
  let env ← getEnv
  let mut out := #[]
  for n in getZFTerms env do
    if ← hasTargetHead n `TopologyByExample.Forcing.CaptureFormula.Term then
      out := out.push n
  return out

/-! ### `uform_auto` (`MetaM` engine for `Uniform` and `CaptureFormula.Term`) -/

/-- Replace free variable occurrences of `ρ i` by `ρ (i + shift)` and each bound
variable in `bvars` (ordered innermost-first: `bvars[0] ↦ ρ 0, bvars[1] ↦ ρ 1, ...`)
inside `e`, producing a clean `MetaM` expression over `newρ`. -/
private partial def abstractEnv (e : Expr) (oldρ newρ : Expr) (bvars : Array Expr) :
    MetaM Expr := do
  -- Match `oldρ n` for concrete numeral `n`
  if e.isApp then
    let fn := e.getAppFn
    let args := e.getAppArgs
    if fn == oldρ && args.size == 1 then
      let n ← whnf (← instantiateMVars args[0]!)
      if let some k := n.rawNatLit? then
        return mkApp newρ (mkNatLit (k + bvars.size))
      let nExpr := mkApp2 (mkConst ``HAdd.hAdd [0, 0, 0]) n (mkNatLit bvars.size)
      return mkApp newρ nExpr
  -- Match any bound variable `x`
  for i in [:bvars.size] do
    if e == bvars[i]! then
      return mkApp newρ (mkNatLit i)
  match e with
  | .app f a =>
    return .app (← abstractEnv f oldρ newρ bvars) (← abstractEnv a oldρ newρ bvars)
  | .lam n d b bi =>
    let d' ← abstractEnv d oldρ newρ bvars
    let b' ← abstractEnv b oldρ newρ bvars
    return .lam n d' b' bi
  | .forallE n d b bi =>
    let d' ← abstractEnv d oldρ newρ bvars
    let b' ← abstractEnv b oldρ newρ bvars
    return .forallE n d' b' bi
  | .letE n t v b nd =>
    let t' ← abstractEnv t oldρ newρ bvars
    let v' ← abstractEnv v oldρ newρ bvars
    let b' ← abstractEnv b oldρ newρ bvars
    return .letE n t' v' b' nd
  | _ => return e

/-- Extract a concrete `Nat` literal from `e` (if any). -/
private def getNatLit? (e : Expr) : MetaM (Option Nat) := do
  let e ← whnf e
  if let some n := e.rawNatLit? then
    return some n
  return none

/-- Try applying a 1-binder quantifier (`PureDelta0.bex/ball`, `PureFormula.ex/all/bex/ball`)
using deterministic `MetaM` De Bruijn index shifting. -/
private def tryQuant1 (headConst : Name) (bounded : Bool) (isForall : Bool)
    (hasT : Bool) (solveBody : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let ty ← instantiateMVars (← g.getType)
    let some fn := ty.getAppArgs.back? | throwError "no body"
    let fn ← whnfR fn
    let uLevel := ty.getAppFn.constLevels!
    let buildFor (tFVar? : Option Expr) (ρLam : Name × Expr × Expr × BinderInfo) :
        MetaM (Option (Expr × MVarId)) := do
      let (rn, rd, rb, rbi) := ρLam
      withLocalDecl rn rbi rd fun oldρ ↦ do
        let body := rb.instantiate1 oldρ
        let res? : Option (Nat × Expr) ←
          if isForall then
            let .forallE xn xd xb xbi := body | pure none
            withLocalDecl xn xbi xd fun x ↦ do
              let xb := xb.instantiate1 x
              let .forallE _ hMem inner _ := xb | pure none
              if bounded then
                if !hMem.isAppOfArity ``Membership.mem 5 then pure none
                else
                  let setArg := hMem.getAppArgs[3]!
                  if !(setArg.isApp && setArg.getAppFn == oldρ && setArg.getAppArgs.size == 1) then
                    pure none
                  else
                    match ← getNatLit? setArg.getAppArgs[0]! with
                    | none => pure none
                    | some k =>
                      let inner' ← abstractEnv inner oldρ oldρ #[x]
                      pure (some (k, inner'))
              else
                let inner' ← abstractEnv inner oldρ oldρ #[x]
                pure (some (0, inner'))
          else
            if !body.isAppOfArity ``Exists 2 then pure none
            else
              let pred := body.getAppArgs[1]!
              let .lam xn xd xb xbi := pred | pure none
              withLocalDecl xn xbi xd fun x ↦ do
                let xb := xb.instantiate1 x
                if !xb.isAppOfArity ``And 2 then pure none
                else
                  let hMem := xb.getAppArgs[0]!
                  let inner := xb.getAppArgs[1]!
                  if bounded then
                    if !hMem.isAppOfArity ``Membership.mem 5 then pure none
                    else
                      let setArg := hMem.getAppArgs[3]!
                      if !(setArg.isApp && setArg.getAppFn == oldρ &&
                          setArg.getAppArgs.size == 1) then pure none
                      else
                        match ← getNatLit? setArg.getAppArgs[0]! with
                        | none => pure none
                        | some k =>
                          let inner' ← abstractEnv inner oldρ oldρ #[x]
                          pure (some (k, inner'))
                  else
                    let inner' ← abstractEnv inner oldρ oldρ #[x]
                    pure (some (0, inner'))
        let some (k, inner') := res? | return none
        let fvars := match tFVar? with | some t => #[t, oldρ] | none => #[oldρ]
        let pExpr ← mkLambdaFVars fvars inner'
        let subTy := mkApp (mkConst (if hasT then ``PureFormula else ``PureDelta0) uLevel) pExpr
        let hSub ← mkFreshExprMVar subTy
        let proof := if bounded then
            mkApp3 (mkConst headConst uLevel) (mkNatLit k) pExpr hSub
          else
            mkApp2 (mkConst headConst uLevel) pExpr hSub
        return some (proof, hSub.mvarId!)
    let built ←
      if hasT then
        let .lam tn td tb tbi := fn | throwError "no T lam"
        withLocalDecl tn tbi td fun tFVar ↦ do
          let tb ← whnfR (tb.instantiate1 tFVar)
          let .lam rn rd rb rbi := tb | return none
          buildFor (some tFVar) (rn, rd, rb, rbi)
      else
        let .lam rn rd rb rbi := fn | throwError "no ρ lam"
        buildFor none (rn, rd, rb, rbi)
    let some (proof, subMv) := built | throwError "not a matching quantifier"
    let rest := (← getGoals).filter (· != g)
    let subGs ← g.apply proof
    setGoals (subMv :: (subGs ++ rest))
    solveBody
    return true
  catch _ =>
    restoreState s
    return false

/-- Try applying a 2-variable pair quantifier (`d0_ball_pair`/`d0_bex_pair`/`pf_ball_pair`/
`pf_bex_pair`) using deterministic `MetaM` De Bruijn index shifting (`y ↦ ρ 0, x ↦ ρ 1`). -/
private def tryPairQuant (headConst : Name) (isForall : Bool) (hasT : Bool)
    (solveBody : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let ty ← instantiateMVars (← g.getType)
    let some fn := ty.getAppArgs.back? | throwError "no body"
    let fn ← whnfR fn
    let uLevel := ty.getAppFn.constLevels!
    let buildFor (tFVar? : Option Expr) (ρLam : Name × Expr × Expr × BinderInfo) :
        MetaM (Option (Expr × MVarId)) := do
      let (rn, rd, rb, rbi) := ρLam
      withLocalDecl rn rbi rd fun oldρ ↦ do
        let body := rb.instantiate1 oldρ
        if !isForall then return none
        let .forallE xn xd xb xbi := body | return none
        withLocalDecl xn xbi xd fun x ↦ do
          let xb := xb.instantiate1 x
          let .forallE yn yd yb ybi := xb | return none
          withLocalDecl yn ybi yd fun y ↦ do
            let yb := yb.instantiate1 y
            let .forallE _ hMem inner _ := yb | return none
            if !hMem.isAppOfArity ``Membership.mem 5 then return none
            let setArg := hMem.getAppArgs[3]!
            if !(setArg.isApp && setArg.getAppFn == oldρ && setArg.getAppArgs.size == 1) then
              return none
            let some k ← getNatLit? setArg.getAppArgs[0]! | return none
            let inner' ← abstractEnv inner oldρ oldρ #[y, x]
            let fvars := match tFVar? with | some t => #[t, oldρ] | none => #[oldρ]
            let pBody ← mkLambdaFVars fvars inner'
            let subTy := mkApp (mkConst (if hasT then ``PureFormula else ``PureDelta0) uLevel) pBody
            let hSub ← mkFreshExprMVar subTy
            let app := mkApp3 (mkConst headConst uLevel) (mkNatLit k) pBody hSub
            return some (app, hSub.mvarId!)
    let built ←
      if hasT then
        let .lam tn td tb tbi := fn | throwError "no T lam"
        withLocalDecl tn tbi td fun tFVar ↦ do
          let tb ← whnfR (tb.instantiate1 tFVar)
          let .lam rn rd rb rbi := tb | return none
          buildFor (some tFVar) (rn, rd, rb, rbi)
      else
        let .lam rn rd rb rbi := fn | throwError "no ρ lam"
        buildFor none (rn, rd, rb, rbi)
    let some (app, subMv) := built | throwError "not a pair quantifier"
    let rest := (← getGoals).filter (· != g)
    let goals ← g.apply app
    setGoals (subMv :: (goals ++ rest))
    solveBody
    return true
  catch _ =>
    restoreState s
    return false

/-- Recursively synthesize `PureDelta0` goals (top-level entry using `@[zf_formula]`). -/
partial def solveD0 (fuel : Nat) (extras : Array (TSyntax `term))
    (regD0 : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "pure_delta0: recursion depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    simplifyHead
    let ty ← mainTarget
    let recur := solveD0 (fuel - 1) extras regD0
    if isPureDelta0Goal ty then
      let ok ← firstOk [
        do evalTactic (← `(tactic| with_reducible exact d0_true)),
        do evalTactic (← `(tactic| with_reducible exact d0_false)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.mem _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.eq _ _)),
        do evalTactic (← `(tactic| with_reducible exact (PureDelta0.eq _ _).not)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.subset _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isEmpty _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isOmega _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isNat _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isPair _ _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isUPair _ _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isSucc _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isUnion _ _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isSUnion _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isInsert _ _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isOrdinal _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isLimitOrdinal _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.isFunc _ _ _)),
        do evalTactic (← `(tactic| with_reducible exact PureDelta0.pair_mem _ _ _)),
        do
          evalTactic (← `(tactic| with_reducible refine PureDelta0.not ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureDelta0.and ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureDelta0.or ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureDelta0.imp ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureDelta0.iff ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine d0_bex_pair _ ?_))
          recur,
        do
          unless ← tryPairQuant ``d0_ball_pair true false recur do throwError "not d0_ball_pair",
        do
          evalTactic (← `(tactic| with_reducible refine d0_ball_pair _ ?_))
          recur,
        do
          unless ← tryQuant1 ``PureDelta0.bex true false false recur do throwError "not d0 bex",
        do
          unless ← tryQuant1 ``PureDelta0.ball true true false recur do throwError "not d0 ball",
        do
          evalTactic (← `(tactic| with_reducible refine PureDelta0.bex _ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureDelta0.ball _ ?_))
          recur,
        do
          for e in extras do
            if ← tryTactic (evalTactic (← `(tactic| with_reducible exact $e))) then return
            if ← tryTactic (do
              evalTactic (← `(tactic| with_reducible apply $e))
              recur) then return
          throwError "no extra d0 matched",
        do
          for r in regD0 do
            if ← tryTactic (evalTactic (← `(tactic| with_reducible exact $r))) then return
            if ← tryTactic (do
              evalTactic (← `(tactic| with_reducible apply $r))
              recur) then return
          throwError "no registered d0 matched"
      ]
      unless ok do
        throwError "pure_delta0: could not synthesize PureDelta0 for goal:\n{ty}"
    else
      throwError "pure_delta0: unexpected goal:\n{ty}"

/-- Recursively synthesize `TreePoset.Uniform` and `CaptureFormula.Term` goals. -/
partial def solveUForm (fuel : Nat) (extras : Array (TSyntax `term))
    (regForm : Array (TSyntax `term)) (regTerm : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then
    throwError "uform_auto: recursion depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    let cur ← getGoals
    if cur.isEmpty then return
    simplifyHead
    let ty ← mainTarget
    let recur := solveUForm (fuel - 1) extras regForm regTerm
    if isTermGoal ty then
      let ok ← firstOk [
        do evalTactic (← `(tactic| with_reducible exact CaptureFormula.Term.var _)),
        do evalTactic (← `(tactic| with_reducible exact CaptureFormula.Term.empty)),
        do evalTactic (← `(tactic| with_reducible exact CaptureFormula.Term.omega)),
        do evalTactic (← `(tactic| with_reducible exact CaptureFormula.Term.aleph1)),
        do evalTactic (← `(tactic| with_reducible exact term_aleph2)),
        do evalTactic (← `(tactic| with_reducible exact term_zfNat _)),
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.Term.pair ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.Term.insert ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.Term.unions ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_singleton ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_upair ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_union ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_inter ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_sdiff ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_prod ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_dom ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_ran ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_restrict ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_apply ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_powersetIn ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_funsIn ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine term_cardSuccIn ?_))
          recur,
        -- Try user-supplied extras, then registered `@[zf_term]` lemmas
        do
          for e in extras do
            if ← tryApplyTermCandidate e recur then return
          throwError "no extra term matched",
        do
          for r in regTerm do
            if ← tryApplyTermCandidate r recur then return
          throwError "no registered term matched",
        -- Automatic `.shift` fallback for shifted term expressions
        do
          evalTactic (← `(tactic| with_reducible apply CaptureFormula.Term.shift))
          recur
      ]
      unless ok do
        throwError "uform_auto: could not synthesize Term for goal:\n{ty}"
    else if isUniformGoal ty then
      let bodyOpt ← extractLambdaBody ty 3
      let ok ← firstOk [
        -- Nullary constants
        do evalTactic (← `(tactic| with_reducible exact u_true)),
        do evalTactic (← `(tactic| with_reducible exact u_false)),
        -- Structural connectives guided by head of body
        do
          let some body := bodyOpt | throwError "no body"
          match body.getAppFn.constName? with
          | some ``Not =>
            evalTactic (← `(tactic| with_reducible refine TreePoset.Uniform.not ?_))
            recur
          | some ``Ne =>
            let stx ← `(tactic|
              with_reducible refine TreePoset.Uniform.not (CaptureFormula.eq ?_ ?_))
            evalTactic stx
            recur
          | some ``And =>
            evalTactic (← `(tactic| with_reducible refine TreePoset.Uniform.and ?_ ?_))
            recur
          | some ``Or =>
            evalTactic (← `(tactic| with_reducible refine TreePoset.Uniform.or ?_ ?_))
            recur
          | some ``Iff =>
            evalTactic (← `(tactic| with_reducible refine TreePoset.Uniform.iff ?_ ?_))
            recur
          | _ =>
            if body.isArrow then
              evalTactic (← `(tactic| with_reducible refine CaptureFormula.imp ?_ ?_))
              recur
            else
              throwError "not connective",
        -- Atomic set relations
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.mem ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.eq ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.sub ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.func ?_ ?_ ?_))
          recur,
        -- Pair quantifiers
        do
          evalTactic (← `(tactic| with_reducible refine u_bex_pair ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine u_ball_pair ?_ ?_))
          recur,
        -- Bounded and unbounded quantifiers
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.bex ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.ball ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.ex ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine CaptureFormula.all ?_))
          recur,
        -- User-supplied extras
        do
          for e in extras do
            if ← tryApplyUniformCandidate e recur then return
          throwError "no extra formula matched",
        -- Registered `@[zf_formula]` lemmas
        do
          for r in regForm do
            if ← tryApplyUniformCandidate r recur then return
          throwError "no registered formula matched",
        -- Lift `PureDelta0` leaf if available
        do
          onMainGoal do
            evalTactic (← `(tactic| with_reducible refine pureDelta0_toUniform ?_))
            solveD0 (fuel - 1) extras #[]
      ]
      unless ok do
        throwError "uform_auto: could not synthesize Uniform for goal:\n{ty}"
    else
      -- Try extras directly on auxiliary goals if any
      let ok ← firstOk [
        do
          for e in extras do
            if ← tryTactic (evalTactic (← `(tactic| exact $e))) then return
          throwError "no extra matched"
      ]
      unless ok do
        throwError "uform_auto: unexpected goal:\n{ty}"

/-- Recursively synthesize `PureFormula` goals. -/
partial def solvePF (fuel : Nat) (extras : Array (TSyntax `term))
    (regPF : Array (TSyntax `term)) (regD0 : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "pure_formula: recursion depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    simplifyHead
    let ty ← mainTarget
    let recur := solvePF (fuel - 1) extras regPF regD0
    if isPureDelta0Goal ty then
      solveD0 (fuel - 1) extras regD0
    else if isPureFormulaGoal ty then
      let ok ← firstOk [
        do evalTactic (← `(tactic| with_reducible exact pf_true)),
        do evalTactic (← `(tactic| with_reducible exact pf_false)),
        -- Structural connectives
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.not ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.and ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.or ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.imp ?_ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.iff ?_ ?_))
          recur,
        -- Pair quantifiers
        do
          evalTactic (← `(tactic| with_reducible refine pf_bex_pair _ ?_))
          recur,
        do
          unless ← tryPairQuant ``pf_ball_pair true true recur do throwError "not pf_ball_pair",
        do
          evalTactic (← `(tactic| with_reducible refine pf_ball_pair _ ?_))
          recur,
        -- Bounded and unbounded quantifiers (deterministic MetaM De Bruijn abstraction)
        do
          unless ← tryQuant1 ``PureFormula.bex true false true recur do throwError "not pf bex",
        do
          unless ← tryQuant1 ``PureFormula.ball true true true recur do throwError "not pf ball",
        do
          unless ← tryQuant1 ``PureFormula.ex false false true recur do throwError "not pf ex",
        do
          unless ← tryQuant1 ``PureFormula.all false true true recur do throwError "not pf all",
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.bex _ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.ball _ ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.ex ?_))
          recur,
        do
          evalTactic (← `(tactic| with_reducible refine PureFormula.all ?_))
          recur,
        -- Extras
        do
          for e in extras do
            if ← tryTactic (evalTactic (← `(tactic| with_reducible exact $e))) then return
            if ← tryTactic (do
              evalTactic (← `(tactic| with_reducible apply $e))
              recur) then return
          throwError "no extra pf matched",
        -- Registered `@[zf_formula]` lemmas targeting `PureFormula`
        do
          for r in regPF do
            if ← tryTactic (evalTactic (← `(tactic| with_reducible exact $r))) then return
            if ← tryTactic (do
              evalTactic (← `(tactic| with_reducible apply $r))
              recur) then return
          throwError "no registered pf matched",
        -- Lift any `PureDelta0` leaf (including registered `@[zf_formula]` `PureDelta0` lemmas!)
        do
          onMainGoal do
            evalTactic (← `(tactic| with_reducible refine PureDelta0.toPureFormula ?_))
            solveD0 (fuel - 1) extras regD0
      ]
      unless ok do
        throwError "pure_formula: could not synthesize PureFormula for goal:\n{ty}"
    else
      throwError "pure_formula: unexpected goal:\n{ty}"

/-! ### Tactic syntax and entry points -/

/-- Synthesize a `PureDelta0` proof using structural rules and `@[zf_formula]`. -/
syntax (name := pureDelta0Tac) "pure_delta0" ("[" term,* "]")? : tactic

/-- Synthesize a `PureFormula` proof using structural rules and `@[zf_formula]`. -/
syntax (name := pureFormulaTac) "pure_formula" ("[" term,* "]")? : tactic

/-- Synthesize a `TreePoset.Uniform` or `CaptureFormula.Term` proof using
structural rules, automatic `.shift`, arbitrary arity `app₁..app₆`, and
`@[zf_formula]` / `@[zf_term]`. -/
syntax (name := uformAutoTac) "uform_auto" ("[" term,* "]")? : tactic

/-- Synthesize a closed `ZFFormula.IsSentence` existence proof via
`uniform_toSentence` or `pureFormula_toSentence` and `closeAll`. -/
syntax (name := zfSentenceTac) "zf_sentence" ("[" term,* "]")? : tactic

/-- Elaborator for `pure_delta0`. -/
@[tactic pureDelta0Tac]
def evalPureDelta0 : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| pure_delta0) => #[]
    | `(tactic| pure_delta0 [$xs,*]) => xs.getElems
    | _ => #[]
  let regD0 := (← registeredFormulas `TopologyByExample.Forcing.PureDelta0).map mkCIdent
  solveD0 64 extras regD0

/-- Elaborator for `pure_formula`. -/
@[tactic pureFormulaTac]
def evalPureFormula : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| pure_formula) => #[]
    | `(tactic| pure_formula [$xs,*]) => xs.getElems
    | _ => #[]
  let regPF := (← registeredFormulas `TopologyByExample.Forcing.PureFormula).map mkCIdent
  let regD0 := (← registeredFormulas `TopologyByExample.Forcing.PureDelta0).map mkCIdent
  solvePF 64 extras regPF regD0

/-- Elaborator for `uform_auto`. -/
@[tactic uformAutoTac]
def evalUFormAuto : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| uform_auto) => #[]
    | `(tactic| uform_auto [$xs,*]) => xs.getElems
    | _ => #[]
  let regForm := (← registeredFormulas `TopologyByExample.Forcing.TreePoset.Uniform).map mkCIdent
  let regTerm := (← registeredTerms).map mkCIdent
  solveUForm 64 extras regForm regTerm

/-- Elaborator for `zf_sentence`. -/
@[tactic zfSentenceTac]
def evalZFSentence : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| zf_sentence) => #[]
    | `(tactic| zf_sentence [$xs,*]) => xs.getElems
    | _ => #[]
  let ok ← firstOk [
    do
      evalTactic (← `(tactic| refine uniform_toSentence ?_))
      let regForm :=
        (← registeredFormulas `TopologyByExample.Forcing.TreePoset.Uniform).map mkCIdent
      let regTerm := (← registeredTerms).map mkCIdent
      solveUForm 64 extras regForm regTerm,
    do
      evalTactic (← `(tactic| refine pureFormula_toSentence ?_))
      let regPF := (← registeredFormulas `TopologyByExample.Forcing.PureFormula).map mkCIdent
      let regD0 := (← registeredFormulas `TopologyByExample.Forcing.PureDelta0).map mkCIdent
      solvePF 64 extras regPF regD0
  ]
  unless ok do
    throwError "zf_sentence: goal did not match uniform_toSentence or pureFormula_toSentence"

end TopologyByExample.Forcing.FormulaMeta
