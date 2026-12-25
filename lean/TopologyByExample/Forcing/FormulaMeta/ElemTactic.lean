/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tools.HThetaFormula
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public meta import Lean.Elab.Tactic
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Automated `MetaM` tactics for `D0F`, `DefinablePred`, `HThetaFormula`, and `N ≺ H(θ)`

Provides five Lean 4 `MetaM` tactics following `FormulaMeta/Tactic.lean`'s
architecture (including `Core.getMessageLog` / `Core.setMessageLog` isolation
for Lean 4.28's module system, structural-connective-first ordering, O(1)
head-symbol dispatch, and direct `MetaM` proof construction with zero
exponential `Term.exprToSyntax` delaboration):

- `d0f_auto`: closes `∃ φ : D0F, ∀ ρ, φ.eval ρ ↔ P ρ` via `PureDelta0.toD0F`
  and `pure_delta0` (or direct `D0F` recursion).
- `zfdef_auto`: closes `DefinablePred`, `Definable1..3`, and `DefTerm` goals
  with arbitrary arities, `apply`, `pair`, `insert`, `singleton`, `union`,
  `inter`, `sdiff`, `sUnion`, `dom`, `ran`, `restrict`, `prod`, `check`,
  `normElemFn`, `D0F.Forces`, `ForcesMem`, `ForcesEq`, `P.Le`, `P.Compat`,
  `envCons`, constants in `M`, `@[zf_formula]`/`@[zf_term]`, and optional
  `[h₁, h₂, ...]`.
- `htheta_auto`: closes `HThetaFormula M θ` and `HThetaTerm M θ` goals
  (including `D0F.Forces`, `ForcesMem`, `ForcesEq`, `ForcesD0Rel`,
  `ForcesMemRel`, `ForcesEqRel`, `P.Le`, `P.Compat`, `apply`, `check`,
  `normElemFn`, etc.).
- `elem_sep_mem`: automatically extracts free `∈ N` parameters into
  `l : List ZFSet`, discharges `∀ x ∈ l, x ∈ N`, synthesizes `HThetaFormula`
  and `Definable1`, and closes `ZFSet.sep P A ∈ N`.
- `elem_witness`: automatically extracts free `∈ N` parameters into
  `l : List ZFSet`, discharges `∀ x ∈ l, x ∈ N`, synthesizes `HThetaFormula`,
  and reduces `∃ x ∈ N, Q x` to `∃ x ∈ H(θ)^M, Q x` (or closes it with
  an optional witness term).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Elab Tactic Meta

/-! ### Shared `MetaM` utilities -/

/-- Run `t` silently; return `true` iff it succeeded without throwing or logging errors. -/
private def elemTry (t : TacticM Unit) : TacticM Bool := do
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

/-- Try tactics in order, returning `true` on the first success. -/
private def elemFirst (ts : List (TacticM Unit)) : TacticM Bool := do
  for t in ts do
    if ← elemTry t then return true
  return false

/-- Main goal target after instantiating metavariables, stripping `mdata`, and beta-reducing. -/
private def elemTarget : TacticM Expr := do
  let g ← getMainGoal
  return (← instantiateMVars (← g.getType)).consumeMData.headBeta

/-- Focus `t` on the current main goal, preserving sibling goals. -/
private def elemOnMain (t : TacticM Unit) : TacticM Unit := do
  let gs ← getGoals
  let g :: rest := gs | return
  setGoals [g]
  t
  setGoals ((← getGoals) ++ rest)

/-- Run `t` on the current main goal, then run `solveSub` independently on each
newly spawned subgoal without touching sibling goals. -/
private def refineAndSolve (t : TacticM Unit) (solveSub : TacticM Unit) : TacticM Unit := do
  let gs ← getGoals
  let g :: rest := gs | throwError "no goals"
  setGoals [g]
  t
  let newGs ← getGoals
  for ng in newGs do
    setGoals [ng]
    solveSub
    let leftover ← getGoals
    unless leftover.isEmpty do
      throwError "refineAndSolve: subgoal not closed"
  setGoals rest

/-- Run `t` on the current main goal, then run `solvers[i]` on each spawned subgoal
(or `solvers.back!` for remaining subgoals). -/
private def refineAndSolveEach (t : TacticM Unit) (solvers : List (TacticM Unit)) :
    TacticM Unit := do
  let gs ← getGoals
  let g :: rest := gs | throwError "no goals"
  setGoals [g]
  t
  let newGs ← getGoals
  let mut idx := 0
  for ng in newGs do
    setGoals [ng]
    let solver := solvers.getD idx (solvers.getLast!)
    solver
    let leftover ← getGoals
    unless leftover.isEmpty do
      throwError "refineAndSolveEach: subgoal {idx} not closed"
    idx := idx + 1
  setGoals rest

/-- Build a clean identifier for a constant name. -/
private def elemCIdent (n : Name) : TSyntax `term :=
  mkIdentFrom Syntax.missing n

/-- Return `true` if `e` contains a beta-redex `(fun x ↦ b) a`. -/
private def elemHasBetaRedex (e : Expr) : Bool :=
  (e.find? fun s ↦ match s with | .app (.lam ..) _ => true | _ => false).isSome

/-- Return `true` if `e` contains `Definable1..3`, `Function.comp`, `envCons`, or `envFromList`. -/
private def elemHasSimpHead (e : Expr) : Bool :=
  (e.find? fun s ↦ match s.constName? with
    | some `TopologyByExample.Forcing.Definable1
    | some `TopologyByExample.Forcing.Definable2
    | some `TopologyByExample.Forcing.Definable3
    | some ``Function.comp
    | some ``TopologyByExample.Forcing.envCons
    | some `TopologyByExample.Forcing.Tools.envFromList => true
    | _ => false).isSome

/-- Light head simplification for `Definable1..3`, `envCons`, `envFromList`, and `comp`
(only runs `beta_reduce` / `dsimp` when a redex is actually present). -/
private def elemSimpHead : TacticM Unit := do
  let g ← getMainGoal
  let ty ← instantiateMVars (← g.getType)
  if elemHasBetaRedex ty then
    let _ ← elemTry (evalTactic (← `(tactic| beta_reduce)))
    let ty' ← instantiateMVars (← (← getMainGoal).getType)
    if elemHasSimpHead ty' then
      let _ ← elemTry (evalTactic (← `(tactic| dsimp only [
        Forcing.Definable1, Forcing.Definable2, Forcing.Definable3,
        Function.comp_def, envCons_zero, envCons_succ,
        Tools.envFromList_cons, Tools.envFromList_nil])))
  else if elemHasSimpHead ty then
    let _ ← elemTry (evalTactic (← `(tactic| dsimp only [
      Forcing.Definable1, Forcing.Definable2, Forcing.Definable3,
      Function.comp_def, envCons_zero, envCons_succ,
      Tools.envFromList_cons, Tools.envFromList_nil])))

/-- Extract `(ρFVar, body)` metadata for a 1-env predicate/term goal without heavy `whnf`. -/
private def peekUnaryBody? (ty : Expr) : MetaM (Option (Expr × Bool)) := do
  let some arg := ty.getAppArgs.back? | return none
  let arg ← whnfR arg
  let .lam rn rd rb rbi := arg | return none
  withLocalDecl rn rbi rd fun ρFv ↦ do
    let body := (rb.instantiate1 ρFv).headBeta
    let isVar := body.isApp && body.getAppFn == ρFv && body.getAppArgs.size == 1
    return some (body, isVar)

/-- Extract the body head constant name of `F (fun ρ ↦ body)` without instantiating fvars. -/
private def peekUnaryBodyHead? (ty : Expr) : MetaM (Option Name) := do
  let some arg := ty.consumeMData.getAppArgs.back? | return none
  let arg := arg.consumeMData.headBeta
  match arg with
  | .lam _ _ b _ => return b.consumeMData.headBeta.getAppFn.constName?
  | _ =>
    let arg' := (← whnfR arg).consumeMData
    match arg' with
    | .lam _ _ b _ => return b.consumeMData.headBeta.getAppFn.constName?
    | _ => return none

/-- True when `e` is a non-dependent arrow `A → B` (safe even with outer loose bvars). -/
private def elemIsArrowSafe (e : Expr) : Bool :=
  match e with
  | .forallE _ _ b _ => !b.hasLooseBVar 0
  | _ => false

/-- Extract the body `Expr` (under `bvars` none) and check `elemIsArrowSafe`/`isForall` safely. -/
private def peekUnaryBodyExpr? (ty : Expr) : MetaM (Option Expr) := do
  let some arg := ty.consumeMData.getAppArgs.back? | return none
  let arg := arg.consumeMData.headBeta
  match arg with
  | .lam _ _ b _ => return some b.consumeMData.headBeta
  | _ =>
    let arg' := (← whnfR arg).consumeMData
    match arg' with
    | .lam _ _ b _ => return some b.consumeMData.headBeta
    | _ => return none

/-- Check whether `ty` is `F (fun ρ ↦ ρ n)` for some `n`. -/
private def isUnaryEnvVar (ty : Expr) : MetaM Bool := do
  let some arg := ty.getAppArgs.back? | return false
  let arg ← whnfR arg
  let .lam rn rd rb rbi := arg | return false
  withLocalDecl rn rbi rd fun ρFv ↦ do
    let body := (rb.instantiate1 ρFv).headBeta
    return body.isApp && body.getAppFn == ρFv && body.getAppArgs.size == 1

