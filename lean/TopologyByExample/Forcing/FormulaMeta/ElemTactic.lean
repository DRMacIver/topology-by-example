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
for Lean 4.28's module system):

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

/-- Main goal target after instantiating metavariables and beta-reducing. -/
private def elemTarget : TacticM Expr := do
  let g ← getMainGoal
  return (← instantiateMVars (← g.getType)).headBeta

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

/-- Light head simplification for `Definable1..3`, `envCons`, `envFromList`, and `comp`. -/
private def elemSimpHead : TacticM Unit := do
  let _ ← elemTry (evalTactic (← `(tactic| beta_reduce)))
  let _ ← elemTry (evalTactic (← `(tactic| dsimp only [
    Forcing.Definable1, Forcing.Definable2, Forcing.Definable3,
    Function.comp_def, envCons_zero, envCons_succ,
    Tools.envFromList_cons, Tools.envFromList_nil])))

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

/-- Shift `oldρ i` to `oldρ (i + 1)` and replace `xFv` with `oldρ 0`. -/
private partial def shiftAndBind (e oldρ xFv : Expr) : MetaM Expr := do
  if e == xFv then
    return mkApp oldρ (mkNatLit 0)
  if e.isApp then
    let fn := e.getAppFn
    let args := e.getAppArgs
    if fn == oldρ && args.size == 1 then
      let n ← whnf (← instantiateMVars args[0]!)
      if let some k := n.rawNatLit? then
        return mkApp oldρ (mkNatLit (k + 1))
      let nExpr := mkApp2 (mkConst ``HAdd.hAdd [0, 0, 0]) n (mkNatLit 1)
      return mkApp oldρ nExpr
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

/-- Try closing a `c ∈ M` side goal using local context and closure rules. -/
private def closeMemM (fuel : Nat := 12) : TacticM Bool := do
  match fuel with
  | 0 => return false
  | fuel' + 1 =>
  let recur := do if !(← closeMemM fuel') then throwError "memM"
  elemFirst [
    do evalTactic (← `(tactic| assumption)),
    do evalTactic (← `(tactic| exact Forcing.TransitiveModel.empty_mem _)),
    do evalTactic (← `(tactic| exact Forcing.omega_mem)),
    do evalTactic (← `(tactic| exact Forcing.aleph1In_mem)),
    do evalTactic (← `(tactic| exact Forcing.ForcingPoset.P_mem _)),
    do evalTactic (← `(tactic| exact Forcing.ForcingPoset.le_mem _)),
    do evalTactic (← `(tactic| exact Forcing.ForcingPoset.one_mem _)),
    do evalTactic (← `(tactic| refine Forcing.apply_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.check_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.Tools.normElemFn_mem_M ?_)); recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.pair_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.singleton_mem ?_)); recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.insert_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.union_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.inter_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.sdiff_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.sUnion_mem ?_)); recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.prod_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.dom_mem ?_)); recur,
    do evalTactic (← `(tactic| refine Forcing.ran_mem ?_)); recur,
    do evalTactic (← `(tactic| refine Forcing.restrict_mem ?_ ?_)); recur; recur,
    do evalTactic (← `(tactic| refine Forcing.TransitiveModel.trans ?_ ?_)); recur; recur,
    do
      evalTactic (← `(tactic|
        exact ((Forcing.mem_heredCardLtIn (by assumption)
          (by assumption : Forcing.IsRegularCardinalIn _ _).1).mp
            ((by assumption : Forcing.IsElemSubmodel _ _).1 (by assumption))).1))
  ]

