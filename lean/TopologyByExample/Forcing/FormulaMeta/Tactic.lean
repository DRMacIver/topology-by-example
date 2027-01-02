/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Apply
public import TopologyByExample.Forcing.FormulaMeta.Attr
public meta import Lean.Elab.Tactic
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Automated `MetaM` synthesis tactics for ZF definability

Provides four genuine Lean 4 `MetaM` elaborator tactics (not fixed-arity
`macro_rules`) that track De Bruijn indices (including arbitrary symbolic
`Nat` expressions such as `ρ w`, `ρ D`, `ρ (a + 1)`), flatten terms,
dispatch structurally on connectives/quantifiers before probing lemmas,
filter `@[zf_formula]` / `@[zf_term]` candidates by head constant name,
and handle optional extra lemma lists `[h₁, h₂, ...]`:

- `pure_delta0`: synthesizes `PureDelta0 (fun ρ ↦ ...)`.
- `pure_formula`: synthesizes `PureFormula (fun T ρ ↦ ...)`.
- `uform_auto`: synthesizes `TreePoset.Uniform (fun V _ ρ ↦ ...)` and
  `CaptureFormula.Term (fun V _ ρ ↦ ...)`.
- `zf_sentence`: synthesizes closed `ZFFormula.IsSentence` existence proofs
  via `uniform_toSentence` or `pureFormula_toSentence` and `closeAll`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
The use of the shared definability lemmas was added by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

open TransitiveModel

/-- Bounded equality against a possibly nested `ZFSet.pair` term. -/
theorem d0_eq_pair_nested (p : ℕ) {A B : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hA : PureDelta0 fun ρ ↦ ρ 1 = A (fun i ↦ ρ (i + 2)))
    (hB : PureDelta0 fun ρ ↦ ρ 0 = B (fun i ↦ ρ (i + 2))) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ p = ZFSet.pair (A ρ) (B ρ) :=
  (PureDelta0.bex_pair p (hA.and hB)).of_iff fun ρ ↦
    ⟨fun ⟨x, y, hp, hx, hy⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at hx hy
        rw [hp, hx, hy],
     fun hp ↦ ⟨A ρ, B ρ, hp, rfl, rfl⟩⟩

end TopologyByExample.Forcing.FormulaMeta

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

/-- Return `true` if `e` contains a beta-redex `(fun x ↦ b) a`. -/
private def hasBetaRedex (e : Expr) : Bool :=
  (e.find? fun s ↦ match s with | .app (.lam ..) _ => true | _ => false).isSome

/-- Return `true` if `e` contains `Function.comp` or `envCons`. -/
private def hasEnvRedex (e : Expr) : Bool :=
  (e.find? fun s ↦ match s.constName? with
    | some ``Function.comp | some ``TopologyByExample.Forcing.envCons => true
    | _ => false).isSome

/-- Unfold/beta-reduce the main goal target only when a redex is actually present. -/
private def simplifyHead : TacticM Unit := do
  let g ← getMainGoal
  let ty ← instantiateMVars (← g.getType)
  if hasBetaRedex ty then
    let _ ← tryTactic (evalTactic (← `(tactic| beta_reduce)))
    let ty' ← instantiateMVars (← (← getMainGoal).getType)
    if hasEnvRedex ty' then
      let _ ← tryTactic (evalTactic (← `(tactic| dsimp only [Function.comp_def,
        envCons_zero, envCons_succ])))
  else if hasEnvRedex ty then
    let _ ← tryTactic (evalTactic (← `(tactic| dsimp only [Function.comp_def,
      envCons_zero, envCons_succ])))

/-- Get the current main goal target type after stripping `mdata` and beta-reducing. -/
private def mainTarget : TacticM Expr := do
  let g ← getMainGoal
  let ty ← instantiateMVars (← g.getType)
  return ty.consumeMData.headBeta

/-- Formulas and terms are indexed by the head symbol of their body.
The same index serves the general version and the ZFC abbreviations.
Application still unifies the background hypothesis with that of the goal. -/
private def indexHead : Name → Name
  | `TopologyByExample.Forcing.TreePoset.UniformOver =>
    `TopologyByExample.Forcing.TreePoset.Uniform
  | `TopologyByExample.Forcing.CaptureFormula.TermOver =>
    `TopologyByExample.Forcing.CaptureFormula.Term
  | n => n

/-- Check whether `e` is a `Uniform` goal. -/
private def isUniformGoal (ty : Expr) : Bool :=
  ty.getAppFn.constName?.map indexHead == some `TopologyByExample.Forcing.TreePoset.Uniform

/-- Check whether `e` is a `CaptureFormula.Term` goal. -/
private def isTermGoal (ty : Expr) : Bool :=
  ty.getAppFn.constName?.map indexHead == some `TopologyByExample.Forcing.CaptureFormula.Term

/-- Check whether `e` is a `PureDelta0` goal. -/
private def isPureDelta0Goal (ty : Expr) : Bool :=
  ty.getAppFn.constName? == some `TopologyByExample.Forcing.PureDelta0

/-- Check whether `e` is a `PureFormula` goal. -/
private def isPureFormulaGoal (ty : Expr) : Bool :=
  ty.getAppFn.constName? == some `TopologyByExample.Forcing.PureFormula

/-- Extract the body `P` of `PureDelta0 (fun ρ ↦ P)`, `PureFormula (fun T ρ ↦ P)`,
or `Uniform (fun V _ ρ ↦ P)` without opening unnecessary `whnf`. -/
private def extractLambdaBody (ty : Expr) (skip : Nat) : MetaM (Option Expr) := do
  let some arg := ty.consumeMData.getAppArgs.back? | return none
  let mut e := arg.consumeMData
  for _ in [:skip] do
    match e with
    | .lam _ _ b _ => e := b.consumeMData
    | _ =>
      let e' := (← whnfR e).consumeMData
      match e' with
      | .lam _ _ b _ => e := b.consumeMData
      | _ => return none
  return some e.consumeMData

/-- True when `e` is a non-dependent arrow `A → B` (safe even when `e` still contains
loose bvars from outer lambdas such as `V`, `T`, or `ρ`). -/
private def isArrowSafe (e : Expr) : Bool :=
  match e with
  | .forallE _ _ b _ => !b.hasLooseBVar 0
  | _ => false

/-- Extract the body head constant name (if any) of a predicate/term goal type. -/
private def extractBodyHead (ty : Expr) (skip : Nat) : MetaM (Option Name) := do
  let some body ← extractLambdaBody ty skip | return none
  return body.headBeta.getAppFn.constName?

/-- Build a syntax identifier for a constant name, avoiding hygiene surprises. -/
private def mkCIdent (n : Name) : TSyntax `term :=
  mkIdentFrom Syntax.missing n

/-! ### Head-symbol candidate indexing -/

/-- Pre-inspected candidate metadata for O(1) head-symbol dispatch. -/
private structure CandidateInfo where
  stx : TSyntax `term
  targetHead : Name
  bodyHead : Name
  arity : Nat

/-- Map from body head constant name (`Name.anonymous` = wildcard) to candidates. -/
private abbrev CandidateIndex := Std.HashMap Name (Array CandidateInfo)

/-- Insert a candidate into a `CandidateIndex`. -/
private def CandidateIndex.insertInfo (idx : CandidateIndex) (info : CandidateInfo) :
    CandidateIndex :=
  let arr := idx.getD info.bodyHead #[]
  idx.insert info.bodyHead (arr.push info)

/-- Retrieve candidates matching `head?` (plus wildcards in `Name.anonymous`). -/
private def CandidateIndex.lookup (idx : CandidateIndex) (head? : Option Name) :
    Array CandidateInfo :=
  let specific := match head? with
    | some h => if h.isAnonymous then #[] else idx.getD h #[]
    | none => #[]
  let wild := idx.getD .anonymous #[]
  specific ++ wild

/-- Number of leading lambdas to peel for a given definability target head. -/
private def targetSkip : Name → Nat
  | `TopologyByExample.Forcing.PureDelta0 => 1
  | `TopologyByExample.Forcing.PureFormula => 2
  | `TopologyByExample.Forcing.TreePoset.Uniform => 3
  | `TopologyByExample.Forcing.CaptureFormula.Term => 3
  | _ => 0

/-- Extract `(targetHead, bodyHead, explicitArity)` from a lemma type. -/
private def inspectType (ty : Expr) : MetaM (Option (Name × Name × Nat)) := do
  forallTelescopeReducing ty fun xs body ↦ do
    let some targetHead := body.getAppFn.constName? | return none
    let targetHead := indexHead targetHead
    let skip := targetSkip targetHead
    if skip == 0 then return none
    let bodyHead := (← extractBodyHead body skip).getD .anonymous
    let mut explicitCount := 0
    for x in xs do
      if (← x.fvarId!.getDecl).binderInfo.isExplicit then
        explicitCount := explicitCount + 1
    return some (targetHead, bodyHead, explicitCount)

/-- Inspect a constant name in the environment (no elaboration needed). -/
private def inspectConst? (n : Name) : MetaM (Option CandidateInfo) := do
  let some ci := (← getEnv).find? n | return none
  let some (targetHead, bodyHead, arity) ← inspectType ci.type | return none
  return some { stx := mkCIdent n, targetHead, bodyHead, arity }

/-- Inspect a user-supplied syntax term once upfront (isolated message log). -/
private def inspectExtra? (c : TSyntax `term) : TacticM (Option CandidateInfo) := do
  let s ← saveState
  let prevMsgs ← Core.getMessageLog
  Core.setMessageLog {}
  try
    let info ← withAssignableSyntheticOpaque do
      let e ← Term.elabTerm c none
      let ty ← inferType e
      inspectType ty
    Core.setMessageLog prevMsgs
    restoreState s
    return info.map fun (targetHead, bodyHead, arity) ↦
      { stx := c, targetHead, bodyHead, arity }
  catch _ =>
    Core.setMessageLog prevMsgs
    restoreState s
    return none

/-- Build a head-indexed map of registered `@[zf_formula]` lemmas matching `head`. -/
private def buildFormulaIndex (head : Name) : MetaM CandidateIndex := do
  let env ← getEnv
  let mut idx : CandidateIndex := {}
  for n in getZFFormulas env do
    if let some info ← inspectConst? n then
      if info.targetHead == head then
        idx := idx.insertInfo info
  return idx

/-- Build a head-indexed map of registered `@[zf_term]` lemmas matching `CaptureFormula.Term`. -/
private def buildTermIndex : MetaM CandidateIndex := do
  let env ← getEnv
  let mut idx : CandidateIndex := {}
  for n in getZFTerms env do
    if let some info ← inspectConst? n then
      if info.targetHead == `TopologyByExample.Forcing.CaptureFormula.Term then
        idx := idx.insertInfo info
  return idx

/-- Build a `CandidateIndex` from user-supplied extra lemma terms (inspected once). -/
private def buildExtrasIndex (extras : Array (TSyntax `term)) :
    TacticM (CandidateIndex × Array (TSyntax `term)) := do
  let mut idx : CandidateIndex := {}
  let mut unindexed := #[]
  for e in extras do
    if let some info ← inspectExtra? e then
      idx := idx.insertInfo info
    else
      unindexed := unindexed.push e
  return (idx, unindexed)

/-- Build a `CandidateIndex` from pre-converted syntax identifiers (used by legacy
public `solveD0` / `solvePF` / `solveUForm` entry points). -/
private def buildIndexFromStx (stxs : Array (TSyntax `term)) : TacticM CandidateIndex := do
  let mut idx : CandidateIndex := {}
  for s in stxs do
    let name := s.raw.getId
    if !name.isAnonymous then
      if let some info ← inspectConst? name then
        idx := idx.insertInfo { info with stx := s }
        continue
    if let some info ← inspectExtra? s then
      idx := idx.insertInfo info
  return idx