/-- Check if `e` has type `ZFSet.{u}` (skipping expressions with loose bvars). -/
private def isZFSetExpr (e : Expr) : MetaM Bool := do
  if e.hasLooseBVars then return false
  try
    let ty ← whnfR (← inferType e)
    return ty.getAppFn.constName? == some `ZFSet
  catch _ =>
    return false

/-- Replace occurrences of `target` in `e` with `replacement` (syntactic equality). -/
private partial def replaceExpr (e target replacement : Expr) : Expr :=
  if e == target then replacement
  else match e with
    | .app f a => .app (replaceExpr f target replacement) (replaceExpr a target replacement)
    | .lam n d b bi =>
      .lam n (replaceExpr d target replacement) (replaceExpr b target replacement) bi
    | .forallE n d b bi =>
      .forallE n (replaceExpr d target replacement) (replaceExpr b target replacement) bi
    | .letE n t v b nd =>
      .letE n (replaceExpr t target replacement) (replaceExpr v target replacement)
        (replaceExpr b target replacement) nd
    | _ => e

/-! ### Fast symbolic `Nat` shifting & `envCons` abstraction -/

/-- Extract a raw `Nat` literal (handling `OfNat.ofNat` and `Nat.zero` without `whnf`). -/
private def elemFastNatLit? (e : Expr) : Option Nat :=
  match e.rawNatLit? with
  | some k => some k
  | none =>
    if e.isAppOfArity ``Nat.zero 0 then some 0
    else if e.isAppOfArity ``OfNat.ofNat 3 then
      e.getAppArgs[1]!.rawNatLit?
    else none

/-- Build `n + k` cleanly, constant-folding numerals and trailing literal additions. -/
private partial def elemMkNatAdd (n : Expr) (k : Nat) : MetaM Expr := do
  if k == 0 then return n
  let n ← instantiateMVars n
  if let some m := elemFastNatLit? n then
    return mkNatLit (m + k)
  if n.isAppOfArity ``Nat.succ 1 then
    return ← elemMkNatAdd n.appArg! (k + 1)
  if n.isAppOfArity ``HAdd.hAdd 6 then
    let args := n.getAppArgs
    if let some m := elemFastNatLit? (← instantiateMVars args[5]!) then
      return ← elemMkNatAdd args[4]! (m + k)
  if n.isAppOfArity ``Nat.add 2 then
    let args := n.getAppArgs
    if let some m := elemFastNatLit? (← instantiateMVars args[1]!) then
      return ← elemMkNatAdd args[0]! (m + k)
  mkAppM ``HAdd.hAdd #[n, mkNatLit k]

/-- If `idx` is syntactically a successor expression, return its predecessor. -/
private def elemPeelSuccNat? (idx : Expr) : MetaM (Option Expr) := do
  let idx ← instantiateMVars idx
  if let some k := elemFastNatLit? idx then
    if k > 0 then return some (mkNatLit (k - 1)) else return none
  if idx.isAppOfArity ``Nat.succ 1 then
    return some idx.appArg!
  if idx.isAppOfArity ``HAdd.hAdd 6 then
    let args := idx.getAppArgs
    if let some k := elemFastNatLit? (← instantiateMVars args[5]!) then
      if k > 0 then return some (← elemMkNatAdd args[4]! (k - 1)) else return none
  if idx.isAppOfArity ``Nat.add 2 then
    let args := idx.getAppArgs
    if let some k := elemFastNatLit? (← instantiateMVars args[1]!) then
      if k > 0 then return some (← elemMkNatAdd args[0]! (k - 1)) else return none
  return none

/-- Shift `oldρ n` to `oldρ (n + 1)` (handling numerals, symbolic `Nat` expressions,
applied `envCons`, and bare `oldρ`) and replace `xFv` with `oldρ 0`. -/
private partial def shiftAndBind (e oldρ xFv : Expr) : MetaM Expr := do
  if e == xFv then
    return mkApp oldρ (mkNatLit 0)
  if e.getAppFn.constName? == some ``TopologyByExample.Forcing.envCons &&
      e.getAppArgs.size == 3 then
    let args := e.getAppArgs
    let idx ← instantiateMVars args[2]!
    if elemFastNatLit? idx == some 0 then
      return ← shiftAndBind args[0]! oldρ xFv
    if let some pred ← elemPeelSuccNat? idx then
      return ← shiftAndBind (mkApp args[1]! pred) oldρ xFv
  if e.isApp then
    let fn := e.getAppFn
    let args := e.getAppArgs
    if fn == oldρ && args.size == 1 then
      let shifted ← elemMkNatAdd args[0]! 1
      return mkApp oldρ shifted
  if e == oldρ then
    return ← withLocalDecl `i .default (mkConst ``Nat) fun iFv ↦ do
      let shifted ← elemMkNatAdd iFv 1
      mkLambdaFVars #[iFv] (mkApp oldρ shifted)
  match e with
  | .app f a =>
    return .app (← shiftAndBind f oldρ xFv) (← shiftAndBind a oldρ xFv)
  | .lam n d b bi =>
    return .lam n (← shiftAndBind d oldρ xFv) (← shiftAndBind b oldρ xFv) bi
  | .forallE n d b bi =>
    return .forallE n (← shiftAndBind d oldρ xFv) (← shiftAndBind b oldρ xFv) bi
  | .letE n t v b nd =>
    return .letE n (← shiftAndBind t oldρ xFv) (← shiftAndBind v oldρ xFv)
      (← shiftAndBind b oldρ xFv) nd
  | _ => return e

/-! ### Head-symbol index for user-supplied extras -/

/-- Pre-inspected metadata for an extra lemma in `zfdef_auto` / `htheta_auto`. -/
private structure ElemCand where
  stx : TSyntax `term
  targetHead : Name
  bodyHead : Name

/-- Map from body head constant name (`Name.anonymous` = wildcard) to extra lemmas. -/
private abbrev ElemCandIndex := Std.HashMap Name (Array ElemCand)

private def ElemCandIndex.insertCand (idx : ElemCandIndex) (c : ElemCand) : ElemCandIndex :=
  idx.insert c.bodyHead ((idx.getD c.bodyHead #[]).push c)

private def ElemCandIndex.lookup (idx : ElemCandIndex) (head? : Option Name) : Array ElemCand :=
  let specific := match head? with
    | some h => if h.isAnonymous then #[] else idx.getD h #[]
    | none => #[]
  specific ++ idx.getD .anonymous #[]

/-- Number of leading lambdas to peel for `Definable*`, `DefTerm`, `HTheta*`. -/
private def elemTargetSkip : Name → Nat
  | `TopologyByExample.Forcing.DefinablePred => 1
  | `TopologyByExample.Forcing.Definable1 => 1
  | `TopologyByExample.Forcing.Definable2 => 2
  | `TopologyByExample.Forcing.Definable3 => 3
  | `TopologyByExample.Forcing.DefTerm => 1
  | `TopologyByExample.Forcing.Tools.HThetaFormula => 1
  | `TopologyByExample.Forcing.Tools.HThetaTerm => 1
  | _ => 0

/-- Peel `skip` lambdas from the last argument of `ty` and return its body head const name. -/
private def elemBodyHeadFromType (ty : Expr) (skip : Nat) : MetaM Name := do
  let some arg := ty.getAppArgs.back? | return .anonymous
  let mut e := arg
  for _ in [:skip] do
    let e' ← whnfR e
    match e' with
    | .lam _ _ b _ => e := b
    | _ => return .anonymous
  return e.headBeta.getAppFn.constName?.getD .anonymous

/-- Inspect all user-supplied extras once upfront (isolated message log). -/
private def buildElemExtrasIndex (extras : Array (TSyntax `term)) :
    TacticM (ElemCandIndex × Array (TSyntax `term)) := do
  let mut idx : ElemCandIndex := {}
  let mut unindexed := #[]
  for e in extras do
    let s ← saveState
    let prevMsgs ← Core.getMessageLog
    Core.setMessageLog {}
    let info? ← try
      let res ← withAssignableSyntheticOpaque do
        let term ← Term.elabTerm e none
        let ty ← inferType term
        forallTelescopeReducing ty fun _ body ↦ do
          let some th := body.getAppFn.constName? | return none
          let skip := elemTargetSkip th
          let bh ← if skip == 0 then pure .anonymous else elemBodyHeadFromType body skip
          return some (th, bh)
      Core.setMessageLog prevMsgs
      restoreState s
      pure res
    catch _ =>
      Core.setMessageLog prevMsgs
      restoreState s
      pure none
    match info? with
    | some (th, bh) => idx := idx.insertCand { stx := e, targetHead := th, bodyHead := bh }
    | none => unindexed := unindexed.push e
  return (idx, unindexed)

/-! ### Local context membership & `H(θ)` hypothesis finders -/

/-- Try to prove a `Prop` goal from local context using `assumption` and basic closure. -/
private def tryCloseMem (goal : Expr) : MetaM (Option Expr) := do
  if goal.hasLooseBVars then return none
  let s ← saveState
  try
    let mv ← mkFreshExprMVar goal
    let lctx ← getLCtx
    for decl in lctx do
      if !decl.isImplementationDetail then
        if ← isDefEq decl.type goal then
          mv.mvarId!.assign decl.toExpr
          return some (← instantiateMVars mv)
    let g := mv.mvarId!
    let gs ← try
      let (gs', _) ← runTactic g (← `(tactic|
        first
        | assumption
        | exact Forcing.TransitiveModel.empty_mem _
        | exact Forcing.omega_mem
        | exact Forcing.aleph1In_mem
        | exact Forcing.ForcingPoset.P_mem _
        | exact Forcing.ForcingPoset.le_mem _
        | exact Forcing.ForcingPoset.one_mem _
        | exact Forcing.TransitiveModel.trans (by assumption) (by assumption)))
      pure gs'
    catch _ => pure [g]
    if gs.isEmpty then
      return some (← instantiateMVars mv)
    restoreState s
    return none
  catch _ =>
    restoreState s
    return none

/-- Try to prove `e ∈ targetSet` from local context, returning the proof if found. -/
private def proveMemSet? (e targetSet : Expr) : MetaM (Option Expr) := do
  if e.hasLooseBVars || targetSet.hasLooseBVars then return none
  let memGoal ← mkAppM ``Membership.mem #[targetSet, e]
  if let some pr ← tryCloseMem memGoal then
    return some pr
  let lctx ← getLCtx
  for decl in lctx do
    if !decl.isImplementationDetail then
      let dty ← instantiateMVars decl.type
      if dty.isAppOfArity `TopologyByExample.Forcing.IsElemSubmodel 2 then
        let args := dty.getAppArgs
        if ← isDefEq args[0]! targetSet then
          let nGoal ← mkAppM ``Membership.mem #[args[1]!, e]
          if let some hn ← tryCloseMem nGoal then
            return some (mkApp (mkProj `And 0 decl.toExpr) hn)
      if dty.isAppOfArity `TopologyByExample.Forcing.IsCountableElemSubmodel 3 then
        let args := dty.getAppArgs
        if ← isDefEq args[2]! targetSet then
          let nGoal ← mkAppM ``Membership.mem #[args[1]!, e]
          if let some hn ← tryCloseMem nGoal then
            return some (mkApp (mkProj `And 0 (mkProj `And 1 (mkProj `And 1 decl.toExpr))) hn)
  return none