/-- Build a `DefTerm M t` recursively. -/
partial def solveDefTerm (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "zfdef_auto: DefTerm depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    elemSimpHead
    let recur := solveDefTerm (fuel - 1) extras
    let ok ← elemFirst [
      do evalTactic (← `(tactic| with_reducible exact Forcing.DefTerm.var _)),
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_apply ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefTerm.pair ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_insert ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_singleton ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_union ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_inter ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_sdiff ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_sUnion ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefTerm.dom ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_ran ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefTerm.restrict ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_prod ?_ ?_))) recur,
      refineAndSolveEach (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_check ?_ ?_)))
        [do if !(← closeMemM) then throwError "defTerm_check one", recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.defTerm_normElemFn ?_ ?_)))
        [do if !(← closeMemM) then throwError "defTerm_normElemFn one", recur],
      do
        for e in extras do
          if ← elemTry (evalTactic (← `(tactic| exact $e))) then return
          if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $e))) recur) then return
        throwError "no extra term",
      do
        evalTactic (← `(tactic| with_reducible refine Forcing.DefTerm.const ?_))
        if !(← closeMemM) then throwError "const mem",
      refineAndSolve (evalTactic (← `(tactic| with_reducible apply Forcing.DefTerm.shift))) recur
    ]
    unless ok do
      throwError "zfdef_auto: could not synthesize DefTerm for:\n{← elemTarget}"

/-- Handle bounded/unbounded quantifiers on `DefinablePred M (fun ρ ↦ ...)`,
turning `∀ x ∈ t ρ, B(x, ρ)` into `DefinablePred.ball t (fun ρ' ↦ B(ρ' 0, ρ' ∘ (· + 1)))`
via `DefinablePred.ball'`/`bex'`/`ex'`/`all'`. -/
private def tryZFDefQuant (solveSub : TacticM Unit) (extras : Array (TSyntax `term)) :
    TacticM Bool := do
  let s ← saveState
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
          let xb := xb.instantiate1 xFv
          match xb with
          | .forallE _ hMem inner _ =>
            if hMem.isAppOfArity ``Membership.mem 5 then
              let setExpr := hMem.getAppArgs[3]!
              let inner' ← shiftAndBind inner ρFv xFv
              let tLam ← mkLambdaFVars #[ρFv] setExpr
              let bLam ← mkLambdaFVars #[ρFv] inner'
              return some (`ball, tLam, bLam)
            else
              let inner' ← shiftAndBind inner ρFv xFv
              let bLam ← mkLambdaFVars #[ρFv] inner'
              return some (`all, mExpr, bLam)
          | _ => return none
      | _ =>
        if body.isAppOfArity ``Exists 2 then
          let pred := body.getAppArgs[1]!
          let .lam xn xd xb xbi := pred | return none
          withLocalDecl xn xbi xd fun xFv ↦ do
            let xb := xb.instantiate1 xFv
            if xb.isAppOfArity ``And 2 then
              let hMem := xb.getAppArgs[0]!
              let inner := xb.getAppArgs[1]!
              if hMem.isAppOfArity ``Membership.mem 5 then
                let setExpr := hMem.getAppArgs[3]!
                let inner' ← shiftAndBind inner ρFv xFv
                let tLam ← mkLambdaFVars #[ρFv] setExpr
                let bLam ← mkLambdaFVars #[ρFv] inner'
                return some (`bex, tLam, bLam)
              else return none
            else return none
        else return none
    let some (kind, tLam, bLam) := res? | return false
    let g ← getMainGoal
    if kind == `ball || kind == `bex then
      let dtTy ← mkAppM ``TopologyByExample.Forcing.DefTerm #[mExpr, tLam]
      let dtMv ← mkFreshExprMVar dtTy
      setGoals [dtMv.mvarId!]
      solveDefTerm 32 extras
      let dtPr ← instantiateMVars dtMv
      let bTy ← mkAppM ``TopologyByExample.Forcing.DefinablePred #[mExpr, bLam]
      let bMv ← mkFreshExprMVar bTy
      setGoals [bMv.mvarId!]
      solveSub
      let bPr ← instantiateMVars bMv
      setGoals [g]
      let rest := (← getGoals).filter (· != g)
      let dtStx ← Term.exprToSyntax dtPr
      let bStx ← Term.exprToSyntax bPr
      let pLam ← withLocalDecl `x .default (mkConst `ZFSet) fun xFv ↦
        withLocalDecl `ρ .default rd fun ρFv ↦ do
          let appB := mkApp bLam (mkApp2 (mkConst ``TopologyByExample.Forcing.envCons) xFv ρFv)
          mkLambdaFVars #[xFv, ρFv] appB
      let _ := pLam
      let appName := if kind == `ball then
          ``TopologyByExample.Forcing.DefinablePred.ball'
        else
          ``TopologyByExample.Forcing.DefinablePred.bex'
      let ok ← elemTry do
        let fnPr ← if kind == `ball then
            mkAppM appName #[dtPr, bPr]
          else
            mkAppM appName #[dtPr, bPr]
        if ← isDefEq (← g.getType) (← inferType fnPr) then
          g.assign fnPr
        else
          let fnStx ← Term.exprToSyntax fnPr
          evalTactic (← `(tactic|
            refine ($fnStx).of_iff fun _ _ ↦ by
              simp only [Forcing.envCons_zero, Forcing.envCons_succ]))
      if ok then
        setGoals rest
        return true
      let ok2 ← elemTry do
        if kind == `ball then
          evalTactic (← `(tactic|
            refine (Forcing.DefinablePred.ball' (P := fun x ρ ↦
              _) $dtStx ?_).of_iff fun _ _ ↦ by
              simp only [Forcing.envCons_zero, Forcing.envCons_succ]))
        else
          evalTactic (← `(tactic|
            refine (Forcing.DefinablePred.bex' (P := fun x ρ ↦
              _) $dtStx ?_).of_iff fun _ _ ↦ by
              simp only [Forcing.envCons_zero, Forcing.envCons_succ]))
        evalTactic (← `(tactic| exact $bStx))
      if ok2 then
        setGoals rest
        return true
      restoreState s
      return false
    else
      restoreState s
      return false
  catch _ =>
    restoreState s
    return false