/-- Try applying a `Uniform` candidate (already head-filtered!). -/
private def tryApplyUniformCandidate (c : TSyntax `term) (solveSub : TacticM Unit) :
    TacticM Bool := do
  let arities : List (TSyntax `term → TacticM Unit) := [
    fun c ↦ do evalTactic (← `(tactic| with_reducible exact $c)),
    fun c ↦ do evalTactic (← `(tactic| with_reducible refine $c)),
    fun c ↦ do
      evalTactic (← `(tactic| uapp $c))
      solveSub,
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

/-- Try applying a `CaptureFormula.Term` candidate using its inspected explicit arity. -/
private def tryApplyTermCandidate (info : CandidateInfo) (solveSub : TacticM Unit) :
    TacticM Bool := do
  if info.targetHead != `TopologyByExample.Forcing.CaptureFormula.Term then
    return false
  let c := info.stx
  let attempts : List (TacticM Unit) :=
    match info.arity with
    | 0 => [
        do evalTactic (← `(tactic| with_reducible exact $c)),
        do
          evalTactic (← `(tactic| uapp $c))
          solveSub]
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

/-- Try applying a `PureDelta0` or `PureFormula` candidate (already head-filtered!). -/
private def tryApplySimpleCandidate (c : TSyntax `term) (solveSub : TacticM Unit) :
    TacticM Bool := do
  firstOk [
    do evalTactic (← `(tactic| with_reducible exact $c)),
    do
      evalTactic (← `(tactic| with_reducible apply $c))
      solveSub
  ]

/-- Apply a constant `PureDelta0` candidate, instantiating leading `ℕ` index arguments via
`forallMetaTelescopeReducing` (handles e.g. `pureDelta0_isConsFinSeq w A x s s'`). -/
private def tryApplyD0Candidate (info : CandidateInfo) (solveSub : TacticM Unit) :
    TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let rest := (← getGoals).filter (· != g)
    let name := info.stx.raw.getId
    if name.isAnonymous then throwError "not const"
    let e ← mkConstWithFreshMVarLevels name
    let (mvars, _, concl) ← forallMetaTelescopeReducing (← inferType e)
    unless ← isDefEq (← g.getType) concl do throwError "unify failed"
    g.assign (mkAppN e mvars)
    let mut subGoals := []
    for mv in mvars do
      if !(← mv.mvarId!.isAssigned) then
        let mty ← instantiateMVars (← mv.mvarId!.getType)
        if isPureDelta0Goal mty then
          subGoals := subGoals ++ [mv.mvarId!]
        else
          throwError "unassigned non-d0 arg"
    setGoals (subGoals ++ rest)
    if !subGoals.isEmpty then solveSub
    return true
  catch _ =>
    restoreState s
    return false

/-! ### Symbolic `Nat` index shifting and `MetaM` De Bruijn abstraction -/

/-- Extract a raw `Nat` literal (handling `OfNat.ofNat` and `Nat.zero` without heavy `whnf`). -/
private def fastNatLit? (e : Expr) : Option Nat :=
  match e.rawNatLit? with
  | some k => some k
  | none =>
    if e.isAppOfArity ``Nat.zero 0 then some 0
    else if e.isAppOfArity ``OfNat.ofNat 3 then
      e.getAppArgs[1]!.rawNatLit?
    else none

/-- Build `n + k` cleanly, constant-folding numerals and trailing literal additions
so `w` shifts to `w + 1`, `w + 1` shifts to `w + 2`, and `2` shifts to `3`. -/
private partial def mkNatAdd (n : Expr) (k : Nat) : MetaM Expr := do
  if k == 0 then return n
  let n ← instantiateMVars n
  if let some m := fastNatLit? n then
    return mkNatLit (m + k)
  if n.isAppOfArity ``Nat.succ 1 then
    return ← mkNatAdd n.appArg! (k + 1)
  if n.isAppOfArity ``HAdd.hAdd 6 then
    let args := n.getAppArgs
    if let some m := fastNatLit? (← instantiateMVars args[5]!) then
      return ← mkNatAdd args[4]! (m + k)
  if n.isAppOfArity ``Nat.add 2 then
    let args := n.getAppArgs
    if let some m := fastNatLit? (← instantiateMVars args[1]!) then
      return ← mkNatAdd args[0]! (m + k)
  mkAppM ``HAdd.hAdd #[n, mkNatLit k]

/-- If `idx` is syntactically a successor expression (`k + 1`, `Nat.succ m`, `a + (m + 1)`),
return its predecessor. -/
private def peelSuccNat? (idx : Expr) : MetaM (Option Expr) := do
  let idx ← instantiateMVars idx
  if let some k := fastNatLit? idx then
    if k > 0 then return some (mkNatLit (k - 1)) else return none
  if idx.isAppOfArity ``Nat.succ 1 then
    return some idx.appArg!
  if idx.isAppOfArity ``HAdd.hAdd 6 then
    let args := idx.getAppArgs
    if let some k := fastNatLit? (← instantiateMVars args[5]!) then
      if k > 0 then return some (← mkNatAdd args[4]! (k - 1)) else return none
  if idx.isAppOfArity ``Nat.add 2 then
    let args := idx.getAppArgs
    if let some k := fastNatLit? (← instantiateMVars args[1]!) then
      if k > 0 then return some (← mkNatAdd args[0]! (k - 1)) else return none
  return none

/-- If `e` is `oldρ n` for ANY `Nat` expression `n` (numeral or symbolic: `w`, `D`,
`a + 1`, ...), return `some n`. Also reduces `envCons a r 0` and `envCons a r (m + 1)`. -/
private partial def extractRhoIdx? (e oldρ : Expr) : MetaM (Option Expr) := do
  let e := (← instantiateMVars e).headBeta
  if e.getAppFn.constName? == some ``TopologyByExample.Forcing.envCons &&
      e.getAppArgs.size == 3 then
    let args := e.getAppArgs
    let idx ← instantiateMVars args[2]!
    if fastNatLit? idx == some 0 then
      return ← extractRhoIdx? args[0]! oldρ
    if let some pred ← peelSuccNat? idx then
      return ← extractRhoIdx? (mkApp args[1]! pred) oldρ
  if e.isApp && e.getAppFn == oldρ && e.getAppArgs.size == 1 then
    return some (← instantiateMVars e.getAppArgs[0]!)
  return none

/-- Replace occurrences of `oldρ n` (for arbitrary `Nat` expressions `n`, including
symbolic variables like `w`, `D`, `a + 1`) by `newρ (n + bvars.size)`, bare `oldρ`
(e.g., as tail of `envCons x oldρ`) by `fun i ↦ newρ (i + bvars.size)`, reduce
applied `envCons`, and replace each bound variable in `bvars` (innermost-first:
`bvars[0] ↦ newρ 0, bvars[1] ↦ newρ 1, ...`) inside `e`. -/
private partial def abstractEnv (e : Expr) (oldρ newρ : Expr) (bvars : Array Expr) :
    MetaM Expr := do
  -- Reduce applied `envCons a r 0 ↦ a` and `envCons a r (m + 1) ↦ r m`
  if e.getAppFn.constName? == some ``TopologyByExample.Forcing.envCons &&
      e.getAppArgs.size == 3 then
    let args := e.getAppArgs
    let idx ← instantiateMVars args[2]!
    if fastNatLit? idx == some 0 then
      return ← abstractEnv args[0]! oldρ newρ bvars
    if let some pred ← peelSuccNat? idx then
      return ← abstractEnv (mkApp args[1]! pred) oldρ newρ bvars
  -- Match `oldρ n` for ANY `Nat` expression `n` (numeral OR symbolic)
  if e.isApp then
    let fn := e.getAppFn
    let args := e.getAppArgs
    if fn == oldρ && args.size == 1 then
      let shifted ← mkNatAdd args[0]! bvars.size
      return mkApp newρ shifted
  -- Match bare `oldρ` (e.g., tail of `envCons x oldρ`)
  if e == oldρ then
    if bvars.isEmpty then return newρ
    return ← withLocalDecl `i .default (mkConst ``Nat) fun iFv ↦ do
      let shifted ← mkNatAdd iFv bvars.size
      mkLambdaFVars #[iFv] (mkApp newρ shifted)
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

/-! ### Deterministic quantifier handlers (with symbolic `Nat` indices) -/

/-- Try applying a 1-binder quantifier (`PureDelta0.bex/ball`, `PureFormula.ex/all/bex/ball`)
using deterministic `MetaM` De Bruijn index shifting with full symbolic `Nat` index support. -/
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
        let body := (rb.instantiate1 oldρ).headBeta
        let res? : Option (Option Expr × Expr) ←
          if isForall then
            let .forallE xn xd xb xbi := body | pure none
            withLocalDecl xn xbi xd fun x ↦ do
              let xb := (xb.instantiate1 x).headBeta
              let .forallE _ hMem inner _ := xb | pure none
              if bounded then
                if !hMem.isAppOfArity ``Membership.mem 5 then pure none
                else if hMem.getAppArgs[4]! != x then pure none
                else
                  let setArg := hMem.getAppArgs[3]!
                  match ← extractRhoIdx? setArg oldρ with
                  | none => pure none
                  | some idxExpr =>
                    let inner' ← abstractEnv inner oldρ oldρ #[x]
                    pure (some (some idxExpr, inner'))
              else
                match tFVar? with
                | some tFv =>
                  if !(hMem.isAppOfArity ``Membership.mem 5 &&
                      hMem.getAppArgs[4]! == x && hMem.getAppArgs[3]! == tFv) then
                    pure none
                  else
                    let inner' ← abstractEnv inner oldρ oldρ #[x]
                    pure (some (none, inner'))
                | none =>
                  let inner' ← abstractEnv inner oldρ oldρ #[x]
                  pure (some (none, inner'))
          else
            if !body.isAppOfArity ``Exists 2 then pure none
            else
              let pred := body.getAppArgs[1]!
              let .lam xn xd xb xbi := pred | pure none
              withLocalDecl xn xbi xd fun x ↦ do
                let xb := (xb.instantiate1 x).headBeta
                if !xb.isAppOfArity ``And 2 then pure none
                else
                  let hMem := xb.getAppArgs[0]!
                  let inner := xb.getAppArgs[1]!
                  if bounded then
                    if !hMem.isAppOfArity ``Membership.mem 5 then pure none
                    else if hMem.getAppArgs[4]! != x then pure none
                    else
                      let setArg := hMem.getAppArgs[3]!
                      match ← extractRhoIdx? setArg oldρ with
                      | none => pure none
                      | some idxExpr =>
                        let inner' ← abstractEnv inner oldρ oldρ #[x]
                        pure (some (some idxExpr, inner'))
                  else
                    match tFVar? with
                    | some tFv =>
                      if !(hMem.isAppOfArity ``Membership.mem 5 &&
                          hMem.getAppArgs[4]! == x && hMem.getAppArgs[3]! == tFv) then
                        pure none
                      else
                        let inner' ← abstractEnv inner oldρ oldρ #[x]
                        pure (some (none, inner'))
                    | none =>
                      let inner' ← abstractEnv inner oldρ oldρ #[x]
                      pure (some (none, inner'))
        let some (idxOpt, inner') := res? | return none
        let fvars := match tFVar? with | some t => #[t, oldρ] | none => #[oldρ]
        let pExpr ← mkLambdaFVars fvars inner'
        let subTy := mkApp (mkConst (if hasT then ``PureFormula else ``PureDelta0) uLevel) pExpr
        let hSub ← mkFreshExprMVar subTy
        let proof := match idxOpt with
          | some idxExpr => mkApp3 (mkConst headConst uLevel) idxExpr pExpr hSub
          | none => mkApp2 (mkConst headConst uLevel) pExpr hSub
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

/-- Try applying `PureDelta0.bex_pair` on `∃ x y, ρ p = ZFSet.pair x y ∧ P` (or symmetric). -/
private def tryEqPairQuant (solveBody : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let ty ← instantiateMVars (← g.getType)
    guard (isPureDelta0Goal ty)
    let uLevel := ty.getAppFn.constLevels!
    let some fn := ty.getAppArgs.back? | return false
    let .lam rn rd rb rbi := (← whnfR fn) | return false
    let built ← withLocalDecl rn rbi rd fun oldρ ↦ do
      let body := (rb.instantiate1 oldρ).headBeta
      unless body.isAppOfArity ``Exists 2 do return none
      let .lam xn xd xb xbi := body.getAppArgs[1]! | return none
      withLocalDecl xn xbi xd fun x ↦ do
        let xb := (xb.instantiate1 x).headBeta
        unless xb.isAppOfArity ``Exists 2 do return none
        let .lam yn yd yb ybi := xb.getAppArgs[1]! | return none
        withLocalDecl yn ybi yd fun y ↦ do
          let yb := (yb.instantiate1 y).headBeta
          unless yb.isAppOfArity ``And 2 do return none
          let hEq := yb.getAppArgs[0]!
          let inner := yb.getAppArgs[1]!
          unless hEq.isAppOfArity ``Eq 3 do return none
          let l := hEq.getAppArgs[1]!
          let r := hEq.getAppArgs[2]!
          let matchPair (pSide pairSide : Expr) : MetaM (Option Expr) := do
            if pairSide.getAppFn.constName? == some ``ZFSet.pair &&
                pairSide.getAppArgs.size == 2 &&
                pairSide.getAppArgs[0]! == x && pairSide.getAppArgs[1]! == y then
              extractRhoIdx? pSide oldρ
            else return none
          let idxOpt ← match ← matchPair l r with
            | some i => pure (some i)
            | none => matchPair r l
          let some idxExpr := idxOpt | return none
          let inner' ← abstractEnv inner oldρ oldρ #[y, x]
          let pBody ← mkLambdaFVars #[oldρ] inner'
          let hSub ← mkFreshExprMVar (mkApp (mkConst ``PureDelta0 uLevel) pBody)
          let app := mkApp3 (mkConst ``PureDelta0.bex_pair uLevel) idxExpr pBody hSub
          return some (app, hSub.mvarId!)
    let some (app, subMv) := built | throwError "not eq-pair quant"
    let rest := (← getGoals).filter (· != g)
    let goals ← g.apply app
    setGoals (subMv :: (goals ++ rest))
    solveBody
    return true
  catch _ =>
    restoreState s
    return false

/-- Try decomposing `ρ p = ZFSet.pair A B` for nested pair terms `A, B`. -/
private def tryEqPairNested (solveSub : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let ty ← instantiateMVars (← g.getType)
    guard (isPureDelta0Goal ty)
    let uLevel := ty.getAppFn.constLevels!
    let some fn := ty.getAppArgs.back? | return false
    let .lam rn rd rb rbi := (← whnfR fn) | return false
    let built ← withLocalDecl rn rbi rd fun oldρ ↦ do
      let body := (rb.instantiate1 oldρ).headBeta
      unless body.isAppOfArity ``Eq 3 do return none
      let l := body.getAppArgs[1]!
      let r := body.getAppArgs[2]!
      let some idxExpr ← extractRhoIdx? l oldρ | return none
      unless r.getAppFn.constName? == some ``ZFSet.pair && r.getAppArgs.size == 2 do
        return none
      let aExpr := r.getAppArgs[0]!
      let bExpr := r.getAppArgs[1]!
      let aLam ← mkLambdaFVars #[oldρ] aExpr
      let bLam ← mkLambdaFVars #[oldρ] bExpr
      let aTy ← withLocalDecl `ρ' .default rd fun ρ' ↦ do
        let rhs := mkApp aLam (← withLocalDecl `j .default (mkConst ``Nat) fun jFv ↦ do
          mkLambdaFVars #[jFv] (mkApp ρ' (← mkNatAdd jFv 2)))
        let eqE ← mkAppM ``Eq #[mkApp ρ' (mkNatLit 1), rhs.headBeta]
        mkLambdaFVars #[ρ'] eqE
      let bTy ← withLocalDecl `ρ' .default rd fun ρ' ↦ do
        let rhs := mkApp bLam (← withLocalDecl `j .default (mkConst ``Nat) fun jFv ↦ do
          mkLambdaFVars #[jFv] (mkApp ρ' (← mkNatAdd jFv 2)))
        let eqE ← mkAppM ``Eq #[mkApp ρ' (mkNatLit 0), rhs.headBeta]
        mkLambdaFVars #[ρ'] eqE
      let hA ← mkFreshExprMVar (mkApp (mkConst ``PureDelta0 uLevel) aTy)
      let hB ← mkFreshExprMVar (mkApp (mkConst ``PureDelta0 uLevel) bTy)
      let app := mkAppN (mkConst ``d0_eq_pair_nested uLevel) #[idxExpr, aLam, bLam, hA, hB]
      return some (app, hA.mvarId!, hB.mvarId!)
    let some (app, mvA, mvB) := built | throwError "not nested eq-pair"
    let rest := (← getGoals).filter (· != g)
    let goals ← g.apply app
    setGoals (mvA :: mvB :: (goals ++ rest))
    solveSub
    return true
  catch _ =>
    restoreState s
    return false

/-- Apply a pair quantifier (`PureDelta0.ball_pair_mem`, `PureDelta0.bex_pair_mem`,
`PureFormula.ball_pair_mem`, `PureFormula.bex_pair_mem`) with full symbolic `Nat` index support
(`y ↦ ρ 0, x ↦ ρ 1`). -/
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
        let body := (rb.instantiate1 oldρ).headBeta
        let checkPairMem (hMem x y : Expr) : MetaM (Option Expr) := do
          if !hMem.isAppOfArity ``Membership.mem 5 then return none
          let elem := hMem.getAppArgs[4]!
          if !(elem.getAppFn.constName? == some ``ZFSet.pair && elem.getAppArgs.size == 2 &&
              elem.getAppArgs[0]! == x && elem.getAppArgs[1]! == y) then
            return none
          extractRhoIdx? hMem.getAppArgs[3]! oldρ
        let res? : Option (Expr × Expr) ←
          if isForall then
            let .forallE xn xd xb xbi := body | pure none
            withLocalDecl xn xbi xd fun x ↦ do
              let xb := (xb.instantiate1 x).headBeta
              let .forallE yn yd yb ybi := xb | pure none
              withLocalDecl yn ybi yd fun y ↦ do
                let yb := (yb.instantiate1 y).headBeta
                let .forallE _ hMem inner _ := yb | pure none
                match ← checkPairMem hMem x y with
                | none => pure none
                | some idxExpr =>
                  let inner' ← abstractEnv inner oldρ oldρ #[y, x]
                  pure (some (idxExpr, inner'))
          else
            if !body.isAppOfArity ``Exists 2 then pure none
            else
              let .lam xn xd xb xbi := body.getAppArgs[1]! | pure none
              withLocalDecl xn xbi xd fun x ↦ do
                let xb := (xb.instantiate1 x).headBeta
                if !xb.isAppOfArity ``Exists 2 then pure none
                else
                  let .lam yn yd yb ybi := xb.getAppArgs[1]! | pure none
                  withLocalDecl yn ybi yd fun y ↦ do
                    let yb := (yb.instantiate1 y).headBeta
                    if !yb.isAppOfArity ``And 2 then pure none
                    else
                      let hMem := yb.getAppArgs[0]!
                      let inner := yb.getAppArgs[1]!
                      match ← checkPairMem hMem x y with
                      | none => pure none
                      | some idxExpr =>
                        let inner' ← abstractEnv inner oldρ oldρ #[y, x]
                        pure (some (idxExpr, inner'))
        let some (idxExpr, inner') := res? | return none
        let fvars := match tFVar? with | some t => #[t, oldρ] | none => #[oldρ]
        let pBody ← mkLambdaFVars fvars inner'
        let subTy := mkApp (mkConst (if hasT then ``PureFormula else ``PureDelta0) uLevel) pBody
        let hSub ← mkFreshExprMVar subTy
        let app := mkApp3 (mkConst headConst uLevel) idxExpr pBody hSub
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

/-- Try applying `CaptureFormula.ex` / `all` / `bex` / `ball` deterministically on a
`TreePoset.Uniform` goal, avoiding higher-order unification backtracking. -/
private def tryUFormQuant (isForall : Bool) (solveTerm : TacticM Unit)
    (solveBody : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let ty ← instantiateMVars (← g.getType)
    guard (isUniformGoal ty)
    let some ty ← whnfUntil ty ``TreePoset.UniformOver | return false
    let theory := ty.getAppArgs[0]!
    let uLevels := ty.getAppFn.constLevels!
    let some fn := ty.getAppArgs.back? | return false
    let fn ← whnfR fn
    let .lam vn vd vb vbi := fn | return false
    let built ← withLocalDecl vn vbi vd fun vFv ↦ do
      let vb ← whnfR (vb.instantiate1 vFv)
      let .lam in_ id_ ib ibi := vb | return none
      withLocalDecl in_ ibi id_ fun instFv ↦ do
        let ib ← whnfR (ib.instantiate1 instFv)
        let .lam rn rd rb rbi := ib | return none
        withLocalDecl rn rbi rd fun oldρ ↦ do
          let body := (rb.instantiate1 oldρ).headBeta
          let res? : Option (Option Expr × Expr × Expr) ←
            if isForall then
              let .forallE xn xd xb xbi := body | pure none
              withLocalDecl xn xbi xd fun x ↦ do
                let xb := (xb.instantiate1 x).headBeta
                let .forallE _ hMem inner _ := xb | pure none
                if !hMem.isAppOfArity ``Membership.mem 5 then pure none
                else if hMem.getAppArgs[4]! != x then pure none
                else
                  let setArg := hMem.getAppArgs[3]!
                  if setArg == vFv then
                    let inner' ← abstractEnv inner oldρ oldρ #[x]
                    pure (some (none, inner', inner))
                  else if setArg.containsFVar x.fvarId! then pure none
                  else
                    let inner' ← abstractEnv inner oldρ oldρ #[x]
                    let aLam ← mkLambdaFVars #[vFv, instFv, x, oldρ] inner
                    pure (some (some setArg, inner', aLam))
            else
              if !body.isAppOfArity ``Exists 2 then pure none
              else
                let .lam xn xd xb xbi := body.getAppArgs[1]! | pure none
                withLocalDecl xn xbi xd fun x ↦ do
                  let xb := (xb.instantiate1 x).headBeta
                  if !xb.isAppOfArity ``And 2 then pure none
                  else
                    let hMem := xb.getAppArgs[0]!
                    let inner := xb.getAppArgs[1]!
                    if !hMem.isAppOfArity ``Membership.mem 5 then pure none
                    else if hMem.getAppArgs[4]! != x then pure none
                    else
                      let setArg := hMem.getAppArgs[3]!
                      if setArg == vFv then
                        let inner' ← abstractEnv inner oldρ oldρ #[x]
                        pure (some (none, inner', inner))
                      else if setArg.containsFVar x.fvarId! then pure none
                      else
                        let inner' ← abstractEnv inner oldρ oldρ #[x]
                        let aLam ← mkLambdaFVars #[vFv, instFv, x, oldρ] inner
                        pure (some (some setArg, inner', aLam))
          let some (setOpt, inner', aLam) := res? | return none
          let pBody ← mkLambdaFVars #[vFv, instFv, oldρ] inner'
          let subTy := mkApp2 (mkConst ``TreePoset.UniformOver uLevels) theory pBody
          let hSub ← mkFreshExprMVar subTy
          match setOpt with
          | none =>
            let cname := if isForall then ``CaptureFormula.all else ``CaptureFormula.ex
            let pr ← mkAppOptM cname #[some theory, some pBody, some hSub]
            return some (pr, none, hSub.mvarId!)
          | some setArg =>
            let tLam ← mkLambdaFVars #[vFv, instFv, oldρ] setArg
            let tTy := mkApp2 (mkConst ``CaptureFormula.TermOver uLevels) theory tLam
            let hTerm ← mkFreshExprMVar tTy
            let cname := if isForall then ``CaptureFormula.ball else ``CaptureFormula.bex
            let pr ← mkAppOptM cname #[some theory, some tLam, some aLam, some hTerm, some hSub]
            return some (pr, some hTerm.mvarId!, hSub.mvarId!)
    let some (pr, termMv?, subMv) := built | throwError "not a matching Uniform quantifier"
    let rest := (← getGoals).filter (· != g)
    if ← isDefEq (← g.getType) (← inferType pr) then
      g.assign pr
      match termMv? with
      | some tMv =>
        setGoals [tMv]
        solveTerm
        let leftover ← getGoals
        unless leftover.isEmpty do throwError "term subgoal failed"
      | none => pure ()
      setGoals (subMv :: rest)
      solveBody
      return true
    restoreState s
    return false
  catch _ =>
    restoreState s
    return false

/-- Try applying `u_ball_pair` / `u_bex_pair` deterministically on a `Uniform` goal. -/
private def tryUFormPairQuant (isForall : Bool) (solveTerm : TacticM Unit)
    (solveBody : TacticM Unit) : TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let ty ← instantiateMVars (← g.getType)
    guard (isUniformGoal ty)
    let some ty ← whnfUntil ty ``TreePoset.UniformOver | return false
    let theory := ty.getAppArgs[0]!
    let uLevels := ty.getAppFn.constLevels!
    let some fn := ty.getAppArgs.back? | return false
    let fn ← whnfR fn
    let .lam vn vd vb vbi := fn | return false
    let built ← withLocalDecl vn vbi vd fun vFv ↦ do
      let vb ← whnfR (vb.instantiate1 vFv)
      let .lam in_ id_ ib ibi := vb | return none
      withLocalDecl in_ ibi id_ fun instFv ↦ do
        let ib ← whnfR (ib.instantiate1 instFv)
        let .lam rn rd rb rbi := ib | return none
        withLocalDecl rn rbi rd fun oldρ ↦ do
          let body := (rb.instantiate1 oldρ).headBeta
          let checkPairMem (hMem x y : Expr) : Option Expr :=
            if !hMem.isAppOfArity ``Membership.mem 5 then none
            else
              let elem := hMem.getAppArgs[4]!
              if elem.getAppFn.constName? == some ``ZFSet.pair && elem.getAppArgs.size == 2 &&
                  elem.getAppArgs[0]! == x && elem.getAppArgs[1]! == y then
                let setArg := hMem.getAppArgs[3]!
                if setArg.containsFVar x.fvarId! || setArg.containsFVar y.fvarId! then none
                else some setArg
              else none
          let res? : Option (Expr × Expr) ←
            if isForall then
              let .forallE xn xd xb xbi := body | pure none
              withLocalDecl xn xbi xd fun x ↦ do
                let xb := (xb.instantiate1 x).headBeta
                let .forallE yn yd yb ybi := xb | pure none
                withLocalDecl yn ybi yd fun y ↦ do
                  let yb := (yb.instantiate1 y).headBeta
                  let .forallE _ hMem inner _ := yb | pure none
                  match checkPairMem hMem x y with
                  | none => pure none
                  | some setArg =>
                    let inner' ← abstractEnv inner oldρ oldρ #[y, x]
                    pure (some (setArg, inner'))
            else
              if !body.isAppOfArity ``Exists 2 then pure none
              else
                let .lam xn xd xb xbi := body.getAppArgs[1]! | pure none
                withLocalDecl xn xbi xd fun x ↦ do
                  let xb := (xb.instantiate1 x).headBeta
                  if !xb.isAppOfArity ``Exists 2 then pure none
                  else
                    let .lam yn yd yb ybi := xb.getAppArgs[1]! | pure none
                    withLocalDecl yn ybi yd fun y ↦ do
                      let yb := (yb.instantiate1 y).headBeta
                      if !yb.isAppOfArity ``And 2 then pure none
                      else
                        let hMem := yb.getAppArgs[0]!
                        let inner := yb.getAppArgs[1]!
                        match checkPairMem hMem x y with
                        | none => pure none
                        | some setArg =>
                          let inner' ← abstractEnv inner oldρ oldρ #[y, x]
                          pure (some (setArg, inner'))
          let some (setArg, inner') := res? | return none
          let tLam ← mkLambdaFVars #[vFv, instFv, oldρ] setArg
          let pBody ← mkLambdaFVars #[vFv, instFv, oldρ] inner'
          let hTerm ← mkFreshExprMVar
            (mkApp2 (mkConst ``CaptureFormula.TermOver uLevels) theory tLam)
          let hSub ← mkFreshExprMVar (mkApp2 (mkConst ``TreePoset.UniformOver uLevels) theory pBody)
          let cname := if isForall then ``u_ball_pair else ``u_bex_pair
          let pr ← mkAppOptM cname #[some theory, some tLam, some pBody, some hTerm, some hSub]
          return some (pr, hTerm.mvarId!, hSub.mvarId!)
    let some (pr, tMv, subMv) := built | throwError "not a pair Uniform quantifier"
    let rest := (← getGoals).filter (· != g)
    if ← isDefEq (← g.getType) (← inferType pr) then
      g.assign pr
      setGoals [tMv]
      solveTerm
      let leftover ← getGoals
      unless leftover.isEmpty do throwError "pair term subgoal failed"
      setGoals (subMv :: rest)
      solveBody
      return true
    restoreState s
    return false
  catch _ =>
    restoreState s
    return false

/-! ### Recursive solvers with structural-connective-first + head-symbol dispatch -/

/-- Check whether a `Uniform`/`Term` goal's body is literally `ρ n`. -/
private def isUniformEnvVar (ty : Expr) : MetaM Bool := do
  let some arg := ty.getAppArgs.back? | return false
  let .lam vn vd vb vbi := (← whnfR arg) | return false
  withLocalDecl vn vbi vd fun vFv ↦ do
    let .lam in_ id_ ib ibi := (← whnfR (vb.instantiate1 vFv)) | return false
    withLocalDecl in_ ibi id_ fun instFv ↦ do
      let .lam rn rd rb rbi := (← whnfR (ib.instantiate1 instFv)) | return false
      withLocalDecl rn rbi rd fun ρFv ↦ do
        let body := (rb.instantiate1 ρFv).headBeta
        return body.isApp && body.getAppFn == ρFv && body.getAppArgs.size == 1

/-- Internal `PureDelta0` solver with pre-indexed head-symbol lookup. -/
private partial def solveD0Idx (fuel : Nat) (extraIdx : CandidateIndex)
    (unindexedExtras : Array (TSyntax `term)) (regD0Idx : CandidateIndex) : TacticM Unit := do
  if fuel == 0 then throwError "pure_delta0: recursion depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    simplifyHead
    let ty ← mainTarget
    unless isPureDelta0Goal ty do
      throwError "pure_delta0: unexpected goal:\n{ty}"
    let recur := solveD0Idx (fuel - 1) extraIdx unindexedExtras regD0Idx
    let bodyOpt ← extractLambdaBody ty 1
    let body? := bodyOpt.map (·.headBeta)
    let head? := body?.bind (·.getAppFn.constName?)
    -- 1. Structural connectives & quantifiers FIRST (O(1) head dispatch)
    let structuralOk ← match body? with
      | some body =>
        match body.getAppFn.constName? with
        | some ``True => tryTactic (evalTactic (← `(tactic| with_reducible exact d0_true)))
        | some ``False => tryTactic (evalTactic (← `(tactic| with_reducible exact d0_false)))
        | some ``Not => tryTactic do
            evalTactic (← `(tactic| with_reducible refine PureDelta0.not ?_))
            recur
        | some ``Ne => tryTactic do
            evalTactic (← `(tactic| with_reducible exact (PureDelta0.eq _ _).not))
        | some ``And => tryTactic do
            evalTactic (← `(tactic| with_reducible refine PureDelta0.and ?_ ?_))
            recur
        | some ``Or => tryTactic do
            evalTactic (← `(tactic| with_reducible refine PureDelta0.or ?_ ?_))
            recur
        | some ``Iff => tryTactic do
            evalTactic (← `(tactic| with_reducible refine PureDelta0.iff ?_ ?_))
            recur
        | some ``Exists => firstOk [
            do unless ← tryEqPairQuant recur do
                 throwError "not PureDelta0.bex_pair",
            do unless ← tryPairQuant ``PureDelta0.bex_pair_mem false false recur do
                 throwError "not PureDelta0.bex_pair_mem",
            do evalTactic (← `(tactic| with_reducible refine PureDelta0.bex_pair_mem _ ?_)); recur,
            do unless ← tryQuant1 ``PureDelta0.bex true false false recur do
                 throwError "not d0 bex",
            do evalTactic (← `(tactic| with_reducible refine PureDelta0.bex _ ?_)); recur
          ]
        | _ =>
          if isArrowSafe body then
            tryTactic do
              evalTactic (← `(tactic| with_reducible refine PureDelta0.imp ?_ ?_))
              recur
          else if body.isForall then
            firstOk [
              do unless ← tryPairQuant ``PureDelta0.ball_pair_mem true false recur do
                   throwError "not PureDelta0.ball_pair_mem",
              do evalTactic (← `(tactic| with_reducible refine PureDelta0.ball_pair_mem _ ?_))
                 recur,
              do unless ← tryQuant1 ``PureDelta0.ball true true false recur do
                   throwError "not d0 ball",
              do evalTactic (← `(tactic| with_reducible refine PureDelta0.ball _ ?_)); recur
            ]
          else pure false
      | none => pure false
    if structuralOk then continue
    -- 2. Built-in atomic predicates dispatched by head constant
    let atomicOk ← match head? with
      | some ``Membership.mem => firstOk [
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.mem _ _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.pair_mem _ _ _))
        ]
      | some ``Eq => firstOk [
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.eq _ _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isEmpty _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isOmega _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isNat _ _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isPair _ _ _)),
          do unless ← tryEqPairNested recur do throwError "not nested isPair",
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isUPair _ _ _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isSucc _ _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isUnion _ _ _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isSUnion _ _)),
          do evalTactic (← `(tactic| with_reducible exact PureDelta0.isInsert _ _ _))
        ]
      | some ``HasSubset.Subset | some ``LE.le =>
        tryTactic (evalTactic (← `(tactic| with_reducible exact PureDelta0.subset _ _)))
      | some ``ZFSet.IsOrdinal =>
        tryTactic (evalTactic (← `(tactic| with_reducible exact PureDelta0.isOrdinal _)))
      | some ``TopologyByExample.Forcing.IsLimitOrdinal =>
        tryTactic (evalTactic (← `(tactic| with_reducible exact PureDelta0.isLimitOrdinal _)))
      | some ``ZFSet.IsFunc =>
        tryTactic (evalTactic (← `(tactic| with_reducible exact PureDelta0.isFunc _ _ _)))
      | _ => pure false
    if atomicOk then continue
    -- 3. Head-filtered extras and registered `@[zf_formula]` `PureDelta0` lemmas
    let mut found := false
    for info in extraIdx.lookup head? do
      if info.targetHead == `TopologyByExample.Forcing.PureDelta0 then
        if ← tryApplyD0Candidate info recur then
          found := true; break
        if ← tryApplySimpleCandidate info.stx recur then
          found := true; break
    if !found then
      for e in unindexedExtras do
        if ← tryApplySimpleCandidate e recur then
          found := true; break
    if !found then
      for info in regD0Idx.lookup head? do
        if ← tryApplyD0Candidate info recur then
          found := true; break
        if ← tryApplySimpleCandidate info.stx recur then
          found := true; break
    unless found do
      throwError "pure_delta0: could not synthesize PureDelta0 for goal:\n{ty}"

/-- Recursively synthesize `PureDelta0` goals (public backwards-compatible entry point). -/
partial def solveD0 (fuel : Nat) (extras : Array (TSyntax `term))
    (regD0 : Array (TSyntax `term)) : TacticM Unit := do
  let (extraIdx, unindexed) ← buildExtrasIndex extras
  let regD0Idx ← buildIndexFromStx regD0
  solveD0Idx fuel extraIdx unindexed regD0Idx

/-- Apply a constant lemma directly in `MetaM` (under reducible transparency),
bypassing the tactic elaborator stack for speed. -/
private def fastApply (c : Name) (recur : TacticM Unit) (withSub : Bool := true) :
    TacticM Bool := do
  let s ← saveState
  try
    let g ← getMainGoal
    let rest := (← getGoals).filter (· != g)
    let e ← mkConstWithFreshMVarLevels c
    let newGs ← withReducible (g.apply e)
    if withSub && !newGs.isEmpty then
      setGoals newGs
      recur
      unless (← getGoals).isEmpty do throwError "fastApply subgoals unsolved"
      setGoals rest
    else if !newGs.isEmpty then
      restoreState s
      return false
    else
      setGoals rest
    return true
  catch _ =>
    restoreState s
    return false

/-- Synthesize a single `CaptureFormula.Term` main goal using head-symbol dispatch. -/
private def solveUTermStep (ty : Expr) (extraIdx : CandidateIndex)
    (unindexedExtras : Array (TSyntax `term)) (regTermIdx : CandidateIndex)
    (recur : TacticM Unit) : TacticM Unit := do
  let bodyOpt ← extractLambdaBody ty 3
  let body? := bodyOpt.map (·.headBeta)
  let head? := body?.bind (·.getAppFn.constName?)
  -- 1. Direct projection `ρ n` first
  if ← isUniformEnvVar ty then
    if ← fastApply ``CaptureFormula.TermOver.var recur false then return
  -- 2. Built-in term constructors dispatched by head constant (direct MetaM apply)
  let builtinOk ← match head? with
    | some ``EmptyCollection.emptyCollection | some ``ZFSet.empty =>
      fastApply ``CaptureFormula.TermOver.empty recur false
    | some ``ZFSet.omega =>
      fastApply ``CaptureFormula.TermOver.omega recur false
    | some ``TopologyByExample.Forcing.aleph1In =>
      fastApply ``CaptureFormula.TermOver.aleph1 recur false
    | some ``TopologyByExample.Forcing.aleph2In =>
      fastApply ``term_aleph2 recur false
    | some ``TopologyByExample.Forcing.zfNat =>
      fastApply ``term_zfNat recur false
    | some ``ZFSet.pair => fastApply ``CaptureFormula.TermOver.pair recur
    | some ``Insert.insert => firstOk [
        do unless ← fastApply ``CaptureFormula.TermOver.insert recur do throwError "insert",
        do unless ← fastApply ``term_upair recur do throwError "upair",
        do unless ← fastApply ``term_singleton recur do throwError "singleton"
      ]
    | some ``Singleton.singleton => fastApply ``term_singleton recur
    | some ``ZFSet.sUnion => fastApply ``CaptureFormula.TermOver.unions recur
    | some ``Union.union => fastApply ``term_union recur
    | some ``Inter.inter => fastApply ``term_inter recur
    | some ``SDiff.sdiff => fastApply ``term_sdiff recur
    | some ``ZFSet.prod => fastApply ``term_prod recur
    | some ``TopologyByExample.Forcing.dom => fastApply ``term_dom recur
    | some ``TopologyByExample.Forcing.ran => fastApply ``term_ran recur
    | some ``TopologyByExample.Forcing.restrict => fastApply ``term_restrict recur
    | some ``TopologyByExample.Forcing.apply => fastApply ``term_apply recur
    | some ``TopologyByExample.Forcing.TransitiveModel.powersetIn =>
      fastApply ``term_powersetIn recur
    | some ``TopologyByExample.Forcing.TransitiveModel.funsIn =>
      fastApply ``term_funsIn recur
    | some ``TopologyByExample.Forcing.cardSuccIn => fastApply ``term_cardSuccIn recur
    | _ => pure false
  if builtinOk then return
  -- 3. Head-filtered extras and registered `@[zf_term]` lemmas
  for info in extraIdx.lookup head? do
    if ← tryApplyTermCandidate info recur then return
  for e in unindexedExtras do
    if let some info ← inspectExtra? e then
      if ← tryApplyTermCandidate info recur then return
  for info in regTermIdx.lookup head? do
    if ← tryApplyTermCandidate info recur then return
  -- 4. Automatic `.shift` fallback for shifted term expressions
  if ← fastApply ``CaptureFormula.TermOver.shift recur then return
  throwError "uform_auto: could not synthesize Term for goal:\n{ty}"

/-- Internal `Uniform` & `CaptureFormula.Term` solver with structural-connective-first
ordering and O(1) head-symbol dispatch. -/
private partial def solveUFormIdx (fuel : Nat) (extraIdx : CandidateIndex)
    (unindexedExtras : Array (TSyntax `term))
    (regFormIdx : CandidateIndex) (regTermIdx : CandidateIndex)
    (regD0Idx : CandidateIndex) : TacticM Unit := do
  if fuel == 0 then
    throwError "uform_auto: recursion depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    let cur ← getGoals
    if cur.isEmpty then return
    simplifyHead
    let ty ← mainTarget
    let recur := solveUFormIdx (fuel - 1) extraIdx unindexedExtras
      regFormIdx regTermIdx regD0Idx
    if isTermGoal ty then
      solveUTermStep ty extraIdx unindexedExtras regTermIdx recur
    else if isUniformGoal ty then
      let bodyOpt ← extractLambdaBody ty 3
      let body? := bodyOpt.map (·.headBeta)
      let head? := body?.bind (·.getAppFn.constName?)
      -- 1. Structural connectives & quantifiers FIRST (before probing any lemmas!)
      let structuralOk ← match body? with
        | some body =>
          match body.getAppFn.constName? with
          | some ``True => fastApply ``u_true recur false
          | some ``False => fastApply ``u_false recur false
          | some ``Not => fastApply ``TreePoset.UniformOver.not recur
          | some ``Ne => tryTactic do
              let stx ← `(tactic|
                with_reducible refine TreePoset.UniformOver.not (CaptureFormula.eq ?_ ?_))
              evalTactic stx
              recur
          | some ``And => fastApply ``TreePoset.UniformOver.and recur
          | some ``Or => fastApply ``TreePoset.UniformOver.or recur
          | some ``Iff => fastApply ``TreePoset.UniformOver.iff recur
          | some ``Exists => firstOk [
              do unless ← tryUFormPairQuant false recur recur do
                   throwError "not u_bex_pair",
              do unless ← tryUFormQuant false recur recur do
                   throwError "not u bex/ex",
              do unless ← fastApply ``u_bex_pair recur do throwError "u_bex_pair",
              do unless ← fastApply ``CaptureFormula.bex recur do throwError "bex",
              do unless ← fastApply ``CaptureFormula.ex recur do throwError "ex"
            ]
          | _ =>
            if isArrowSafe body then
              fastApply ``CaptureFormula.imp recur
            else if body.isForall then
              firstOk [
                do unless ← tryUFormPairQuant true recur recur do
                     throwError "not u_ball_pair",
                do unless ← tryUFormQuant true recur recur do
                     throwError "not u ball/all",
                do unless ← fastApply ``u_ball_pair recur do throwError "u_ball_pair",
                do unless ← fastApply ``CaptureFormula.ball recur do throwError "ball",
                do unless ← fastApply ``CaptureFormula.all recur do throwError "all"
              ]
            else pure false
        | none => pure false
      if structuralOk then continue
      -- 2. Atomic set relations dispatched by head constant
      let atomicOk ← match head? with
        | some ``Membership.mem => fastApply ``CaptureFormula.mem recur
        | some ``Eq => fastApply ``CaptureFormula.eq recur
        | some ``HasSubset.Subset | some ``LE.le => fastApply ``CaptureFormula.sub recur
        | some ``ZFSet.IsFunc => fastApply ``CaptureFormula.func recur
        | _ => pure false
      if atomicOk then continue
      -- 3. Head-filtered extras and registered `@[zf_formula]` lemmas
      let mut found := false
      for info in extraIdx.lookup head? do
        if info.targetHead == `TopologyByExample.Forcing.TreePoset.Uniform then
          if ← tryApplyUniformCandidate info.stx recur then
            found := true; break
      if !found then
        for e in unindexedExtras do
          if ← tryApplyUniformCandidate e recur then
            found := true; break
      if !found then
        for info in regFormIdx.lookup head? do
          if ← tryApplyUniformCandidate info.stx recur then
            found := true; break
      -- 4. Lift `PureDelta0` leaf if available
      if !found then
        if ← tryTactic (onMainGoal do
            evalTactic (← `(tactic| with_reducible refine TreePoset.UniformOver.bounded ?_))
            solveD0Idx (fuel - 1) extraIdx unindexedExtras regD0Idx) then
          found := true
      unless found do
        throwError "uform_auto: could not synthesize Uniform for goal:\n{ty}"
    else
      -- Try extras directly on auxiliary goals if any
      let ok ← firstOk [
        do
          for e in unindexedExtras do
            if ← tryTactic (evalTactic (← `(tactic| exact $e))) then return
          for info in extraIdx.lookup none do
            if ← tryTactic (evalTactic (← `(tactic| exact $(info.stx)))) then return
          throwError "no extra matched"
      ]
      unless ok do
        throwError "uform_auto: unexpected goal:\n{ty}"

/-- Recursively synthesize `TreePoset.Uniform` and `CaptureFormula.Term` goals
(public backwards-compatible entry point). -/
partial def solveUForm (fuel : Nat) (extras : Array (TSyntax `term))
    (regForm : Array (TSyntax `term)) (regTerm : Array (TSyntax `term)) : TacticM Unit := do
  let (extraIdx, unindexed) ← buildExtrasIndex extras
  let regFormIdx ← buildIndexFromStx regForm
  let regTermIdx ← buildIndexFromStx regTerm
  let regD0Idx ← buildFormulaIndex `TopologyByExample.Forcing.PureDelta0
  solveUFormIdx fuel extraIdx unindexed regFormIdx regTermIdx regD0Idx

/-- Internal `PureFormula` solver with structural-connective-first ordering and
O(1) head-symbol dispatch. -/
private partial def solvePFIdx (fuel : Nat) (extraIdx : CandidateIndex)
    (unindexedExtras : Array (TSyntax `term))
    (regPFIdx : CandidateIndex) (regD0Idx : CandidateIndex) : TacticM Unit := do
  if fuel == 0 then throwError "pure_formula: recursion depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    (← getMainGoal).withContext do
      simplifyHead
      let ty ← mainTarget
      let recur := solvePFIdx (fuel - 1) extraIdx unindexedExtras regPFIdx regD0Idx
      if isPureDelta0Goal ty then
        solveD0Idx (fuel - 1) extraIdx unindexedExtras regD0Idx
      else if isPureFormulaGoal ty then
        let bodyOpt ← extractLambdaBody ty 2
        let body? := bodyOpt.map (·.headBeta)
        let head? := body?.bind (·.getAppFn.constName?)
        -- 1. Structural connectives & quantifiers FIRST (O(1) head dispatch)
        let structuralOk ← match body? with
          | some body =>
            match body.getAppFn.constName? with
            | some ``True => tryTactic (evalTactic (← `(tactic| with_reducible exact pf_true)))
            | some ``False => tryTactic (evalTactic (← `(tactic| with_reducible exact pf_false)))
            | some ``Not => tryTactic do
                evalTactic (← `(tactic| with_reducible refine PureFormula.not ?_))
                recur
            | some ``And => tryTactic do
                evalTactic (← `(tactic| with_reducible refine PureFormula.and ?_ ?_))
                recur
            | some ``Or => tryTactic do
                evalTactic (← `(tactic| with_reducible refine PureFormula.or ?_ ?_))
                recur
            | some ``Iff => tryTactic do
                evalTactic (← `(tactic| with_reducible refine PureFormula.iff ?_ ?_))
                recur
            | some ``Exists => firstOk [
                do unless ← tryPairQuant ``PureFormula.bex_pair_mem false true recur do
                     throwError "not PureFormula.bex_pair_mem",
                do
                  evalTactic (← `(tactic| with_reducible refine PureFormula.bex_pair_mem _ ?_))
                  recur,
                do unless ← tryQuant1 ``PureFormula.bex true false true recur do
                     throwError "not pf bex",
                do unless ← tryQuant1 ``PureFormula.ex false false true recur do
                     throwError "not pf ex",
                do evalTactic (← `(tactic| with_reducible refine PureFormula.bex _ ?_)); recur,
                do evalTactic (← `(tactic| with_reducible refine PureFormula.ex ?_)); recur
              ]
            | _ =>
              if isArrowSafe body then
                tryTactic do
                  evalTactic (← `(tactic| with_reducible refine PureFormula.imp ?_ ?_))
                  recur
              else if body.isForall then
                firstOk [
                  do unless ← tryPairQuant ``PureFormula.ball_pair_mem true true recur do
                       throwError "not PureFormula.ball_pair_mem",
                  do
                    evalTactic (← `(tactic| with_reducible refine PureFormula.ball_pair_mem _ ?_))
                    recur,
                  do unless ← tryQuant1 ``PureFormula.ball true true true recur do
                       throwError "not pf ball",
                  do unless ← tryQuant1 ``PureFormula.all false true true recur do
                       throwError "not pf all",
                  do evalTactic (← `(tactic| with_reducible refine PureFormula.ball _ ?_)); recur,
                  do evalTactic (← `(tactic| with_reducible refine PureFormula.all ?_)); recur
                ]
              else pure false
          | none => pure false
        if structuralOk then return
        -- 3. Head-filtered extras and registered `@[zf_formula]` `PureFormula` lemmas
        for info in extraIdx.lookup head? do
          if info.targetHead == `TopologyByExample.Forcing.PureFormula then
            if ← tryApplySimpleCandidate info.stx recur then return
        for e in unindexedExtras do
          if ← tryApplySimpleCandidate e recur then return
        for info in regPFIdx.lookup head? do
          if ← tryApplySimpleCandidate info.stx recur then return
        -- 4. Lift any `PureDelta0` leaf (including registered `@[zf_formula]` `PureDelta0`!)
        if ← tryTactic (onMainGoal do
            evalTactic (← `(tactic| with_reducible refine PureDelta0.toPureFormula ?_))
            solveD0Idx (fuel - 1) extraIdx unindexedExtras regD0Idx) then return
        throwError "pure_formula: could not synthesize PureFormula for goal:\n{ty}"
      else
        throwError "pure_formula: unexpected goal:\n{ty}"

/-- Recursively synthesize `PureFormula` goals (public backwards-compatible entry point). -/
partial def solvePF (fuel : Nat) (extras : Array (TSyntax `term))
    (regPF : Array (TSyntax `term)) (regD0 : Array (TSyntax `term)) : TacticM Unit := do
  let (extraIdx, unindexed) ← buildExtrasIndex extras
  let regPFIdx ← buildIndexFromStx regPF
  let regD0Idx ← buildIndexFromStx regD0
  solvePFIdx fuel extraIdx unindexed regPFIdx regD0Idx

/-! ### Tactic syntax and entry points -/

/-- Synthesize a `PureDelta0` proof using structural rules and `@[zf_formula]`. -/
syntax (name := pureDelta0Tac) "pure_delta0" ("[" term,* "]")? : tactic

/-- Synthesize a `PureFormula` proof using structural rules and `@[zf_formula]`. -/
syntax (name := pureFormulaTac) "pure_formula" ("[" term,* "]")? : tactic

/-- Synthesize a `TreePoset.Uniform` or `CaptureFormula.Term` proof using
structural rules, automatic `.shift`, substitution at arbitrary arity by `uapp`, and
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
  let (extraIdx, unindexed) ← buildExtrasIndex extras
  let regD0Idx ← buildFormulaIndex `TopologyByExample.Forcing.PureDelta0
  solveD0Idx 64 extraIdx unindexed regD0Idx

/-- Elaborator for `pure_formula`. -/
@[tactic pureFormulaTac]
def evalPureFormula : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| pure_formula) => #[]
    | `(tactic| pure_formula [$xs,*]) => xs.getElems
    | _ => #[]
  let (extraIdx, unindexed) ← buildExtrasIndex extras
  let regPFIdx ← buildFormulaIndex `TopologyByExample.Forcing.PureFormula
  let regD0Idx ← buildFormulaIndex `TopologyByExample.Forcing.PureDelta0
  solvePFIdx 64 extraIdx unindexed regPFIdx regD0Idx

/-- Elaborator for `uform_auto`. -/
@[tactic uformAutoTac]
def evalUFormAuto : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| uform_auto) => #[]
    | `(tactic| uform_auto [$xs,*]) => xs.getElems
    | _ => #[]
  let (extraIdx, unindexed) ← buildExtrasIndex extras
  let regFormIdx ← buildFormulaIndex `TopologyByExample.Forcing.TreePoset.Uniform
  let regTermIdx ← buildTermIndex
  let regD0Idx ← buildFormulaIndex `TopologyByExample.Forcing.PureDelta0
  solveUFormIdx 64 extraIdx unindexed regFormIdx regTermIdx regD0Idx

/-- Elaborator for `zf_sentence`. -/
@[tactic zfSentenceTac]
def evalZFSentence : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| zf_sentence) => #[]
    | `(tactic| zf_sentence [$xs,*]) => xs.getElems
    | _ => #[]
  let (extraIdx, unindexed) ← buildExtrasIndex extras
  let ok ← firstOk [
    do
      evalTactic (← `(tactic| refine uniform_toSentence ?_))
      let regFormIdx ← buildFormulaIndex `TopologyByExample.Forcing.TreePoset.Uniform
      let regTermIdx ← buildTermIndex
      let regD0Idx ← buildFormulaIndex `TopologyByExample.Forcing.PureDelta0
      solveUFormIdx 64 extraIdx unindexed regFormIdx regTermIdx regD0Idx,
    do
      evalTactic (← `(tactic| refine pureFormula_toSentence ?_))
      let regPFIdx ← buildFormulaIndex `TopologyByExample.Forcing.PureFormula
      let regD0Idx ← buildFormulaIndex `TopologyByExample.Forcing.PureDelta0
      solvePFIdx 64 extraIdx unindexed regPFIdx regD0Idx
  ]
  unless ok do
    throwError "zf_sentence: goal did not match uniform_toSentence or pureFormula_toSentence"

end TopologyByExample.Forcing.FormulaMeta