/-- Find `hθM : θ ∈ M`, `hθReg : IsRegularCardinalIn M θ`, and `hωθ : ω ∈ θ` in context. -/
private def findHThetaHyps (M θ : Expr) : MetaM (Option (Expr × Expr × Expr)) := do
  let hθM? ← proveMemSet? θ M
  let mut hθReg? : Option Expr := none
  let mut hωθ? : Option Expr := none
  let lctx ← getLCtx
  for decl in lctx do
    if !decl.isImplementationDetail then
      let dty ← whnfR (← instantiateMVars decl.type)
      if hθReg?.isNone &&
          dty.getAppFn.constName? == some `TopologyByExample.Forcing.IsRegularCardinalIn then
        let args := dty.getAppArgs
        if args.size ≥ 2 then
          if (← isDefEq args[args.size - 2]! M) && (← isDefEq args[args.size - 1]! θ) then
            hθReg? := some decl.toExpr
      if hωθ?.isNone && dty.isAppOfArity ``Membership.mem 5 then
        let args := dty.getAppArgs
        if args[4]!.getAppFn.constName? == some ``ZFSet.omega then
          if ← isDefEq args[3]! θ then
            hωθ? := some decl.toExpr
  match hθM?, hθReg?, hωθ? with
  | some h1, some h2, some h3 => return some (h1, h2, h3)
  | _, _, _ => return none

/-- Extract the `envCons` / `envFromList` chain as `(#[t₀, t₁, ...], some tail)`. -/
private partial def peelEnvCons (e : Expr) : MetaM (Array Expr × Option Expr) := do
  let e := e.headBeta
  if e.getAppFn.constName? == some `TopologyByExample.Forcing.envCons then
    let args := e.getAppArgs
    if args.size == 2 then
      let (rest, tail) ← peelEnvCons args[1]!
      return (#[args[0]!] ++ rest, tail)
  if e.getAppFn.constName? == some `TopologyByExample.Forcing.Tools.envFromList then
    let args := e.getAppArgs
    if args.size == 2 then
      let mut listE := args[0]!
      let mut acc := #[]
      while listE.getAppFn.constName? == some ``List.cons do
        let lArgs := listE.getAppArgs
        acc := acc.push lArgs[1]!
        listE := lArgs[2]!
      if listE.getAppFn.constName? == some ``List.nil then
        return (acc, some args[1]!)
  match e with
  | .lam _ _ b _ =>
    if !b.hasLooseBVars then
      return (#[], some b)
    return (#[], none)
  | _ => return (#[], none)

/-- Collect maximal subexpressions of `e` of type `ZFSet.{u}` that do not mention
any fvar in `boundFvs` and are provably in `N` (safely instantiating binders). -/
private partial def collectParams (e : Expr) (boundFvs : Array Expr) (N : Expr)
    (accRef : IO.Ref (Array (Expr × Expr))) : MetaM Unit := do
  if !boundFvs.any (fun fv ↦ e.containsFVar fv.fvarId!) then
    if ← isZFSetExpr e then
      if let some pr ← proveMemSet? e N then
        let acc ← accRef.get
        for item in acc do
          if item.1 == e then return
        accRef.set (acc.push (e, pr))
        return
  match e with
  | .app f a =>
    collectParams f boundFvs N accRef
    collectParams a boundFvs N accRef
  | .lam n d b bi =>
    collectParams d boundFvs N accRef
    withLocalDecl n bi d fun fv ↦
      collectParams (b.instantiate1 fv) (boundFvs.push fv) N accRef
  | .forallE n d b bi =>
    collectParams d boundFvs N accRef
    withLocalDecl n bi d fun fv ↦
      collectParams (b.instantiate1 fv) (boundFvs.push fv) N accRef
  | .letE n t v b _ =>
    collectParams t boundFvs N accRef
    collectParams v boundFvs N accRef
    withLetDecl n t v fun fv ↦
      collectParams (b.instantiate1 fv) (boundFvs.push fv) N accRef
  | _ => return

/-- Build a `List α` expression and proof of `∀ x ∈ l, P x` from proved elements. -/
private def mkForallListProof (α : Expr) (pLam : Expr) (items : Array (Expr × Expr)) :
    MetaM (Expr × Expr) := do
  let rec build (idx : Nat) : MetaM (Expr × Expr) := do
    if idx ≥ items.size then
      let l ← mkAppOptM ``List.nil #[some α]
      let p ← withLocalDecl `x .default α fun xFv ↦ do
        let memL ← mkAppM ``Membership.mem #[l, xFv]
        withLocalDecl `h .default memL fun hFv ↦ do
          let f ← mkAppM ``List.not_mem_nil #[hFv]
          let motive := (mkApp pLam xFv).headBeta
          mkLambdaFVars #[xFv, hFv] (← mkAppOptM ``False.elim #[some motive, some f])
      return (l, p)
    else
      let (tailL, tailP) ← build (idx + 1)
      let head := items[idx]!.1
      let headP := items[idx]!.2
      let consL ← mkAppM ``List.cons #[head, tailL]
      let p ← mkAppOptM ``Iff.mpr #[none, none,
        some (← mkAppOptM ``List.forall_mem_cons #[some α, some pLam, some head, some tailL]),
        some (← mkAppM ``And.intro #[headP, tailP])]
      return (consL, p)
  build 0

/-! ### 1. `d0f_auto` -/

/-- Close `∃ φ : D0F, ∀ ρ, φ.eval ρ ↔ P ρ` via `PureDelta0.toD0F` and `pure_delta0`. -/
syntax (name := d0fAutoTac) "d0f_auto" ("[" term,* "]")? : tactic

/-- Elaborator for `d0f_auto`. -/
@[tactic d0fAutoTac]
def evalD0fAuto : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| d0f_auto) => #[]
    | `(tactic| d0f_auto [$xs,*]) => xs.getElems
    | _ => #[]
  let ok ← elemFirst [
    do
      evalTactic (← `(tactic| refine TopologyByExample.Forcing.Tools.PureDelta0.toD0F ?_))
      let env ← getEnv
      let mut regD0 := #[]
      for n in getZFFormulas env do
        let some ci := env.find? n | continue
        let isD0 ← forallTelescopeReducing ci.type fun _ body ↦
          pure (body.getAppFn.constName? == some `TopologyByExample.Forcing.PureDelta0)
        if isD0 then regD0 := regD0.push (elemCIdent n)
      solveD0 64 extras regD0,
    do
      evalTactic (← `(tactic| exact ⟨_, fun _ ↦ Iff.rfl⟩))
  ]
  unless ok do
    throwError "d0f_auto: failed to close goal:\n{← elemTarget}"

/-! ### 2. `zfdef_auto` -/

/-- Try closing a `c ∈ M` side goal using head-symbol dispatch (avoiding exponential
recursion through `TransitiveModel.trans`). -/
private def closeMemM (fuel : Nat := 12) : TacticM Bool := do
  match fuel with
  | 0 => return false
  | fuel' + 1 =>
  -- 1. Direct local hypothesis match first
  if ← elemTry (evalTactic (← `(tactic| assumption))) then return true
  let ty ← elemTarget
  let elemHead? :=
    if ty.isAppOfArity ``Membership.mem 5 then
      ty.getAppArgs[4]!.headBeta.getAppFn.constName?
    else none
  let recur := do if !(← closeMemM fuel') then throwError "memM"
  -- 2. Dispatch strictly by head constant of the element `c`
  let dispatched ← match elemHead? with
    | some ``EmptyCollection.emptyCollection | some ``ZFSet.empty =>
      elemTry (evalTactic (← `(tactic| exact Forcing.TransitiveModel.empty_mem _)))
    | some ``ZFSet.omega =>
      elemTry (evalTactic (← `(tactic| exact Forcing.omega_mem)))
    | some ``TopologyByExample.Forcing.aleph1In =>
      elemTry (evalTactic (← `(tactic| exact Forcing.aleph1In_mem)))
    | some ``TopologyByExample.Forcing.ForcingPoset.P =>
      elemTry (evalTactic (← `(tactic| exact Forcing.ForcingPoset.P_mem _)))
    | some ``TopologyByExample.Forcing.ForcingPoset.le =>
      elemTry (evalTactic (← `(tactic| exact Forcing.ForcingPoset.le_mem _)))
    | some ``TopologyByExample.Forcing.ForcingPoset.one =>
      elemTry (evalTactic (← `(tactic| exact Forcing.ForcingPoset.one_mem _)))
    | some ``TopologyByExample.Forcing.apply =>
      elemTry do evalTactic (← `(tactic| refine Forcing.apply_mem ?_ ?_)); recur; recur
    | some ``TopologyByExample.Forcing.check =>
      elemTry do evalTactic (← `(tactic| refine Forcing.check_mem ?_ ?_)); recur; recur
    | some ``TopologyByExample.Forcing.Tools.normElemFn =>
      elemTry do evalTactic (← `(tactic| refine Forcing.Tools.normElemFn_mem_M ?_)); recur
    | some ``ZFSet.pair =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.pair_mem ?_ ?_))
        recur; recur
    | some ``Singleton.singleton =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.singleton_mem ?_))
        recur
    | some ``Insert.insert =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.insert_mem ?_ ?_))
        recur; recur
    | some ``Union.union =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.union_mem ?_ ?_))
        recur; recur
    | some ``Inter.inter =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.inter_mem ?_ ?_))
        recur; recur
    | some ``SDiff.sdiff =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.sdiff_mem ?_ ?_))
        recur; recur
    | some ``ZFSet.sUnion =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.sUnion_mem ?_))
        recur
    | some ``ZFSet.prod =>
      elemTry do
        evalTactic (← `(tactic| refine Forcing.TransitiveModel.prod_mem ?_ ?_))
        recur; recur
    | some ``TopologyByExample.Forcing.dom =>
      elemTry do evalTactic (← `(tactic| refine Forcing.dom_mem ?_)); recur
    | some ``TopologyByExample.Forcing.ran =>
      elemTry do evalTactic (← `(tactic| refine Forcing.ran_mem ?_)); recur
    | some ``TopologyByExample.Forcing.restrict =>
      elemTry do evalTactic (← `(tactic| refine Forcing.restrict_mem ?_ ?_)); recur; recur
    | _ => pure false
  if dispatched then return true
  -- 3. Fallback: direct `H(θ)` / `IsElemSubmodel` extraction or single-step `trans`
  elemFirst [
    do
      evalTactic (← `(tactic|
        exact ((Forcing.mem_heredCardLtIn (by assumption)
          (by assumption : Forcing.IsRegularCardinalIn _ _).1).mp
            ((by assumption : Forcing.IsElemSubmodel _ _).1 (by assumption))).1)),
    do
      evalTactic (← `(tactic|
        exact Forcing.TransitiveModel.trans (by assumption) (by assumption)))
  ]

/-- Build a `DefTerm M t` recursively with head-symbol dispatch. -/
private partial def solveDefTermIdx (fuel : Nat) (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "zfdef_auto: DefTerm depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    elemSimpHead
    let ty ← elemTarget
    let recur := solveDefTermIdx (fuel - 1) extraIdx unindexed
    -- 1. Direct projection `ρ n`
    if ← isUnaryEnvVar ty then
      if ← elemTry (evalTactic (← `(tactic| with_reducible exact Forcing.DefTerm.var _)))
      then continue
    -- 2. Built-in term constructors dispatched by head constant
    let head? ← peekUnaryBodyHead? ty
    let builtinOk ← match head? with
      | some ``TopologyByExample.Forcing.apply =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_apply ?_ ?_))) recur)
      | some ``ZFSet.pair =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.DefTerm.pair ?_ ?_))) recur)
      | some ``Insert.insert =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_insert ?_ ?_))) recur)
      | some ``Singleton.singleton =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_singleton ?_))) recur)
      | some ``Union.union =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_union ?_ ?_))) recur)
      | some ``Inter.inter =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_inter ?_ ?_))) recur)
      | some ``SDiff.sdiff =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_sdiff ?_ ?_))) recur)
      | some ``ZFSet.sUnion =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_sUnion ?_))) recur)
      | some ``TopologyByExample.Forcing.dom =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.DefTerm.dom ?_))) recur)
      | some ``TopologyByExample.Forcing.ran =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_ran ?_))) recur)
      | some ``TopologyByExample.Forcing.restrict =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.DefTerm.restrict ?_ ?_))) recur)
      | some ``ZFSet.prod =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_prod ?_ ?_))) recur)
      | some ``TopologyByExample.Forcing.check =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_check ?_ ?_)))
          [do if !(← closeMemM) then throwError "defTerm_check one", recur])
      | some ``TopologyByExample.Forcing.Tools.normElemFn =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          with_reducible refine Forcing.Tools.defTerm_normElemFn ?_ ?_)))
          [do if !(← closeMemM) then throwError "defTerm_normElemFn one", recur])
      | _ => pure false
    if builtinOk then continue
    -- 3. Head-filtered extras
    let mut found := false
    for c in extraIdx.lookup head? do
      if c.targetHead == `TopologyByExample.Forcing.DefTerm then
        if ← elemTry (evalTactic (← `(tactic| exact $(c.stx)))) then
          found := true; break
        if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $(c.stx)))) recur) then
          found := true; break
    if !found then
      for e in unindexed do
        if ← elemTry (evalTactic (← `(tactic| exact $e))) then
          found := true; break
        if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $e))) recur) then
          found := true; break
    -- 4. Constant in `M`
    if !found then
      if ← elemTry (do
          evalTactic (← `(tactic| with_reducible refine Forcing.DefTerm.const ?_))
          if !(← closeMemM) then throwError "const mem") then
        found := true
    -- 5. Fallback `.shift`
    if !found then
      if ← elemTry (refineAndSolve
          (evalTactic (← `(tactic| with_reducible apply Forcing.DefTerm.shift))) recur) then
        found := true
    unless found do
      throwError "zfdef_auto: could not synthesize DefTerm for:\n{← elemTarget}"