/-- Build a `DefinablePred M (fun ρ ↦ φ.Forces poset (tp ρ) env)` via
`definable_d0f_forces_list` when `env` is an `envCons` / `envFromList` chain. -/
private def tryForcesDefPred (extras : Array (TSyntax `term)) : TacticM Bool := do
  let s ← saveState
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
        -- Match `(poset.P, poset.le)` from local context `ForcingPoset` hypotheses.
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
      let ok ← elemTry (solveDefTerm 32 extras)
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
    let gTy ← g.getType
    if !isRel && (← isDefEq gTy (← inferType pr)) then
      g.assign pr
      setGoals ((← getGoals).filter (· != g))
      return true
    let prStx ← Term.exprToSyntax pr
    let ok ← elemTry (evalTactic (← `(tactic|
      refine ($prStx).of_iff fun _ _ ↦ by
        simp only [Forcing.Tools.forcesD0Rel_iff, List.map_cons, List.map_nil,
          Tools.envFromList_cons, Tools.envFromList_nil])))
    return ok
  catch _ =>
    restoreState s
    return false

/-- Synthesize `DefinablePred M P` recursively (also handles `Definable1..3`). -/
partial def solveZFDef (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "zfdef_auto: depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    elemSimpHead
    let ty ← elemTarget
    if ty.getAppFn.constName? == some `TopologyByExample.Forcing.DefTerm then
      solveDefTerm (fuel - 1) extras
      continue
    let recur := solveZFDef (fuel - 1) extras
    let recurTerm := solveDefTerm (fuel - 1) extras
    let ok ← elemFirst [
      do
        for e in extras do
          if ← elemTry (evalTactic (← `(tactic| exact $e))) then return
          if ← elemTry (evalTactic (← `(tactic| exact ($e).reindex _))) then return
        throwError "no direct extra",
      do evalTactic (← `(tactic| with_reducible exact Forcing.DefinablePred.prop' True)),
      do evalTactic (← `(tactic| with_reducible exact Forcing.DefinablePred.prop' False)),
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.not ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.and ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.or ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.imp ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.iff ?_ ?_))) recur,
      do unless ← tryForcesDefPred extras do throwError "not D0F.Forces",
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine (Forcing.Tools.definable3_forcesMem_tool _).app ?_ ?_ ?_)))
        recurTerm,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine (Forcing.Tools.definable3_forcesEq_tool _).app ?_ ?_ ?_)))
        recurTerm,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine (Forcing.Tools.definable2_poset_le _).app ?_ ?_))) recurTerm,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine (Forcing.Tools.definable2_poset_compat _).app ?_ ?_))) recurTerm,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.mem' ?_ ?_))) recurTerm,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.eq' ?_ ?_))) recurTerm,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine (Forcing.DefinablePred.eq' ?_ ?_).not))) recurTerm,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.subset' ?_ ?_))) recurTerm,
      do unless ← tryZFDefQuant recur extras do throwError "not quant",
      refineAndSolveEach (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.bex' ?_ ?_))) [recurTerm, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.ball' ?_ ?_))) [recurTerm, recur],
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.ex' ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.DefinablePred.all' ?_))) recur,
      do
        if extras.isEmpty then evalTactic (← `(tactic| zfdef))
        else evalTactic (← `(tactic| zfdef [$extras,*])),
      do
        evalTactic (← `(tactic| refine uniform_toDefinablePred ?_ _))
        let env ← getEnv
        let mut regForm := #[]
        for n in getZFFormulas env do
          let some ci := env.find? n | continue
          let isU ← forallTelescopeReducing ci.type fun _ body ↦
            pure (body.getAppFn.constName? == some `TopologyByExample.Forcing.TreePoset.Uniform)
          if isU then regForm := regForm.push (elemCIdent n)
        solveUForm 32 extras regForm #[]
    ]
    unless ok do
      throwError "zfdef_auto: could not synthesize DefinablePred for:\n{← elemTarget}"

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

/-- Recursively synthesize `HThetaTerm M θ t`. -/
partial def solveHThetaTerm (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "htheta_auto: HThetaTerm depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    elemSimpHead
    let recur := solveHThetaTerm (fuel - 1) extras
    let side := do let _ ← closeHThetaSide
    let ok ← elemFirst [
      do evalTactic (← `(tactic| exact Forcing.Tools.HThetaTerm.var _)),
      refineAndSolve (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.empty ?_ ?_ ?_))) side,
      refineAndSolve (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.omega ?_ ?_ ?_))) side,
      refineAndSolve (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.zfNat ?_ ?_ ?_ _))) side,
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.pair ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.insert ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.singleton ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.upair ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.union ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.inter ?_ ?_ ?_ ?_))) [side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.sdiff ?_ ?_ ?_ ?_))) [side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.sUnion ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.dom ?_ ?_ ?_))) [side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.ran ?_ ?_ ?_))) [side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.apply ?_ ?_ ?_ ?_))) [side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.restrict ?_ ?_ ?_ ?_))) [side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.prod ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.check ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
        refine Forcing.Tools.HThetaTerm.normElemFn ?_ ?_ ?_ ?_ ?_))) [side, side, side, recur],
      do
        for e in extras do
          if ← elemTry (evalTactic (← `(tactic| exact $e))) then return
          if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $e))) recur) then return
        throwError "no extra HThetaTerm",
      refineAndSolve (evalTactic (← `(tactic| apply Forcing.Tools.HThetaTerm.shift))) recur
    ]
    unless ok do
      throwError "htheta_auto: could not synthesize HThetaTerm for:\n{← elemTarget}"