/-- Build a `DefTerm M t` recursively (public backwards-compatible entry point). -/
partial def solveDefTerm (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  let (extraIdx, unindexed) ← buildElemExtrasIndex extras
  solveDefTermIdx fuel extraIdx unindexed

/-- Close a `DefinablePred.of_iff` goal directly in `MetaM` without delaborating `pr`. -/
private def assignDefOfIff (g : MVarId) (pr : Expr) (simpTac : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  try
    let gTy ← instantiateMVars (← g.getType)
    let prTy ← instantiateMVars (← inferType pr)
    if ← isDefEq gTy prTy then
      g.assign pr
      return true
    guard (gTy.isAppOfArity `TopologyByExample.Forcing.DefinablePred 2)
    guard (prTy.isAppOfArity `TopologyByExample.Forcing.DefinablePred 2)
    let mExpr := gTy.getAppArgs[0]!
    let qPred := prTy.getAppArgs[1]!
    let pPred := gTy.getAppArgs[1]!
    let envTy ← match (← inferType pPred) with
      | .forallE _ d _ _ => pure d
      | _ => throwError "not a pred"
    let iffTy ← withLocalDecl `ρ .default envTy fun ρFv ↦ do
      let hρTy ← withLocalDecl `i .default (mkConst ``Nat) fun iFv ↦ do
        mkForallFVars #[iFv] (← mkAppM ``Membership.mem #[mExpr, mkApp ρFv iFv])
      withLocalDecl `hρ .default hρTy fun hρFv ↦ do
        let iff ← mkAppM ``Iff #[mkApp qPred ρFv, mkApp pPred ρFv]
        mkForallFVars #[ρFv, hρFv] iff
    let iffMv ← mkFreshExprMVar iffTy
    setGoals [iffMv.mvarId!]
    simpTac
    unless (← getGoals).isEmpty do throwError "iff not closed"
    let res ← mkAppM ``TopologyByExample.Forcing.DefinablePred.of_iff
      #[pr, ← instantiateMVars iffMv]
    setGoals [g]
    if ← isDefEq (← g.getType) (← inferType res) then
      g.assign res
      return true
    restoreState s
    return false
  catch _ =>
    restoreState s
    return false

/-- Handle bounded (`ball'`, `bex'`) and unbounded (`all'`, `ex'`) quantifiers on
`DefinablePred M (fun ρ ↦ ...)` directly in `MetaM` — zero `Term.exprToSyntax`! -/
private def tryZFDefQuant (solveSub : TacticM Unit) (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) : TacticM Bool := do
  let g ← getMainGoal
  let s ← saveState
  g.withContext do
  try
    let ty ← elemTarget
    guard (ty.isAppOfArity `TopologyByExample.Forcing.DefinablePred 2)
    let mExpr := ty.getAppArgs[0]!
    let pLam ← whnfR ty.getAppArgs[1]!
    let .lam rn rd rb rbi := pLam | return false
    let res? ← withLocalDecl rn rbi rd fun ρFv ↦ do
      let body := (rb.instantiate1 ρFv).headBeta
      match body with
      | .forallE xn xd xb xbi =>
        withLocalDecl xn xbi xd fun xFv ↦ do
          let xb := (xb.instantiate1 xFv).headBeta
          match xb with
          | .forallE _ hMem inner _ =>
            if hMem.isAppOfArity ``Membership.mem 5 && hMem.getAppArgs[4]! == xFv then
              let setExpr := hMem.getAppArgs[3]!
              if setExpr == mExpr then
                let inner' ← shiftAndBind inner ρFv xFv
                let pBody ← mkLambdaFVars #[xFv, ρFv] inner
                let bLam ← mkLambdaFVars #[ρFv] inner'
                return some (`all, mExpr, pBody, bLam)
              else if !setExpr.containsFVar xFv.fvarId! then
                let inner' ← shiftAndBind inner ρFv xFv
                let tLam ← mkLambdaFVars #[ρFv] setExpr
                let pBody ← mkLambdaFVars #[xFv, ρFv] inner
                let bLam ← mkLambdaFVars #[ρFv] inner'
                return some (`ball, tLam, pBody, bLam)
              else return none
            else return none
          | _ => return none
      | _ =>
        if body.isAppOfArity ``Exists 2 then
          let pred := body.getAppArgs[1]!
          let .lam xn xd xb xbi := pred | return none
          withLocalDecl xn xbi xd fun xFv ↦ do
            let xb := (xb.instantiate1 xFv).headBeta
            if xb.isAppOfArity ``And 2 then
              let hMem := xb.getAppArgs[0]!
              let inner := xb.getAppArgs[1]!
              if hMem.isAppOfArity ``Membership.mem 5 && hMem.getAppArgs[4]! == xFv then
                let setExpr := hMem.getAppArgs[3]!
                if setExpr == mExpr then
                  let inner' ← shiftAndBind inner ρFv xFv
                  let pBody ← mkLambdaFVars #[xFv, ρFv] inner
                  let bLam ← mkLambdaFVars #[ρFv] inner'
                  return some (`ex, mExpr, pBody, bLam)
                else if !setExpr.containsFVar xFv.fvarId! then
                  let inner' ← shiftAndBind inner ρFv xFv
                  let tLam ← mkLambdaFVars #[ρFv] setExpr
                  let pBody ← mkLambdaFVars #[xFv, ρFv] inner
                  let bLam ← mkLambdaFVars #[ρFv] inner'
                  return some (`bex, tLam, pBody, bLam)
                else return none
              else return none
            else return none
        else return none
    let some (kind, tLam, pBody, bLam) := res? | return false
    let g ← getMainGoal
    let rest := (← getGoals).filter (· != g)
    if kind == `ball || kind == `bex then
      let dtTy ← mkAppM ``TopologyByExample.Forcing.DefTerm #[mExpr, tLam]
      let dtMv ← mkFreshExprMVar dtTy
      setGoals [dtMv.mvarId!]
      solveDefTermIdx 32 extraIdx unindexed
      let dtPr ← instantiateMVars dtMv
      let bTy ← mkAppM ``TopologyByExample.Forcing.DefinablePred #[mExpr, bLam]
      let bMv ← mkFreshExprMVar bTy
      setGoals [bMv.mvarId!]
      solveSub
      let bPr ← instantiateMVars bMv
      let appName := if kind == `ball then
          ``TopologyByExample.Forcing.DefinablePred.ball'
        else
          ``TopologyByExample.Forcing.DefinablePred.bex'
      let fnPr ← mkAppOptM appName #[none, none, some tLam, some pBody, some dtPr, some bPr]
      setGoals [g]
      if ← isDefEq (← g.getType) (← inferType fnPr) then
        g.assign fnPr
        setGoals rest
        return true
      let ok ← assignDefOfIff g fnPr (evalTactic (← `(tactic|
        intro _ _; simp only [Forcing.envCons_zero, Forcing.envCons_succ])))
      if ok then
        setGoals rest
        return true
      restoreState s
      return false
    else
      let bTy ← mkAppM ``TopologyByExample.Forcing.DefinablePred #[mExpr, bLam]
      let bMv ← mkFreshExprMVar bTy
      setGoals [bMv.mvarId!]
      solveSub
      let bPr ← instantiateMVars bMv
      let appName := if kind == `all then
          ``TopologyByExample.Forcing.DefinablePred.all'
        else
          ``TopologyByExample.Forcing.DefinablePred.ex'
      let fnPr ← mkAppOptM appName #[none, none, some pBody, some bPr]
      setGoals [g]
      if ← isDefEq (← g.getType) (← inferType fnPr) then
        g.assign fnPr
        setGoals rest
        return true
      let ok ← assignDefOfIff g fnPr (evalTactic (← `(tactic|
        intro _ _; simp only [Forcing.envCons_zero, Forcing.envCons_succ])))
      if ok then
        setGoals rest
        return true
      restoreState s
      return false
  catch _ =>
    restoreState s
    return false

/-- Build a `DefinablePred M (fun ρ ↦ φ.Forces poset (tp ρ) env)` via
`definable_d0f_forces_list` directly in `MetaM` (zero `Term.exprToSyntax`). -/
private def tryForcesDefPred (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) : TacticM Bool := do
  let g ← getMainGoal
  let s ← saveState
  g.withContext do
  try
    let ty ← elemTarget
    guard (ty.isAppOfArity `TopologyByExample.Forcing.DefinablePred 2)
    let mExpr := ty.getAppArgs[0]!
    let pLam ← whnfR ty.getAppArgs[1]!
    let .lam rn rd rb rbi := pLam | return false
    let (poset, φ, tpLam, tsLams, tailLam, isRel) ← withLocalDecl rn rbi rd fun ρFv ↦ do
      let body := (rb.instantiate1 ρFv).headBeta
      if body.getAppFn.constName? == some `TopologyByExample.Forcing.Tools.D0F.Forces then
        let fArgs := body.getAppArgs
        guard (fArgs.size == 6)
        let (heads, tailOpt) ← peelEnvCons fArgs[5]!
        let some tail := tailOpt | throwError "non-envCons env"
        let tpL ← mkLambdaFVars #[ρFv] fArgs[4]!
        let mut tLams := #[]
        for h in heads do
          tLams := tLams.push (← mkLambdaFVars #[ρFv] h)
        let tailL ← mkLambdaFVars #[ρFv] tail
        return (fArgs[2]!, fArgs[3]!, tpL, tLams, tailL, false)
      else if body.getAppFn.constName? ==
          some `TopologyByExample.Forcing.Tools.ForcesD0Rel then
        let fArgs := body.getAppArgs
        guard (fArgs.size == 7)
        let pExpr := fArgs[3]!
        let leExpr := fArgs[4]!
        let mut found? : Option Expr := none
        let lctx ← getLCtx
        for decl in lctx do
          if !decl.isImplementationDetail && found?.isNone then
            let dty ← whnfR (← instantiateMVars decl.type)
            if dty.getAppFn.constName? == some `TopologyByExample.Forcing.ForcingPoset then
              let pP ← mkAppM ``TopologyByExample.Forcing.ForcingPoset.P #[decl.toExpr]
              let pLe ← mkAppM ``TopologyByExample.Forcing.ForcingPoset.le #[decl.toExpr]
              if (← isDefEq pP pExpr) && (← isDefEq pLe leExpr) then
                found? := some decl.toExpr
        let some poset := found? | throwError "no matching ForcingPoset for ForcesD0Rel"
        let (heads, tailOpt) ← peelEnvCons fArgs[6]!
        let some tail := tailOpt | throwError "non-envCons env"
        let tpL ← mkLambdaFVars #[ρFv] fArgs[5]!
        let mut tLams := #[]
        for h in heads do
          tLams := tLams.push (← mkLambdaFVars #[ρFv] h)
        let tailL ← mkLambdaFVars #[ρFv] tail
        return (poset, fArgs[2]!, tpL, tLams, tailL, true)
      else
        throwError "not D0F.Forces or ForcesD0Rel"
    let zfFnTy ← inferType tpLam
    let solveDT (tLam : Expr) : TacticM (Option Expr) := do
      let dtTy ← mkAppM ``TopologyByExample.Forcing.DefTerm #[mExpr, tLam]
      let mv ← mkFreshExprMVar dtTy
      let prevGs ← getGoals
      setGoals [mv.mvarId!]
      let ok ← elemTry (solveDefTermIdx 32 extraIdx unindexed)
      setGoals prevGs
      if ok then return some (← instantiateMVars mv) else return none
    let some tpPr ← solveDT tpLam | return false
    let some tailPr ← solveDT tailLam | return false
    let mut tsItems : Array (Expr × Expr) := #[]
    for tLam in tsLams do
      let some tPr ← solveDT tLam | return false
      tsItems := tsItems.push (tLam, tPr)
    let pPred ← withLocalDecl `t .default zfFnTy fun tFv ↦ do
      mkLambdaFVars #[tFv] (← mkAppM ``TopologyByExample.Forcing.DefTerm #[mExpr, tFv])
    let (tsE, tsPr) ← mkForallListProof zfFnTy pPred tsItems
    let pr ← mkAppM ``TopologyByExample.Forcing.Tools.definable_d0f_forces_list
      #[poset, φ, tpPr, tsE, tsPr, tailPr]
    let g ← getMainGoal
    let rest := (← getGoals).filter (· != g)
    if !isRel && (← isDefEq (← g.getType) (← inferType pr)) then
      g.assign pr
      setGoals rest
      return true
    let ok ← assignDefOfIff g pr (evalTactic (← `(tactic|
      intro _ _; simp only [Forcing.Tools.forcesD0Rel_iff, List.map_cons, List.map_nil,
        Tools.envFromList_cons, Tools.envFromList_nil])))
    if ok then
      setGoals rest
      return true
    restoreState s
    return false
  catch _ =>
    restoreState s
    return false

/-- Synthesize `DefinablePred M P` recursively with structural-connective-first ordering
and O(1) head-symbol dispatch. -/
private partial def solveZFDefIdx (fuel : Nat) (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) (rawExtras : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "zfdef_auto: depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    (← getMainGoal).withContext do
      elemSimpHead
      let ty ← elemTarget
      if ty.getAppFn.constName? == some `TopologyByExample.Forcing.DefTerm then
        solveDefTermIdx (fuel - 1) extraIdx unindexed
        return
      let recur := solveZFDefIdx (fuel - 1) extraIdx unindexed rawExtras
      let recurTerm := solveDefTermIdx (fuel - 1) extraIdx unindexed
      let body? ← peekUnaryBodyExpr? ty
      let head? := body?.bind (·.getAppFn.constName?)
      -- 1. Structural connectives & quantifiers FIRST (before probing any lemmas!)
      let structuralOk ← match body? with
        | some body =>
          match body.getAppFn.constName? with
          | some ``True =>
            elemTry (evalTactic (← `(tactic|
              with_reducible exact Forcing.DefinablePred.prop' True)))
          | some ``False =>
            elemTry (evalTactic (← `(tactic|
              with_reducible exact Forcing.DefinablePred.prop' False)))
          | some ``Not =>
            elemTry (refineAndSolve (evalTactic (← `(tactic|
              with_reducible refine Forcing.DefinablePred.not ?_))) recur)
          | some ``Ne =>
            elemTry (refineAndSolve (evalTactic (← `(tactic|
              with_reducible refine (Forcing.DefinablePred.eq' ?_ ?_).not))) recurTerm)
          | some ``And =>
            elemTry (refineAndSolve (evalTactic (← `(tactic|
              with_reducible refine Forcing.DefinablePred.and ?_ ?_))) recur)
          | some ``Or =>
            elemTry (refineAndSolve (evalTactic (← `(tactic|
              with_reducible refine Forcing.DefinablePred.or ?_ ?_))) recur)
          | some ``Iff =>
            elemTry (refineAndSolve (evalTactic (← `(tactic|
              with_reducible refine Forcing.DefinablePred.iff ?_ ?_))) recur)
          | some ``Exists => elemFirst [
              do unless ← tryZFDefQuant recur extraIdx unindexed do throwError "not quant",
              refineAndSolveEach (evalTactic (← `(tactic|
                with_reducible refine Forcing.DefinablePred.bex' ?_ ?_))) [recurTerm, recur],
              refineAndSolve (evalTactic (← `(tactic|
                with_reducible refine Forcing.DefinablePred.ex' ?_))) recur
            ]
          | _ =>
            if elemIsArrowSafe body then
              elemTry (refineAndSolve (evalTactic (← `(tactic|
                with_reducible refine Forcing.DefinablePred.imp ?_ ?_))) recur)
            else if body.isForall then
              elemFirst [
                do unless ← tryZFDefQuant recur extraIdx unindexed do throwError "not quant",
                refineAndSolveEach (evalTactic (← `(tactic|
                  with_reducible refine Forcing.DefinablePred.ball' ?_ ?_))) [recurTerm, recur],
                refineAndSolve (evalTactic (← `(tactic|
                  with_reducible refine Forcing.DefinablePred.all' ?_))) recur
              ]
            else pure false
        | none => pure false
      if structuralOk then return
      -- 2. Built-in atomic relations dispatched strictly by head constant
      let atomicOk ← match head? with
        | some `TopologyByExample.Forcing.Tools.D0F.Forces |
          some `TopologyByExample.Forcing.Tools.ForcesD0Rel =>
          tryForcesDefPred extraIdx unindexed
        | some `TopologyByExample.Forcing.ForcesMem =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine (Forcing.Tools.definable3_forcesMem_tool _).app ?_ ?_ ?_)))
            recurTerm)
        | some `TopologyByExample.Forcing.ForcesEq =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine (Forcing.Tools.definable3_forcesEq_tool _).app ?_ ?_ ?_)))
            recurTerm)
        | some `TopologyByExample.Forcing.ForcingPoset.Le =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine (Forcing.Tools.definable2_poset_le _).app ?_ ?_))) recurTerm)
        | some `TopologyByExample.Forcing.ForcingPoset.Compat =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine (Forcing.Tools.definable2_poset_compat _).app ?_ ?_))) recurTerm)
        | some ``Membership.mem =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine Forcing.DefinablePred.mem' ?_ ?_))) recurTerm)
        | some ``Eq =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine Forcing.DefinablePred.eq' ?_ ?_))) recurTerm)
        | some ``HasSubset.Subset | some ``LE.le =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine Forcing.DefinablePred.subset' ?_ ?_))) recurTerm)
        | _ => pure false
      if atomicOk then return
      -- 3. Head-filtered extras
      for c in extraIdx.lookup head? do
        if ← elemTry (evalTactic (← `(tactic| exact $(c.stx)))) then return
        if ← elemTry (evalTactic (← `(tactic| exact ($(c.stx)).reindex _))) then return
        if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $(c.stx)))) recur) then return
      for e in unindexed do
        if ← elemTry (evalTactic (← `(tactic| exact $e))) then return
        if ← elemTry (evalTactic (← `(tactic| exact ($e).reindex _))) then return
      -- 4. Fallbacks: `zfdef`, then `uniform_toDefinablePred` via `solveUForm`
      let ok ← elemFirst [
        do
          elemOnMain do
            if rawExtras.isEmpty then evalTactic (← `(tactic| zfdef))
            else evalTactic (← `(tactic| zfdef [$rawExtras,*]))
            unless (← getGoals).isEmpty do throwError "zfdef left unsolved goals",
        do
          evalTactic (← `(tactic| refine uniform_toDefinablePred ?_ _))
          let env ← getEnv
          let mut regForm := #[]
          for n in getZFFormulas env do
            let some ci := env.find? n | continue
            let isU ← forallTelescopeReducing ci.type fun _ body ↦
              pure (body.getAppFn.constName? == some `TopologyByExample.Forcing.TreePoset.Uniform)
            if isU then regForm := regForm.push (elemCIdent n)
          solveUForm 32 rawExtras regForm #[]
      ]
      unless ok do
        throwError "zfdef_auto: could not synthesize DefinablePred for:\n{← elemTarget}"

/-- Synthesize `DefinablePred M P` recursively (public backwards-compatible entry point). -/
partial def solveZFDef (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  let (extraIdx, unindexed) ← buildElemExtrasIndex extras
  solveZFDefIdx fuel extraIdx unindexed extras

/-- Synthesize `DefinablePred`, `Definable1..3`, or `DefTerm` goals. -/
syntax (name := zfdefAutoTac) "zfdef_auto" ("[" term,* "]")? : tactic

/-- Elaborator for `zfdef_auto`. -/
@[tactic zfdefAutoTac]
def evalZfdefAuto : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| zfdef_auto) => #[]
    | `(tactic| zfdef_auto [$xs,*]) => xs.getElems
    | _ => #[]
  solveZFDef 64 extras

/-! ### 3. `htheta_auto` -/

/-- Try closing `H(θ)^M` closure side goals (`hθM`, `hθReg`, `hθCard`, `hωθ`). -/
private def closeHThetaSide : TacticM Bool := do
  elemFirst [
    do evalTactic (← `(tactic| assumption)),
    do evalTactic (← `(tactic| exact (by assumption : Forcing.IsRegularCardinalIn _ _).1)),
    do evalTactic (← `(tactic| exact (by assumption : Forcing.IsElemSubmodel _ _).1
      (by assumption))),
    do evalTactic (← `(tactic| exact (by assumption :
      Forcing.IsCountableElemSubmodel _ _ _).2.2.1 (by assumption)))
  ]

/-- Recursively synthesize `HThetaTerm M θ t` with head-symbol dispatch. -/
private partial def solveHThetaTermIdx (fuel : Nat) (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "htheta_auto: HThetaTerm depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    elemSimpHead
    let ty ← elemTarget
    let recur := solveHThetaTermIdx (fuel - 1) extraIdx unindexed
    let side := do let _ ← closeHThetaSide
    -- 1. Direct projection `ρ n`
    if ← isUnaryEnvVar ty then
      if ← elemTry (evalTactic (← `(tactic| exact Forcing.Tools.HThetaTerm.var _)))
      then continue
    -- 2. Built-in term constructors dispatched by head constant
    let head? ← peekUnaryBodyHead? ty
    let builtinOk ← match head? with
      | some ``EmptyCollection.emptyCollection | some ``ZFSet.empty =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.empty ?_ ?_ ?_))) side)
      | some ``ZFSet.omega =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.omega ?_ ?_ ?_))) side)
      | some ``TopologyByExample.Forcing.zfNat =>
        elemTry (refineAndSolve (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.zfNat ?_ ?_ ?_ _))) side)
      | some ``ZFSet.pair =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.pair ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur])
      | some ``Insert.insert => elemFirst [
          refineAndSolveEach (evalTactic (← `(tactic|
            refine Forcing.Tools.HThetaTerm.insert ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
          refineAndSolveEach (evalTactic (← `(tactic|
            refine Forcing.Tools.HThetaTerm.upair ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
          refineAndSolveEach (evalTactic (← `(tactic|
            refine Forcing.Tools.HThetaTerm.singleton ?_ ?_ ?_ ?_))) [side, side, side, recur]
        ]
      | some ``Singleton.singleton =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.singleton ?_ ?_ ?_ ?_))) [side, side, side, recur])
      | some ``Union.union =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.union ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur])
      | some ``Inter.inter =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.inter ?_ ?_ ?_ ?_))) [side, side, recur])
      | some ``SDiff.sdiff =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.sdiff ?_ ?_ ?_ ?_))) [side, side, recur])
      | some ``ZFSet.sUnion =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.sUnion ?_ ?_ ?_ ?_))) [side, side, side, recur])
      | some ``TopologyByExample.Forcing.dom =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.dom ?_ ?_ ?_))) [side, side, recur])
      | some ``TopologyByExample.Forcing.ran =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.ran ?_ ?_ ?_))) [side, side, recur])
      | some ``TopologyByExample.Forcing.apply =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.apply ?_ ?_ ?_ ?_))) [side, side, recur])
      | some ``TopologyByExample.Forcing.restrict =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.restrict ?_ ?_ ?_ ?_))) [side, side, recur])
      | some ``ZFSet.prod =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.prod ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur])
      | some ``TopologyByExample.Forcing.check =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.check ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur])
      | some ``TopologyByExample.Forcing.Tools.normElemFn =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaTerm.normElemFn ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur])
      | _ => pure false
    if builtinOk then continue
    -- 3. Head-filtered extras
    let mut found := false
    for c in extraIdx.lookup head? do
      if c.targetHead == `TopologyByExample.Forcing.Tools.HThetaTerm then
        if ← elemTry (evalTactic (← `(tactic| exact $(c.stx)))) then
          found := true; break
        if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $(c.stx)))) recur) then
          found := true; break
    if !found then
      for e in unindexed do
        if ← elemTry (evalTactic (← `(tactic| exact $e))) then
          found := true; break
        if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $e))) recur) then
          found := true; break
    -- 4. Fallback `.shift`
    if !found then
      if ← elemTry (refineAndSolve
          (evalTactic (← `(tactic| apply Forcing.Tools.HThetaTerm.shift))) recur) then
        found := true
    unless found do
      throwError "htheta_auto: could not synthesize HThetaTerm for:\n{← elemTarget}"