/-- Build an `HThetaFormula M θ (fun ρ ↦ ForcesD0Rel M φ (tP ρ) (tLe ρ) (tp ρ) env)` via
`HThetaFormula.of_d0f_forces_list` when `env` is an `envCons` / `envFromList` chain. -/
private def tryForcesHTheta (extras : Array (TSyntax `term)) : TacticM Bool := do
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
      let ok ← elemTry (solveHThetaTerm 32 extras)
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
    let gTy ← g.getType
    if ← isDefEq gTy (← inferType pr) then
      g.assign pr
      setGoals ((← getGoals).filter (· != g))
      return true
    let prStx ← Term.exprToSyntax pr
    let ok ← elemTry (evalTactic (← `(tactic|
      refine ($prStx).of_iff fun _ _ ↦ by
        simp only [List.map_cons, List.map_nil,
          Tools.envFromList_cons, Tools.envFromList_nil])))
    return ok
  catch _ =>
    restoreState s
    return false

/-- Handle bounded quantifiers `∃ x ∈ t ρ, B(x, ρ)` and `∀ x ∈ t ρ, B(x, ρ)` on
`HThetaFormula M θ` using deterministic `shiftAndBind` abstraction. -/
private def tryHThetaQuant (solveSub : TacticM Unit) (extras : Array (TSyntax `term)) :
    TacticM Bool := do
  let s ← saveState
  try
    let ty ← elemTarget
    guard (ty.isAppOfArity `TopologyByExample.Forcing.Tools.HThetaFormula 4)
    let mExpr := ty.getAppArgs[0]!
    let θExpr := ty.getAppArgs[2]!
    let pLam ← whnfR ty.getAppArgs[3]!
    let some (hθM, hθReg, _) ← findHThetaHyps mExpr θExpr | return false
    let hθCard ← mkAppM ``And.left #[hθReg]
    let .lam rn rd rb rbi := pLam | return false
    let res? ← withLocalDecl rn rbi rd fun ρFv ↦ do
      let body := (rb.instantiate1 ρFv).headBeta
      match body with
      | .forallE xn xd xb xbi =>
        withLocalDecl xn xbi xd fun xFv ↦ do
          let xb := xb.instantiate1 xFv
          match xb with
          | .forallE _ hMem inner _ =>
            if hMem.isAppOfArity ``Membership.mem 5 then
              let setExpr := hMem.getAppArgs[3]!
              let inner' ← shiftAndBind inner ρFv xFv
              return some (`ball, ← mkLambdaFVars #[ρFv] setExpr, ← mkLambdaFVars #[ρFv] inner')
            else return none
          | _ => return none
      | _ =>
        if body.isAppOfArity ``Exists 2 then
          let pred := body.getAppArgs[1]!
          let .lam xn xd xb xbi := pred | return none
          withLocalDecl xn xbi xd fun xFv ↦ do
            let xb := xb.instantiate1 xFv
            if xb.isAppOfArity ``And 2 then
              let hMem := xb.getAppArgs[0]!
              let inner := xb.getAppArgs[1]!
              if hMem.isAppOfArity ``Membership.mem 5 then
                let setExpr := hMem.getAppArgs[3]!
                let inner' ← shiftAndBind inner ρFv xFv
                return some (`bex, ← mkLambdaFVars #[ρFv] setExpr, ← mkLambdaFVars #[ρFv] inner')
              else return none
            else return none
        else return none
    let some (kind, tLam, bLam) := res? | return false
    let htTy ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaTerm #[mExpr, θExpr, tLam]
    let htMv ← mkFreshExprMVar htTy
    let g ← getMainGoal
    setGoals [htMv.mvarId!]
    solveHThetaTerm 32 extras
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
    let rest := (← getGoals).filter (· != g)
    if ← isDefEq (← g.getType) (← inferType pr) then
      g.assign pr
      setGoals rest
      return true
    let prStx ← Term.exprToSyntax pr
    let ok ← elemTry (evalTactic (← `(tactic|
      refine ($prStx).of_iff fun _ _ ↦ by
        simp only [Forcing.envCons_zero, Forcing.envCons_succ])))
    if ok then
      setGoals rest
      return true
    restoreState s
    return false
  catch _ =>
    restoreState s
    return false

/-- Recursively synthesize `HThetaFormula M θ P`. -/
partial def solveHThetaFormula (fuel : Nat) (extras : Array (TSyntax `term)) : TacticM Unit := do
  if fuel == 0 then throwError "htheta_auto: HThetaFormula depth exhausted"
  let gs ← getGoals
  if gs.isEmpty then return
  for _ in gs do
    if (← getGoals).isEmpty then return
    elemSimpHead
    let ty ← elemTarget
    if ty.getAppFn.constName? == some `TopologyByExample.Forcing.Tools.HThetaTerm then
      solveHThetaTerm (fuel - 1) extras
      continue
    let recur := solveHThetaFormula (fuel - 1) extras
    let recurTerm := solveHThetaTerm (fuel - 1) extras
    let side := do let _ ← closeHThetaSide
    let ok ← elemFirst [
      do
        for e in extras do
          if ← elemTry (evalTactic (← `(tactic| exact $e))) then return
          if ← elemTry (refineAndSolve (evalTactic (← `(tactic| apply $e))) recur) then return
        throwError "no extra HThetaFormula",
      do evalTactic (← `(tactic| exact Forcing.Tools.HThetaFormula.top)),
      do evalTactic (← `(tactic| exact Forcing.Tools.HThetaFormula.bot)),
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.HThetaFormula.not ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.HThetaFormula.and ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.HThetaFormula.or ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.HThetaFormula.imp ?_ ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic|
        with_reducible refine Forcing.Tools.HThetaFormula.iff ?_ ?_))) recur,
      do unless ← tryForcesHTheta extras do throwError "not ForcesD0Rel",
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_forcesMem ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_)))
        [side, side, side, recurTerm],
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_forcesEq ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_)))
        [side, side, side, recurTerm],
      refineAndSolve (evalTactic (← `(tactic|
          refine (Forcing.Tools.HThetaFormula.of_d0f_forces ?_ ?_ ?_ _).reindex _))) side,
      do evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.memVar _ _)),
      do evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.eqVar _ _)),
      do evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.neVar _ _)),
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_poset_le ?_ ?_ ?_ ?_ ?_)))
        [side, side, recurTerm],
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.of_poset_compat ?_ ?_ ?_ ?_ ?_ ?_)))
        [side, side, recurTerm],
      refineAndSolve (evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.mem ?_ ?_)))
        recurTerm,
      refineAndSolve (evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.eq ?_ ?_)))
        recurTerm,
      refineAndSolve (evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.ne ?_ ?_)))
        recurTerm,
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.sub ?_ ?_ ?_ ?_)))
        [side, side, recurTerm],
      do unless ← tryHThetaQuant recur extras do throwError "not HTheta quant",
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.bexTerm ?_ ?_ ?_ ?_)))
        [side, side, recurTerm, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.ballTerm ?_ ?_ ?_ ?_)))
        [side, side, recurTerm, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.bex ?_ ?_ _ ?_)))
        [side, side, recur],
      refineAndSolveEach (evalTactic (← `(tactic|
          refine Forcing.Tools.HThetaFormula.ball ?_ ?_ _ ?_)))
        [side, side, recur],
      refineAndSolve (evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.ex ?_))) recur,
      refineAndSolve (evalTactic (← `(tactic| refine Forcing.Tools.HThetaFormula.all ?_))) recur,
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
        solveD0 32 extras regD0,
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
        solvePF 32 extras regPF regD0
    ]
    unless ok do
      throwError "htheta_auto: could not synthesize HThetaFormula for:\n{← elemTarget}"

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
    let hR_ty ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula #[mExpr, θExpr, rLam]
    let hR_mv ← mkFreshExprMVar hR_ty
    setGoals [hR_mv.mvarId!]
    solveHThetaFormula 64 extras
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
    let hR_ty ← mkAppM ``TopologyByExample.Forcing.Tools.HThetaFormula #[mExpr, θExpr, rLam]
    let hR_mv ← mkFreshExprMVar hR_ty
    setGoals [hR_mv.mvarId!]
    solveHThetaFormula 64 extras
    let hR_pr ← instantiateMVars hR_mv
    let hDef_ty ← mkAppM ``TopologyByExample.Forcing.Definable1 #[mExpr, pPred]
    let hDef_mv ← mkFreshExprMVar hDef_ty
    setGoals [hDef_mv.mvarId!]
    solveZFDef 64 extras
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