/-- Recursively synthesize `HThetaTerm M θ t` (public backwards-compatible entry point). -/
partial def solveHThetaTerm (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  let (extraIdx, unindexed) ← buildElemExtrasIndex extras
  solveHThetaTermIdx fuel extraIdx unindexed

/-- Close an `HThetaFormula.of_iff` goal directly in `MetaM` without delaborating `pr`. -/
private def assignHThetaOfIff (g : MVarId) (pr : Expr) (simpTac : TacticM Unit) :
    TacticM Bool := do
  let s ← saveState
  try
    let gTy ← instantiateMVars (← g.getType)
    let prTy ← instantiateMVars (← inferType pr)
    if ← isDefEq gTy prTy then
      g.assign pr
      return true
    guard (gTy.isAppOfArity `TopologyByExample.Forcing.Tools.HThetaFormula 4)
    guard (prTy.isAppOfArity `TopologyByExample.Forcing.Tools.HThetaFormula 4)
    let mExpr := gTy.getAppArgs[0]!
    let θExpr := gTy.getAppArgs[2]!
    let qPred := prTy.getAppArgs[3]!
    let pPred := gTy.getAppArgs[3]!
    let hSet ← mkAppM ``TopologyByExample.Forcing.heredCardLtIn #[mExpr, θExpr]
    let envTy ← match (← inferType pPred) with
      | .forallE _ d _ _ => pure d
      | _ => throwError "not a pred"
    let iffTy ← withLocalDecl `ρ .default envTy fun ρFv ↦ do
      let hρTy ← withLocalDecl `i .default (mkConst ``Nat) fun iFv ↦ do
        mkForallFVars #[iFv] (← mkAppM ``Membership.mem #[hSet, mkApp ρFv iFv])
      withLocalDecl `hρ .default hρTy fun hρFv ↦ do
        let iff ← mkAppM ``Iff #[mkApp qPred ρFv, mkApp pPred ρFv]
        mkForallFVars #[ρFv, hρFv] iff
    let iffMv ← mkFreshExprMVar iffTy
    setGoals [iffMv.mvarId!]
    simpTac
    unless (← getGoals).isEmpty do throwError "iff not closed"
    let res ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula.of_iff
      #[pr, ← instantiateMVars iffMv]
    setGoals [g]
    if ← isDefEq (← g.getType) (← inferType res) then
      g.assign res
      return true
    restoreState s
    return false
  catch _ =>
    restoreState s
    return false

/-- Build an `HThetaFormula M θ (fun ρ ↦ ForcesD0Rel M φ (tP ρ) (tLe ρ) (tp ρ) env)` via
`HThetaFormula.of_d0f_forces_list` directly in `MetaM` (zero `Term.exprToSyntax`). -/
private def tryForcesHTheta (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) : TacticM Bool := do
  let s ← saveState
  try
    let ty ← elemTarget
    guard (ty.isAppOfArity `TopologyByExample.Forcing.Tools.HThetaFormula 4)
    let mExpr := ty.getAppArgs[0]!
    let θExpr := ty.getAppArgs[2]!
    let pLam ← whnfR ty.getAppArgs[3]!
    let some (hθM, hθReg, hωθ) ← findHThetaHyps mExpr θExpr | return false
    let .lam rn rd rb rbi := pLam | return false
    let (φ, tPLam, tLeLam, tpLam, tsLams, tailLam) ← withLocalDecl rn rbi rd fun ρFv ↦ do
      let body := (rb.instantiate1 ρFv).headBeta
      guard (body.getAppFn.constName? == some `TopologyByExample.Forcing.Tools.ForcesD0Rel)
      let fArgs := body.getAppArgs
      guard (fArgs.size == 7)
      let (heads, tailOpt) ← peelEnvCons fArgs[6]!
      let some tail := tailOpt | throwError "non-envCons env"
      let mut tLams := #[]
      for h in heads do
        tLams := tLams.push (← mkLambdaFVars #[ρFv] h)
      return (fArgs[2]!, ← mkLambdaFVars #[ρFv] fArgs[3]!, ← mkLambdaFVars #[ρFv] fArgs[4]!,
        ← mkLambdaFVars #[ρFv] fArgs[5]!, tLams, ← mkLambdaFVars #[ρFv] tail)
    let zfFnTy ← inferType tpLam
    let solveHT (tLam : Expr) : TacticM (Option Expr) := do
      let htTy ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaTerm #[mExpr, θExpr, tLam]
      let mv ← mkFreshExprMVar htTy
      let prevGs ← getGoals
      setGoals [mv.mvarId!]
      let ok ← elemTry (solveHThetaTermIdx 32 extraIdx unindexed)
      setGoals prevGs
      if ok then return some (← instantiateMVars mv) else return none
    let some tPPr ← solveHT tPLam | return false
    let some tLePr ← solveHT tLeLam | return false
    let some tpPr ← solveHT tpLam | return false
    let some tailPr ← solveHT tailLam | return false
    let mut tsItems : Array (Expr × Expr) := #[]
    for tLam in tsLams do
      let some tPr ← solveHT tLam | return false
      tsItems := tsItems.push (tLam, tPr)
    let pPred ← withLocalDecl `t .default zfFnTy fun tFv ↦ do
      mkLambdaFVars #[tFv]
        (← mkAppM ``TopologyByExample.Forcing.Tools.HThetaTerm #[mExpr, θExpr, tFv])
    let (tsE, tsPr) ← mkForallListProof zfFnTy pPred tsItems
    let pr ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula.of_d0f_forces_list
      #[hθM, hθReg, hωθ, φ, tPPr, tLePr, tpPr, tsE, tsPr, tailPr]
    let g ← getMainGoal
    let rest := (← getGoals).filter (· != g)
    if ← isDefEq (← g.getType) (← inferType pr) then
      g.assign pr
      setGoals rest
      return true
    let ok ← assignHThetaOfIff g pr (evalTactic (← `(tactic|
      intro _ _; simp only [List.map_cons, List.map_nil,
        Tools.envFromList_cons, Tools.envFromList_nil])))
    if ok then
      setGoals rest
      return true
    restoreState s
    return false
  catch _ =>
    restoreState s
    return false

/-- Handle bounded (`bexTerm`, `ballTerm`) and unbounded (`ex`, `all`) quantifiers on
`HThetaFormula M θ` directly in `MetaM` — zero `Term.exprToSyntax`! -/
private def tryHThetaQuant (solveSub : TacticM Unit) (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) : TacticM Bool := do
  let s ← saveState
  try
    let ty ← elemTarget
    guard (ty.isAppOfArity `TopologyByExample.Forcing.Tools.HThetaFormula 4)
    let mExpr := ty.getAppArgs[0]!
    let θExpr := ty.getAppArgs[2]!
    let pLam ← whnfR ty.getAppArgs[3]!
    let hSet ← mkAppM ``TopologyByExample.Forcing.heredCardLtIn #[mExpr, θExpr]
    let .lam rn rd rb rbi := pLam | return false
    let res? ← withLocalDecl rn rbi rd fun ρFv ↦ do
      let body := (rb.instantiate1 ρFv).headBeta
      match body with
      | .forallE xn xd xb xbi =>
        withLocalDecl xn xbi xd fun xFv ↦ do
          let xb := (xb.instantiate1 xFv).headBeta
          match xb with
          | .forallE _ hMem inner _ =>
            if hMem.isAppOfArity ``Membership.mem 5 && hMem.getAppArgs[4]! == xFv then
              let setExpr := hMem.getAppArgs[3]!
              if ← isDefEq setExpr hSet then
                let inner' ← shiftAndBind inner ρFv xFv
                return some (`all, setExpr, ← mkLambdaFVars #[ρFv] inner')
              else if !setExpr.containsFVar xFv.fvarId! then
                let inner' ← shiftAndBind inner ρFv xFv
                return some (`ball, ← mkLambdaFVars #[ρFv] setExpr, ← mkLambdaFVars #[ρFv] inner')
              else return none
            else return none
          | _ => return none
      | _ =>
        if body.isAppOfArity ``Exists 2 then
          let pred := body.getAppArgs[1]!
          let .lam xn xd xb xbi := pred | return none
          withLocalDecl xn xbi xd fun xFv ↦ do
            let xb := (xb.instantiate1 xFv).headBeta
            if xb.isAppOfArity ``And 2 then
              let hMem := xb.getAppArgs[0]!
              let inner := xb.getAppArgs[1]!
              if hMem.isAppOfArity ``Membership.mem 5 && hMem.getAppArgs[4]! == xFv then
                let setExpr := hMem.getAppArgs[3]!
                if ← isDefEq setExpr hSet then
                  let inner' ← shiftAndBind inner ρFv xFv
                  return some (`ex, setExpr, ← mkLambdaFVars #[ρFv] inner')
                else if !setExpr.containsFVar xFv.fvarId! then
                  let inner' ← shiftAndBind inner ρFv xFv
                  return some (`bex, ← mkLambdaFVars #[ρFv] setExpr, ← mkLambdaFVars #[ρFv] inner')
                else return none
              else return none
            else return none
        else return none
    let some (kind, tLam, bLam) := res? | return false
    let g ← getMainGoal
    let rest := (← getGoals).filter (· != g)
    if kind == `ball || kind == `bex then
      let some (hθM, hθReg, _) ← findHThetaHyps mExpr θExpr | return false
      let hθCard ← mkAppM ``And.left #[hθReg]
      let htTy ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaTerm #[mExpr, θExpr, tLam]
      let htMv ← mkFreshExprMVar htTy
      setGoals [htMv.mvarId!]
      solveHThetaTermIdx 32 extraIdx unindexed
      let htPr ← instantiateMVars htMv
      let bTy ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula #[mExpr, θExpr, bLam]
      let bMv ← mkFreshExprMVar bTy
      setGoals [bMv.mvarId!]
      solveSub
      let bPr ← instantiateMVars bMv
      let lemmaName := if kind == `ball then
          ``TopologyByExample.Forcing.Tools.HThetaFormula.ballTerm
        else
          ``TopologyByExample.Forcing.Tools.HThetaFormula.bexTerm
      let pr ← mkAppM lemmaName #[hθM, hθCard, htPr, bPr]
      setGoals [g]
      if ← isDefEq (← g.getType) (← inferType pr) then
        g.assign pr
        setGoals rest
        return true
      let ok ← assignHThetaOfIff g pr (evalTactic (← `(tactic|
        intro _ _; simp only [Forcing.envCons_zero, Forcing.envCons_succ])))
      if ok then
        setGoals rest
        return true
      restoreState s
      return false
    else
      let bTy ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula #[mExpr, θExpr, bLam]
      let bMv ← mkFreshExprMVar bTy
      setGoals [bMv.mvarId!]
      solveSub
      let bPr ← instantiateMVars bMv
      let lemmaName := if kind == `all then
          ``TopologyByExample.Forcing.Tools.HThetaFormula.all
        else
          ``TopologyByExample.Forcing.Tools.HThetaFormula.ex
      let pr ← mkAppM lemmaName #[bPr]
      setGoals [g]
      if ← isDefEq (← g.getType) (← inferType pr) then
        g.assign pr
        setGoals rest
        return true
      let ok ← assignHThetaOfIff g pr (evalTactic (← `(tactic|
        intro _ _; simp only [Forcing.envCons_zero, Forcing.envCons_succ])))
      if ok then
        setGoals rest
        return true
      restoreState s
      return false
  catch _ =>
    restoreState s
    return false

/-- Recursively synthesize `HThetaFormula M θ P` with structural-connective-first ordering
and O(1) head-symbol dispatch. -/
private partial def solveHThetaFormulaIdx (fuel : Nat) (extraIdx : ElemCandIndex)
    (unindexed : Array (TSyntax `term)) (rawExtras : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "htheta_auto: HThetaFormula depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    elemSimpHead
    let ty ← elemTarget
    if ty.getAppFn.constName? == some `TopologyByExample.Forcing.Tools.HThetaTerm then
      solveHThetaTermIdx (fuel - 1) extraIdx unindexed
      continue
    let recur := solveHThetaFormulaIdx (fuel - 1) extraIdx unindexed rawExtras
    let recurTerm := solveHThetaTermIdx (fuel - 1) extraIdx unindexed
    let side := do let _ ← closeHThetaSide
    let body? ← peekUnaryBodyExpr? ty
    let head? := body?.bind (·.getAppFn.constName?)
    -- 1. Structural connectives & quantifiers FIRST (before probing any lemmas!)
    let structuralOk ← match body? with
      | some body =>
        match body.getAppFn.constName? with
        | some ``True =>
          elemTry (evalTactic (← `(tactic| exact Forcing.Tools.HThetaFormula.top)))
        | some ``False =>
          elemTry (evalTactic (← `(tactic| exact Forcing.Tools.HThetaFormula.bot)))
        | some ``Not =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine Forcing.Tools.HThetaFormula.not ?_))) recur)
        | some ``Ne => elemFirst [
            do evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.neVar _ _)),
            refineAndSolve (evalTactic (← `(tactic|
              refine Forcing.Tools.HThetaFormula.ne ?_ ?_))) recurTerm
          ]
        | some ``And =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine Forcing.Tools.HThetaFormula.and ?_ ?_))) recur)
        | some ``Or =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine Forcing.Tools.HThetaFormula.or ?_ ?_))) recur)
        | some ``Iff =>
          elemTry (refineAndSolve (evalTactic (← `(tactic|
            with_reducible refine Forcing.Tools.HThetaFormula.iff ?_ ?_))) recur)
        | some ``Exists => elemFirst [
            do unless ← tryHThetaQuant recur extraIdx unindexed do throwError "not HTheta quant",
            refineAndSolveEach (evalTactic (← `(tactic|
              refine Forcing.Tools.HThetaFormula.bexTerm ?_ ?_ ?_ ?_)))
              [side, side, recurTerm, recur],
            refineAndSolveEach (evalTactic (← `(tactic|
              refine Forcing.Tools.HThetaFormula.bex ?_ ?_ _ ?_))) [side, side, recur],
            refineAndSolve (evalTactic (← `(tactic|
              refine Forcing.Tools.HThetaFormula.ex ?_))) recur
          ]
        | _ =>
          if elemIsArrowSafe body then
            elemTry (refineAndSolve (evalTactic (← `(tactic|
              with_reducible refine Forcing.Tools.HThetaFormula.imp ?_ ?_))) recur)
          else if body.isForall then
            elemFirst [
              do unless ← tryHThetaQuant recur extraIdx unindexed do throwError "not HTheta quant",
              refineAndSolveEach (evalTactic (← `(tactic|
                refine Forcing.Tools.HThetaFormula.ballTerm ?_ ?_ ?_ ?_)))
                [side, side, recurTerm, recur],
              refineAndSolveEach (evalTactic (← `(tactic|
                refine Forcing.Tools.HThetaFormula.ball ?_ ?_ _ ?_))) [side, side, recur],
              refineAndSolve (evalTactic (← `(tactic|
                refine Forcing.Tools.HThetaFormula.all ?_))) recur
            ]
          else pure false
      | none => pure false
    if structuralOk then continue
    -- 2. Built-in atomic relations dispatched strictly by head constant
    let atomicOk ← match head? with
      | some `TopologyByExample.Forcing.Tools.ForcesD0Rel =>
        elemFirst [
          do unless ← tryForcesHTheta extraIdx unindexed do throwError "not ForcesD0Rel",
          refineAndSolve (evalTactic (← `(tactic|
            refine (Forcing.Tools.HThetaFormula.of_d0f_forces ?_ ?_ ?_ _).reindex _))) side
        ]
      | some `TopologyByExample.Forcing.Tools.D0F.Forces =>
        refineAndSolve (evalTactic (← `(tactic|
          refine (Forcing.Tools.HThetaFormula.of_d0f_forces ?_ ?_ ?_ _).reindex _))) side
        |> elemTry
      | some `TopologyByExample.Forcing.ForcesMem |
        some `TopologyByExample.Forcing.Tools.ForcesMemRel =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_forcesMem ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_)))
          [side, side, side, recurTerm])
      | some `TopologyByExample.Forcing.ForcesEq |
        some `TopologyByExample.Forcing.Tools.ForcesEqRel =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_forcesEq ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_)))
          [side, side, side, recurTerm])
      | some `TopologyByExample.Forcing.ForcingPoset.Le =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_poset_le ?_ ?_ ?_ ?_ ?_)))
          [side, side, recurTerm])
      | some `TopologyByExample.Forcing.ForcingPoset.Compat =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_poset_compat ?_ ?_ ?_ ?_ ?_ ?_)))
          [side, side, recurTerm])
      | some ``Membership.mem => elemFirst [
          do evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.memVar _ _)),
          refineAndSolve (evalTactic (← `(tactic|
            refine Forcing.Tools.HThetaFormula.mem ?_ ?_))) recurTerm
        ]
      | some ``Eq => elemFirst [
          do evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.eqVar _ _)),
          refineAndSolve (evalTactic (← `(tactic|
            refine Forcing.Tools.HThetaFormula.eq ?_ ?_))) recurTerm
        ]
      | some ``HasSubset.Subset | some ``LE.le =>
        elemTry (refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.sub ?_ ?_ ?_ ?_)))
          [side, side, recurTerm])
      | _ => pure false
    if atomicOk then continue
    -- 3. Head-filtered extras
    let mut found := false
    for c in extraIdx.lookup head? do
      if c.targetHead == `TopologyByExample.Forcing.Tools.HThetaFormula then
        if ← elemTry (evalTactic (← `(tactic| exact $(c.stx)))) then
          found := true; break
        if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $(c.stx)))) recur) then
          found := true; break
    if !found then
      for e in unindexed do
        if ← elemTry (evalTactic (← `(tactic| exact $e))) then
          found := true; break
        if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $e))) recur) then
          found := true; break
    if found then continue
    -- 4. Fallback: lift `PureDelta0` or `PureFormula`
    let ok ← elemFirst [
      do
        evalTactic (← `(tactic| refine Forcing.Tools.htheta_of_pureDelta0 ?_ ?_ ?_))
        side; side
        let env ← getEnv
        let mut regD0 := #[]
        for n in getZFFormulas env do
          let some ci := env.find? n | continue
          let isD0 ← forallTelescopeReducing ci.type fun _ body ↦
            pure (body.getAppFn.constName? == some `TopologyByExample.Forcing.PureDelta0)
          if isD0 then regD0 := regD0.push (elemCIdent n)
        solveD0 32 rawExtras regD0,
      do
        evalTactic (← `(tactic| refine Forcing.Tools.htheta_of_pureFormula ?_ ?_ ?_))
        side; side
        let env ← getEnv
        let mut regPF := #[]
        let mut regD0 := #[]
        for n in getZFFormulas env do
          let some ci := env.find? n | continue
          let head? ← forallTelescopeReducing ci.type fun _ body ↦ pure body.getAppFn.constName?
          if head? == some `TopologyByExample.Forcing.PureFormula then
            regPF := regPF.push (elemCIdent n)
          if head? == some `TopologyByExample.Forcing.PureDelta0 then
            regD0 := regD0.push (elemCIdent n)
        solvePF 32 rawExtras regPF regD0
    ]
    unless ok do
      throwError "htheta_auto: could not synthesize HThetaFormula for:\n{← elemTarget}"

/-- Recursively synthesize `HThetaFormula M θ P` (public backwards-compatible entry point). -/
partial def solveHThetaFormula (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  let (extraIdx, unindexed) ← buildElemExtrasIndex extras
  solveHThetaFormulaIdx fuel extraIdx unindexed extras

/-- Synthesize `HThetaFormula M θ` or `HThetaTerm M θ` goals. -/
syntax (name := hthetaAutoTac) "htheta_auto" ("[" term,* "]")? : tactic

/-- Elaborator for `htheta_auto`. -/
@[tactic hthetaAutoTac]
def evalHThetaAuto : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| htheta_auto) => #[]
    | `(tactic| htheta_auto [$xs,*]) => xs.getElems
    | _ => #[]
  solveHThetaFormula 64 extras

/-! ### 4. `elem_witness` and `elem_sep_mem` -/

/-- Find an `IsElemSubmodel (heredCardLtIn M θ) N` proof in local context. -/
private def findElemSubmodel (N : Expr) : MetaM (Option (Expr × Expr × Expr)) := do
  let lctx ← getLCtx
  for decl in lctx do
    if !decl.isImplementationDetail then
      let dty ← whnfR (← instantiateMVars decl.type)
      if dty.isAppOfArity `TopologyByExample.Forcing.IsElemSubmodel 2 then
        let args := dty.getAppArgs
        if (← isDefEq args[1]! N) &&
            args[0]!.getAppFn.constName? == some `TopologyByExample.Forcing.heredCardLtIn then
          let hArgs := args[0]!.getAppArgs
          if hArgs.size ≥ 3 then
            return some (decl.toExpr, hArgs[0]!, hArgs[hArgs.size - 1]!)
      if dty.isAppOfArity `TopologyByExample.Forcing.IsCountableElemSubmodel 3 then
        let args := dty.getAppArgs
        if (← isDefEq args[1]! N) &&
            args[2]!.getAppFn.constName? == some `TopologyByExample.Forcing.heredCardLtIn then
          let hArgs := args[2]!.getAppArgs
          if hArgs.size ≥ 3 then
            let hEl := mkProj `And 1 (mkProj `And 1 decl.toExpr)
            return some (hEl, hArgs[0]!, hArgs[hArgs.size - 1]!)
  return none

/-- Close `∃ x ∈ N, Q x` by abstracting free `∈ N` parameters into `l : List ZFSet`,
applying `elem_witness_of_HTheta`, and discharging `HThetaFormula` via `htheta_auto`. -/
syntax (name := elemWitnessTac) "elem_witness" ("[" term,* "]")? ("using" term)? : tactic

/-- Elaborator for `elem_witness`. -/
@[tactic elemWitnessTac]
def evalElemWitness : Tactic := fun stx ↦ withMainContext do
  let (extras, witOpt) := match stx with
    | `(tactic| elem_witness) => (#[], none)
    | `(tactic| elem_witness [$xs,*]) => (xs.getElems, none)
    | `(tactic| elem_witness using $w) => (#[], some w)
    | `(tactic| elem_witness [$xs,*] using $w) => (xs.getElems, some w)
    | _ => (#[], none)
  let ty ← elemTarget
  guard (ty.isAppOfArity ``Exists 2)
  let pred := ty.getAppArgs[1]!
  let .lam xn xd xb xbi := pred | throwError "elem_witness: expected ∃ x ∈ N, Q x"
  withLocalDecl xn xbi xd fun xFv ↦ do
    let body := xb.instantiate1 xFv
    guard (body.isAppOfArity ``And 2)
    let hMemN := body.getAppArgs[0]!
    let qExpr := body.getAppArgs[1]!
    guard (hMemN.isAppOfArity ``Membership.mem 5)
    let nExpr := hMemN.getAppArgs[3]!
    let some (hEl, mExpr, θExpr) ← findElemSubmodel nExpr
      | throwError "elem_witness: no IsElemSubmodel (heredCardLtIn M θ) N found in context"
    let some (hθM, hθReg, hωθ) ← findHThetaHyps mExpr θExpr
      | throwError "elem_witness: missing hθM / hθReg / hωθ hypotheses in context"
    let accRef ← IO.mkRef (#[] : Array (Expr × Expr))
    collectParams qExpr #[xFv] nExpr accRef
    let params ← accRef.get
    let pLamN ← withLocalDecl `x .default xd fun zFv ↦ do
      mkLambdaFVars #[zFv] (← mkAppM ``Membership.mem #[nExpr, zFv])
    let (_lExpr, hlPr) ← mkForallListProof xd pLamN params
    let envTy ← mkArrow (mkConst ``Nat) xd
    let rLam ← withLocalDecl `ρ .default envTy fun ρFv ↦ do
      let mut qCur := qExpr
      for i in [:params.size] do
        qCur := replaceExpr qCur params[i]!.1 (mkApp ρFv (mkNatLit (i + 1)))
      qCur := replaceExpr qCur xFv (mkApp ρFv (mkNatLit 0))
      mkLambdaFVars #[ρFv] qCur
    let curG ← getMainGoal
    let (extraIdx, unindexed) ← buildElemExtrasIndex extras
    let hR_ty ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula #[mExpr, θExpr, rLam]
    let hR_mv ← mkFreshExprMVar hR_ty
    setGoals [hR_mv.mvarId!]
    solveHThetaFormulaIdx 64 extraIdx unindexed extras
    let hR_pr ← instantiateMVars hR_mv
    let hNneTy ← withLocalDecl `a .default xd fun aFv ↦ do
      mkAppM ``Exists #[← mkLambdaFVars #[aFv] (← mkAppM ``Membership.mem #[nExpr, aFv])]
    let hNne ← if params.size > 0 then
        mkAppM ``Exists.intro #[params[0]!.1, params[0]!.2]
      else
        match ← tryCloseMem hNneTy with
        | some pr => pure pr
        | none => throwError "elem_witness: could not prove ∃ a, a ∈ N"
    let hSet ← mkAppM ``TopologyByExample.Forcing.heredCardLtIn #[mExpr, θExpr]
    let hexTy ← withLocalDecl `x .default xd fun wFv ↦ do
      let qW := replaceExpr qExpr xFv wFv
      let bodyW ← mkAppM ``And #[← mkAppM ``Membership.mem #[hSet, wFv], qW]
      mkAppM ``Exists #[← mkLambdaFVars #[wFv] bodyW]
    let hexMv ← mkFreshExprMVar hexTy
    let pr ← mkAppM ``TopologyByExample.Forcing.Tools.elem_witness_of_HTheta
      #[hθM, hθReg, hωθ, hEl, hR_pr, hlPr, hNne, hexMv]
    setGoals [curG]
    let rest := (← getGoals).filter (· != curG)
    if ← isDefEq (← curG.getType) (← inferType pr) then
      curG.assign pr
      setGoals (hexMv.mvarId! :: rest)
    else
      let gEq ← mkFreshExprMVar (← curG.getType)
      setGoals [gEq.mvarId!]
      let prStx ← Term.exprToSyntax pr
      evalTactic (← `(tactic|
        simpa only [Forcing.envCons_zero, Forcing.envCons_succ, Forcing.envOfList,
          List.getD_cons_zero, List.getD_cons_succ] using $prStx))
      curG.assign (← instantiateMVars gEq)
      setGoals (hexMv.mvarId! :: rest)
    if let some w := witOpt then
      elemOnMain (evalTactic (← `(tactic| exact $w)))

/-- Close `ZFSet.sep P A ∈ N` by abstracting free `∈ N` parameters into `l : List ZFSet`,
applying `elem_sep_mem_of_HTheta_def`, and discharging `HThetaFormula` and `Definable1`. -/
syntax (name := elemSepMemTac) "elem_sep_mem" ("[" term,* "]")? : tactic

/-- Elaborator for `elem_sep_mem`. -/
@[tactic elemSepMemTac]
def evalElemSepMem : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| elem_sep_mem) => #[]
    | `(tactic| elem_sep_mem [$xs,*]) => xs.getElems
    | _ => #[]
  let ty ← elemTarget
  guard (ty.isAppOfArity ``Membership.mem 5)
  let nExpr := ty.getAppArgs[3]!
  let sepExpr := ty.getAppArgs[4]!
  guard (sepExpr.getAppFn.constName? == some ``ZFSet.sep)
  let sArgs := sepExpr.getAppArgs
  guard (sArgs.size ≥ 2)
  let pPred := sArgs[sArgs.size - 2]!
  let aExpr := sArgs[sArgs.size - 1]!
  let some hAN ← proveMemSet? aExpr nExpr
    | throwError "elem_sep_mem: could not prove {aExpr} ∈ {nExpr}"
  let some (hEl, mExpr, θExpr) ← findElemSubmodel nExpr
    | throwError "elem_sep_mem: no IsElemSubmodel (heredCardLtIn M θ) N found in context"
  let some (hθM, hθReg, hωθ) ← findHThetaHyps mExpr θExpr
    | throwError "elem_sep_mem: missing hθM / hθReg / hωθ hypotheses in context"
  let .lam xn xd xb xbi := pPred | throwError "elem_sep_mem: expected ZFSet.sep (fun x ↦ ...) A"
  withLocalDecl xn xbi xd fun xFv ↦ do
    let qExpr := xb.instantiate1 xFv
    let accRef ← IO.mkRef (#[] : Array (Expr × Expr))
    collectParams qExpr #[xFv] nExpr accRef
    let params ← accRef.get
    let pLamN ← withLocalDecl `x .default xd fun zFv ↦ do
      mkLambdaFVars #[zFv] (← mkAppM ``Membership.mem #[nExpr, zFv])
    let (lExpr, hlPr) ← mkForallListProof xd pLamN params
    let envTy ← mkArrow (mkConst ``Nat) xd
    let rLam ← withLocalDecl `ρ .default envTy fun ρFv ↦ do
      let mut qCur := qExpr
      for i in [:params.size] do
        qCur := replaceExpr qCur params[i]!.1 (mkApp ρFv (mkNatLit (i + 1)))
      qCur := replaceExpr qCur xFv (mkApp ρFv (mkNatLit 0))
      mkLambdaFVars #[ρFv] qCur
    let curG ← getMainGoal
    let (extraIdx, unindexed) ← buildElemExtrasIndex extras
    let hR_ty ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula #[mExpr, θExpr, rLam]
    let hR_mv ← mkFreshExprMVar hR_ty
    setGoals [hR_mv.mvarId!]
    solveHThetaFormulaIdx 64 extraIdx unindexed extras
    let hR_pr ← instantiateMVars hR_mv
    let hDef_ty ← mkAppM ``TopologyByExample.Forcing.Definable1 #[mExpr, pPred]
    let hDef_mv ← mkFreshExprMVar hDef_ty
    setGoals [hDef_mv.mvarId!]
    solveZFDefIdx 64 extraIdx unindexed extras
    let hDef_pr ← instantiateMVars hDef_mv
    let heTy ← withLocalDecl `x .default xd fun yFv ↦ do
      let memA ← mkAppM ``Membership.mem #[aExpr, yFv]
      let lhs := mkApp rLam (← mkAppM ``TopologyByExample.Forcing.envCons
        #[yFv, ← mkAppM ``TopologyByExample.Forcing.envOfList #[lExpr]])
      let rhs := mkApp pPred yFv
      mkForallFVars #[yFv] (← mkArrow memA (← mkAppM ``Iff #[lhs, rhs]))
    let heMv ← mkFreshExprMVar heTy
    setGoals [heMv.mvarId!]
    evalTactic (← `(tactic|
      intro _x _hx;
      simp only [Forcing.envCons_zero, Forcing.envCons_succ, Forcing.envOfList,
        List.getD_cons_zero, List.getD_cons_succ];
      try rfl))
    let hePr ← instantiateMVars heMv
    let pr ← mkAppM ``TopologyByExample.Forcing.Tools.elem_sep_mem_of_HTheta_def
      #[hθM, hθReg, hωθ, hEl, hAN, hR_pr, hDef_pr, lExpr, hlPr, hePr]
    setGoals [curG]
    curG.assign pr

end TopologyByExample.Forcing.FormulaMeta
