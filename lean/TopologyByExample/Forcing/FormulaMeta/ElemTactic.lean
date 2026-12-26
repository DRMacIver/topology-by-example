/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Bridge
public meta import Lean.Elab.Tactic
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Tactics for elementary submodels `K ≺ H(θ)^V`

The tactics below use `ElemModel` and `HThetaSpace` of `Forcing.Boolean.Elementary` together with
the tactic `pure_delta0`.

- `elem_sep_mem`: closes `ZFSet.sep P A ∈ K` by abstracting free `∈ K`
  parameters into `l : List ZFSet`, calling `ElemModel.sep` (or
  `elemSepMem_of_pureDelta0`), and discharging `PureDelta0` via `pure_delta0`.
- `elem_witness`: reduces `∃ x ∈ K, Q x` to `∃ x ∈ HThetaSpace V θ, Q x`
  (or closes it with `using w`) via `ElemModel.find` (or
  `elemWitness_of_pureDelta0`) and `pure_delta0`.
- `elem_unique_mem`: closes `d ∈ K` given a unique `PureDelta0` definition
  `using huniq` (where `huniq : ∀ z ∈ H, Q z ↔ z = d`) via `ElemModel.unique`
  (or `elemUniqueMem_of_pureDelta0`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FormulaMeta

open TransitiveModel Elementary

/-! ### Lightweight `H(θ)` reflection helpers for bare `IsElemSubmodel` -/

/-- Separation in `N ≺ H(θ)^M` by a `PureDelta0` formula with parameters in `N`,
without requiring `CountableElemModel`, `N ∈ M`, or `aleph1In M ∈ θ`. -/
theorem elemSepMem_of_pureDelta0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N A : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (ha : A ∈ N) {P : ZFSet.{u} → Prop} {R : (ℕ → ZFSet.{u}) → Prop} (hd : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) : ZFSet.sep P A ∈ N := by
  have toM {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ M :=
    ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hx)).1
  have hm := hd.toDefinable1 (M := M) l fun x hx ↦ toM (hl x hx)
  have heq : ZFSet.sep (fun x ↦ R (envCons x (envOfList l))) A = ZFSet.sep P A := by
    ext x; rw [ZFSet.mem_sep, ZFSet.mem_sep]; exact and_congr_right (he x)
  have hx : ZFSet.sep P A ∈ M := heq ▸ sep_mem_of_definable hm (toM ha)
  have hh := heredCardLtIn_isTransitive hθM hθReg.1
  have hs := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hx (hEl.1 ha) ZFSet.sep_subset
  obtain ⟨φ, _, hφ⟩ := hd
  have hρ (j : ℕ) : envOfList l j ∈ N := by
    unfold envOfList
    by_cases hj : j < l.length
    · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
    simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
      using elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨_, ha⟩
  refine elemSubmodel_sep_mem hEl hh (φ := φ) hρ ha hs ZFSet.sep_subset fun x h ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn M θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hh _ (hEl.1 ha) h
    | succ j => exact hEl.1 (hρ j))]
  rw [ZFSet.mem_sep, he x h, and_iff_right h]

/-- Witness reflection in `N ≺ H(θ)^M` for a `PureDelta0` formula with parameters in `N`. -/
theorem elemWitness_of_pureDelta0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    {P : ZFSet.{u} → Prop} {R : (ℕ → ZFSet.{u}) → Prop} (hd : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N) (hne : ∃ a, a ∈ N)
    (he : ∀ z ∈ heredCardLtIn M θ, R (envCons z (envOfList l)) ↔ P z)
    (hw : ∃ z ∈ heredCardLtIn M θ, P z) : ∃ z ∈ N, P z := by
  have hh := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨φ, _, hφ⟩ := hd
  have hρ (j : ℕ) : envOfList l j ∈ N := by
    unfold envOfList
    by_cases hj : j < l.length
    · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
    simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
      using elemSubmodel_empty_mem hθM hθReg hωθ hEl hne
  have hv (z : ZFSet.{u}) (hz : z ∈ heredCardLtIn M θ) :
      Realize {w | w ∈ heredCardLtIn M θ} φ (envCons z (envOfList l)) ↔ P z :=
    (hφ _ (fun _ _ hu hv ↦ hh _ hu hv) _ (fun j ↦ by
      cases j with
      | zero => exact hz
      | succ j => exact hEl.1 (hρ j))).trans (he z hz)
  obtain ⟨z, hz, hp⟩ := hw
  obtain ⟨w, hwN, hreal⟩ :=
    elemSubmodel_witness hEl hρ (φ := φ) ⟨z, hz, (hv z hz).mpr hp⟩
  exact ⟨w, hwN, (hv w (hEl.1 hwN)).mp hreal⟩

/-- Unique-definition reflection in `N ≺ H(θ)^M` for a `PureDelta0` formula. -/
theorem elemUniqueMem_of_pureDelta0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N d : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    {R : (ℕ → ZFSet.{u}) → Prop} (hd : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N) (hne : ∃ a, a ∈ N)
    (hdH : d ∈ heredCardLtIn M θ)
    (he : ∀ z ∈ heredCardLtIn M θ, R (envCons z (envOfList l)) ↔ z = d) : d ∈ N := by
  obtain ⟨w, hwN, hw⟩ :=
    elemWitness_of_pureDelta0 hθM hθReg hωθ hEl hd l hl hne he ⟨d, hdH, rfl⟩
  exact hw ▸ hwN

/-! ### Definable terms -/

private theorem defTerm_of_term1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {F : ZFSet.{u} → ZFSet.{u}}
    (hF : CaptureFormula.Term fun (_ : Set ZFSet.{u}) _ ρ ↦ F (ρ 0))
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) : DefTerm M fun ρ ↦ F (t ρ) :=
  DefTerm.app1
    ((uniform_toDefinablePred hF.graph M).of_iff fun _ _ ↦ Iff.rfl)
    (fun x hx ↦ hF.mem M (fun _ ↦ x) fun _ ↦ hx) ht

private theorem defTerm_of_term2 {M : Set ZFSet.{u}} [TransitiveModel M]
    {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hF : CaptureFormula.Term fun (_ : Set ZFSet.{u}) _ ρ ↦ F (ρ 0) (ρ 1))
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M fun ρ ↦ F (t ρ) (s ρ) :=
  DefTerm.app2
    ((uniform_toDefinablePred hF.graph M).of_iff fun _ _ ↦ Iff.rfl)
    (fun a ha b hb ↦ hF.mem M (envCons a fun _ ↦ b) fun i ↦ by cases i <;> assumption) ht hs

/-- `apply` preserves `DefTerm`. -/
theorem defTerm_apply {M : Set ZFSet.{u}} [TransitiveModel M]
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M fun ρ ↦ apply (t ρ) (s ρ) :=
  defTerm_of_term2 (term_apply (.var 0) (.var 1)) ht hs

/-- `singleton` preserves `DefTerm`. -/
theorem defTerm_singleton {M : Set ZFSet.{u}} [TransitiveModel M]
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ ({t ρ} : ZFSet.{u}) :=
  defTerm_of_term1 (term_singleton (.var 0)) ht

/-- `∪` preserves `DefTerm`. -/
theorem defTerm_union {M : Set ZFSet.{u}} [TransitiveModel M]
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M fun ρ ↦ t ρ ∪ s ρ :=
  defTerm_of_term2 (term_union (.var 0) (.var 1)) ht hs

/-- `insert` preserves `DefTerm`. -/
theorem defTerm_insert {M : Set ZFSet.{u}} [TransitiveModel M]
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M fun ρ ↦ insert (t ρ) (s ρ) :=
  let h := defTerm_union (defTerm_singleton ht) hs
  ⟨fun ρ hρ ↦ insert_mem (ht.mem ρ hρ) (hs.mem ρ hρ),
    h.graph.of_iff fun _ _ ↦ by
      simp only [ZFSet.ext_iff, ZFSet.mem_union, ZFSet.mem_singleton, ZFSet.mem_insert_iff]⟩

/-- `check` preserves `DefTerm` when `one ∈ M`. -/
theorem defTerm_check {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hone : one ∈ M) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ check one (t ρ) :=
  DefTerm.app1
    ((definable2_check hone).reindex (fun | 0 => 1 | _ => 0) |>.of_iff fun _ _ ↦ Iff.rfl)
    (fun _ hx ↦ check_mem hone hx) ht

end TopologyByExample.Forcing.FormulaMeta

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Elab Tactic Meta

/-! ### Shared `MetaM` utilities -/

private def elemTarget : TacticM Expr := do
  return (← instantiateMVars (← (← getMainGoal).getType)).consumeMData.headBeta
private def elemOnMain (t : TacticM Unit) : TacticM Unit := do
  let g :: rest ← getGoals | return
  setGoals [g]; t; setGoals ((← getGoals) ++ rest)

private def refineAndSolveEach (t : TacticM Unit) (solvers : List (TacticM Unit)) :
    TacticM Unit := do
  let g :: rest ← getGoals | throwError "no goals"
  setGoals [g]; t
  let mut idx := 0
  for ng in (← getGoals) do
    setGoals [ng]; solvers.getD idx solvers.getLast!
    unless (← getGoals).isEmpty do throwError "refineAndSolveEach: subgoal {idx} not closed"
    idx := idx + 1
  setGoals rest

private def isZFSetExpr (e : Expr) : MetaM Bool := do
  if e.hasLooseBVars then return false
  try return (← whnfR (← inferType e)).getAppFn.constName? == some `ZFSet
  catch _ => return false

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

/-! ### Symbolic `Nat` shifting -/

private def elemFastNatLit? (e : Expr) : Option Nat :=
  match e.rawNatLit? with
  | some k => some k
  | none =>
    if e.isAppOfArity ``Nat.zero 0 then some 0
    else if e.isAppOfArity ``OfNat.ofNat 3 then e.getAppArgs[1]!.rawNatLit?
    else none

private partial def elemMkNatAdd (n : Expr) (k : Nat) : MetaM Expr := do
  if k == 0 then return n
  let n ← instantiateMVars n
  if let some m := elemFastNatLit? n then return mkNatLit (m + k)
  if n.isAppOfArity ``Nat.succ 1 then return ← elemMkNatAdd n.appArg! (k + 1)
  if n.isAppOfArity ``HAdd.hAdd 6 then
    let args := n.getAppArgs
    if let some m := elemFastNatLit? (← instantiateMVars args[5]!) then
      return ← elemMkNatAdd args[4]! (m + k)
  if n.isAppOfArity ``Nat.add 2 then
    let args := n.getAppArgs
    if let some m := elemFastNatLit? (← instantiateMVars args[1]!) then
      return ← elemMkNatAdd args[0]! (m + k)
  mkAppM ``HAdd.hAdd #[n, mkNatLit k]

private def elemPeelSuccNat? (idx : Expr) : MetaM (Option Expr) := do
  let idx ← instantiateMVars idx
  if let some k := elemFastNatLit? idx then
    return if k > 0 then some (mkNatLit (k - 1)) else none
  if idx.isAppOfArity ``Nat.succ 1 then return some idx.appArg!
  if idx.isAppOfArity ``HAdd.hAdd 6 then
    let args := idx.getAppArgs
    if let some k := elemFastNatLit? (← instantiateMVars args[5]!) then
      if k > 0 then return some (← elemMkNatAdd args[4]! (k - 1))
  if idx.isAppOfArity ``Nat.add 2 then
    let args := idx.getAppArgs
    if let some k := elemFastNatLit? (← instantiateMVars args[1]!) then
      if k > 0 then return some (← elemMkNatAdd args[0]! (k - 1))
  return none

private partial def shiftAndBind (e oldρ xFv : Expr) : MetaM Expr := do
  if e == xFv then return mkApp oldρ (mkNatLit 0)
  if e.getAppFn.constName? == some ``TopologyByExample.Forcing.envCons &&
      e.getAppArgs.size == 3 then
    let args := e.getAppArgs
    let idx ← instantiateMVars args[2]!
    if elemFastNatLit? idx == some 0 then return ← shiftAndBind args[0]! oldρ xFv
    if let some pred ← elemPeelSuccNat? idx then
      return ← shiftAndBind (mkApp args[1]! pred) oldρ xFv
  if e.isApp && e.getAppFn == oldρ && e.getAppArgs.size == 1 then
    return mkApp oldρ (← elemMkNatAdd e.getAppArgs[0]! 1)
  if e == oldρ then
    return ← withLocalDecl `i .default (mkConst ``Nat) fun iFv ↦ do
      mkLambdaFVars #[iFv] (mkApp oldρ (← elemMkNatAdd iFv 1))
  match e with
  | .app f a => return .app (← shiftAndBind f oldρ xFv) (← shiftAndBind a oldρ xFv)
  | .lam n d b bi =>
    return .lam n (← shiftAndBind d oldρ xFv) (← shiftAndBind b oldρ xFv) bi
  | .forallE n d b bi =>
    return .forallE n (← shiftAndBind d oldρ xFv) (← shiftAndBind b oldρ xFv) bi
  | .letE n t v b nd =>
    return .letE n (← shiftAndBind t oldρ xFv) (← shiftAndBind v oldρ xFv)
      (← shiftAndBind b oldρ xFv) nd
  | _ => return e

/-! ### Local context membership & elementary-submodel finders -/

private def asElemModel? (decl : LocalDecl) : MetaM (Option (Expr × Expr × Expr × Expr)) := do
  let dty ← instantiateMVars decl.type
  let cn := dty.getAppFn.constName?
  let args := dty.getAppArgs
  if args.size < 4 then return none
  if cn == some `TopologyByExample.Forcing.Elementary.ElemModel then
    return some (decl.toExpr, args[0]!, args[args.size - 2]!, args[args.size - 1]!)
  if cn == some `TopologyByExample.Forcing.Elementary.CountableElemModel then
    let hE ← mkAppOptM ``Elementary.CountableElemModel.toElemModel
      #[none, none, none, none, some decl.toExpr]
    return some (hE, args[0]!, args[args.size - 2]!, args[args.size - 1]!)
  if cn == some `TopologyByExample.Forcing.Elementary.Pane then
    let hE ← mkAppOptM ``Elementary.Pane.toElemModel
      #[none, none, none, none, some decl.toExpr]
    return some (hE, args[0]!, args[args.size - 2]!, args[args.size - 1]!)
  return none

private def tryCloseMem (goal : Expr) : MetaM (Option Expr) := do
  if goal.hasLooseBVars then return none
  let s ← saveState
  let prevMsgs ← Core.getMessageLog
  Core.setMessageLog {}
  try
    let mv ← mkFreshExprMVar goal
    for decl in (← getLCtx) do
      if !decl.isImplementationDetail && (← isDefEq decl.type goal) then
        mv.mvarId!.assign decl.toExpr
        Core.setMessageLog prevMsgs
        return some (← instantiateMVars mv)
    let (gs', _) ← runTactic mv.mvarId! (← `(tactic|
      first
      | assumption
      | exact Forcing.TransitiveModel.empty_mem _
      | exact Forcing.omega_mem
      | exact Forcing.aleph1In_mem
      | exact Forcing.ForcingPoset.P_mem _
      | exact Forcing.ForcingPoset.le_mem _
      | exact Forcing.ForcingPoset.one_mem _
      | exact Forcing.Elementary.ElemModel.inside (by assumption) (by assumption)
      | exact Forcing.Elementary.ElemModel.empty (by assumption)
      | exact Forcing.Elementary.ElemModel.omega_in (by assumption)
      | exact Forcing.Elementary.ElemModel.first (by assumption)
      | exact Forcing.TransitiveModel.trans (by assumption) (by assumption)))
    let msgs ← Core.getMessageLog
    Core.setMessageLog prevMsgs
    if gs'.isEmpty && !msgs.hasErrors then return some (← instantiateMVars mv)
    restoreState s; return none
  catch _ => Core.setMessageLog prevMsgs; restoreState s; return none

private def proveMemSet? (e targetSet : Expr) : MetaM (Option Expr) := do
  if e.hasLooseBVars || targetSet.hasLooseBVars then return none
  if let some pr ← tryCloseMem (← mkAppM ``Membership.mem #[targetSet, e]) then return some pr
  for decl in (← getLCtx) do
    if !decl.isImplementationDetail then
      let dty ← instantiateMVars decl.type
      if dty.isAppOfArity `TopologyByExample.Forcing.IsElemSubmodel 2 then
        let args := dty.getAppArgs
        if ← isDefEq args[0]! targetSet then
          if let some hn ← tryCloseMem (← mkAppM ``Membership.mem #[args[1]!, e]) then
            return some (mkApp (mkProj `And 0 decl.toExpr) hn)
      if dty.isAppOfArity `TopologyByExample.Forcing.IsCountableElemSubmodel 3 then
        let args := dty.getAppArgs
        if ← isDefEq args[2]! targetSet then
          if let some hn ← tryCloseMem (← mkAppM ``Membership.mem #[args[1]!, e]) then
            return some (mkApp (mkProj `And 0 (mkProj `And 1 (mkProj `And 1 decl.toExpr))) hn)
      if let some (hE, vE, _, kE) ← asElemModel? decl then
        if ← isDefEq vE targetSet then
          if let some hk ← tryCloseMem (← mkAppM ``Membership.mem #[kE, e]) then
            return some (← mkAppM ``Elementary.ElemModel.inside #[hE, hk])
  return none

private def findElemModel (K : Expr) : MetaM (Option (Expr × Expr × Expr)) := do
  for decl in (← getLCtx) do
    if !decl.isImplementationDetail then
      if let some (hE, vE, θE, kE) ← asElemModel? decl then
        if ← isDefEq kE K then return some (hE, vE, θE)
  return none

private def findElemSubmodel (N : Expr) : MetaM (Option (Expr × Expr × Expr)) := do
  for decl in (← getLCtx) do
    if !decl.isImplementationDetail then
      let dty ← whnfR (← instantiateMVars decl.type)
      let isSub := dty.isAppOfArity `TopologyByExample.Forcing.IsElemSubmodel 2
      let isCSub := dty.isAppOfArity `TopologyByExample.Forcing.IsCountableElemSubmodel 3
      if isSub || isCSub then
        let args := dty.getAppArgs
        let hIdx := if isSub then 0 else 2
        if (← isDefEq args[1]! N) &&
            args[hIdx]!.getAppFn.constName? == some `TopologyByExample.Forcing.heredCardLtIn then
          let hArgs := args[hIdx]!.getAppArgs
          if hArgs.size ≥ 3 then
            let hEl := if isSub then decl.toExpr else mkProj `And 1 (mkProj `And 1 decl.toExpr)
            return some (hEl, hArgs[0]!, hArgs[hArgs.size - 1]!)
  return none

private def findHThetaHyps (M θ : Expr) : MetaM (Option (Expr × Expr × Expr)) := do
  let hθM? ← proveMemSet? θ M
  let mut hθReg? : Option Expr := none
  let mut hωθ? : Option Expr := none
  for decl in (← getLCtx) do
    if !decl.isImplementationDetail then
      let dty ← whnfR (← instantiateMVars decl.type)
      if hθReg?.isNone &&
          dty.getAppFn.constName? == some `TopologyByExample.Forcing.IsRegularCardinalIn then
        let args := dty.getAppArgs
        if args.size ≥ 2 && (← isDefEq args[args.size - 2]! M) &&
            (← isDefEq args[args.size - 1]! θ) then hθReg? := some decl.toExpr
      if hωθ?.isNone && dty.isAppOfArity ``Membership.mem 5 then
        let args := dty.getAppArgs
        if args[4]!.getAppFn.constName? == some ``ZFSet.omega && (← isDefEq args[3]! θ) then
          hωθ? := some decl.toExpr
  match hθM?, hθReg?, hωθ? with
  | some h1, some h2, some h3 => return some (h1, h2, h3)
  | _, _, _ => return none

private partial def collectParams (e : Expr) (boundFvs : Array Expr) (N : Expr)
    (accRef : IO.Ref (Array (Expr × Expr))) : MetaM Unit := do
  if !boundFvs.any (fun fv ↦ e.containsFVar fv.fvarId!) then
    if ← isZFSetExpr e then
      if let some pr ← proveMemSet? e N then
        if !(← accRef.get).any (fun item ↦ item.1 == e) then accRef.modify (·.push (e, pr))
        return
  match e with
  | .app f a => collectParams f boundFvs N accRef; collectParams a boundFvs N accRef
  | .lam n d b bi =>
    collectParams d boundFvs N accRef
    withLocalDecl n bi d fun fv ↦ collectParams (b.instantiate1 fv) (boundFvs.push fv) N accRef
  | .forallE n d b bi =>
    collectParams d boundFvs N accRef
    withLocalDecl n bi d fun fv ↦ collectParams (b.instantiate1 fv) (boundFvs.push fv) N accRef
  | .letE n t v b _ =>
    collectParams t boundFvs N accRef; collectParams v boundFvs N accRef
    withLetDecl n t v fun fv ↦ collectParams (b.instantiate1 fv) (boundFvs.push fv) N accRef
  | _ => return

private def mkForallListProof (α pLam : Expr) (items : Array (Expr × Expr)) :
    MetaM (Expr × Expr) := do
  let rec build (idx : Nat) : MetaM (Expr × Expr) := do
    if idx ≥ items.size then
      let l ← mkAppOptM ``List.nil #[some α]
      let p ← withLocalDecl `x .default α fun xFv ↦ do
        withLocalDecl `h .default (← mkAppM ``Membership.mem #[l, xFv]) fun hFv ↦ do
          mkLambdaFVars #[xFv, hFv]
            (← mkAppOptM ``False.elim #[some (mkApp pLam xFv).headBeta,
              some (← mkAppM ``List.not_mem_nil #[hFv])])
      return (l, p)
    let (tailL, tailP) ← build (idx + 1)
    let (head, headP) := items[idx]!
    let consL ← mkAppM ``List.cons #[head, tailL]
    let p ← mkAppOptM ``Iff.mpr #[none, none,
      some (← mkAppOptM ``List.forall_mem_cons #[some α, some pLam, some head, some tailL]),
      some (← mkAppM ``And.intro #[headP, tailP])]
    return (consL, p)
  build 0

/-! ### `elem_witness`, `elem_sep_mem`, and `elem_unique_mem` -/

/-- Shared setup for `elem_witness`, `elem_sep_mem`, and `elem_unique_mem`:
extracts free `∈ kExpr` parameters, builds `l`, `hl`, `rLam`, and proves `PureDelta0 rLam`. -/
private def prepareElemReflection (tag : String) (kExpr xd xFv qExpr : Expr)
    (extras : Array (TSyntax `term)) :
    TacticM (Array (Expr × Expr) × Expr × Expr × Expr × Expr) := do
  let accRef ← IO.mkRef (#[] : Array (Expr × Expr))
  collectParams qExpr #[xFv] kExpr accRef
  let params ← accRef.get
  let pLamK ← withLocalDecl `x .default xd fun zFv ↦ do
    mkLambdaFVars #[zFv] (← mkAppM ``Membership.mem #[kExpr, zFv])
  let (lExpr, hlPr) ← mkForallListProof xd pLamK params
  let rLam ← withLocalDecl `ρ .default (← mkArrow (mkConst ``Nat) xd) fun ρFv ↦ do
    let mut qCur := qExpr
    for i in [:params.size] do
      qCur := replaceExpr qCur params[i]!.1 (mkApp ρFv (mkNatLit (i + 1)))
    mkLambdaFVars #[ρFv] (replaceExpr qCur xFv (mkApp ρFv (mkNatLit 0)))
  let hrMv ← mkFreshExprMVar (← mkAppM ``TopologyByExample.Forcing.PureDelta0 #[rLam])
  setGoals [hrMv.mvarId!]
  if extras.isEmpty then evalTactic (← `(tactic| pure_delta0))
  else evalTactic (← `(tactic| pure_delta0 [$extras,*]))
  unless (← getGoals).isEmpty do throwError "{tag}: pure_delta0 failed on {rLam}"
  return (params, lExpr, hlPr, rLam, ← instantiateMVars hrMv)

private def findElemContext (tag : String) (kExpr xd : Expr) (params : Array (Expr × Expr)) :
    TacticM (Sum (Expr × Expr × Expr)
      (Expr × Expr × Expr × Expr × Expr × Expr × Expr)) := do
  if let some res ← findElemModel kExpr then return .inl res
  let some (hEl, mE, θE) ← findElemSubmodel kExpr
    | throwError "{tag}: no ElemModel or IsElemSubmodel for {kExpr}"
  let some (hθM, hθReg, hωθ) ← findHThetaHyps mE θE
    | throwError "{tag}: missing hθM / hθReg / hωθ hypotheses"
  let hneTy ← withLocalDecl `a .default xd fun aFv ↦ do
    mkAppM ``Exists #[← mkLambdaFVars #[aFv] (← mkAppM ``Membership.mem #[kExpr, aFv])]
  let hne ← if params.size > 0 then mkAppM ``Exists.intro #[params[0]!.1, params[0]!.2]
    else match ← tryCloseMem hneTy with
      | some pr => pure pr
      | none => throwError "{tag}: could not prove ∃ a, a ∈ {kExpr}"
  return .inr (hθM, hθReg, hωθ, hEl, mE, θE, hne)

/-- Close `∃ x ∈ K, Q x` by abstracting free `∈ K` parameters into `l : List ZFSet`
and applying `ElemModel.find` (or `elemWitness_of_pureDelta0`). -/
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
  let curG ← getMainGoal; let rest := (← getGoals).filter (· != curG)
  let ty ← elemTarget; guard (ty.isAppOfArity ``Exists 2)
  let .lam xn xd xb xbi := ty.getAppArgs[1]! | throwError "elem_witness: expected ∃ x ∈ K, Q x"
  withLocalDecl xn xbi xd fun xFv ↦ do
    let body := xb.instantiate1 xFv; guard (body.isAppOfArity ``And 2)
    let hMemK := body.getAppArgs[0]!; let qExpr := body.getAppArgs[1]!
    guard (hMemK.isAppOfArity ``Membership.mem 5)
    let kExpr := hMemK.getAppArgs[3]!
    let (params, lExpr, hlPr, rLam, hrPr) ←
      prepareElemReflection "elem_witness" kExpr xd xFv qExpr extras
    let ctx ← findElemContext "elem_witness" kExpr xd params
    let (mE, θE) := match ctx with
      | .inl (_, v, θ) => (v, θ) | .inr (_, _, _, _, m, θ, _) => (m, θ)
    let hSet ← mkAppM ``TopologyByExample.Forcing.heredCardLtIn #[mE, θE]
    let pPred ← mkLambdaFVars #[xFv] qExpr
    let heTy ← withLocalDecl `z .default xd fun zFv ↦ do
      mkForallFVars #[zFv] (← mkArrow (← mkAppM ``Membership.mem #[hSet, zFv])
        (← mkAppM ``Iff #[mkApp rLam (← mkAppM ``TopologyByExample.Forcing.envCons
          #[zFv, ← mkAppM ``TopologyByExample.Forcing.envOfList #[lExpr]]), mkApp pPred zFv]))
    let heMv ← mkFreshExprMVar heTy
    setGoals [heMv.mvarId!]
    evalTactic (← `(tactic| intro _z _hz; simp only [Forcing.envCons_zero, Forcing.envCons_succ,
      Forcing.envOfList, List.getD_cons_zero, List.getD_cons_succ]; try rfl))
    let hePr ← instantiateMVars heMv
    let hexMv ← mkFreshExprMVar (← withLocalDecl `z .default xd fun wFv ↦ do
      mkAppM ``Exists #[← mkLambdaFVars #[wFv]
        (← mkAppM ``And #[← mkAppM ``Membership.mem #[hSet, wFv], replaceExpr qExpr xFv wFv])])
    let pr ← match ctx with
      | .inl (hE, _, _) => mkAppM ``Elementary.ElemModel.find #[hE, hrPr, lExpr, hlPr, hePr, hexMv]
      | .inr (hθM, hθReg, hωθ, hEl, _, _, hne) =>
        mkAppM ``FormulaMeta.elemWitness_of_pureDelta0
          #[hθM, hθReg, hωθ, hEl, hrPr, lExpr, hlPr, hne, hePr, hexMv]
    setGoals [curG]; curG.assign pr; setGoals (hexMv.mvarId! :: rest)
    if let some w := witOpt then elemOnMain (evalTactic (← `(tactic| exact $w)))

/-- Close `ZFSet.sep P A ∈ K` by abstracting free `∈ K` parameters into `l : List ZFSet`
and applying `ElemModel.sep` (or `elemSepMem_of_pureDelta0`). -/
syntax (name := elemSepMemTac) "elem_sep_mem" ("[" term,* "]")? : tactic

/-- Elaborator for `elem_sep_mem`. -/
@[tactic elemSepMemTac]
def evalElemSepMem : Tactic := fun stx ↦ withMainContext do
  let extras := match stx with
    | `(tactic| elem_sep_mem) => #[]
    | `(tactic| elem_sep_mem [$xs,*]) => xs.getElems
    | _ => #[]
  let curG ← getMainGoal
  let ty ← elemTarget; guard (ty.isAppOfArity ``Membership.mem 5)
  let kExpr := ty.getAppArgs[3]!; let sepExpr := ty.getAppArgs[4]!
  guard (sepExpr.getAppFn.constName? == some ``ZFSet.sep)
  let sArgs := sepExpr.getAppArgs; guard (sArgs.size ≥ 2)
  let pPred := sArgs[sArgs.size - 2]!; let aExpr := sArgs[sArgs.size - 1]!
  let some hAK ← proveMemSet? aExpr kExpr
    | throwError "elem_sep_mem: could not prove {aExpr} ∈ {kExpr}"
  let .lam xn xd xb xbi := pPred | throwError "elem_sep_mem: expected ZFSet.sep (fun x ↦ ...) A"
  withLocalDecl xn xbi xd fun xFv ↦ do
    let (params, lExpr, hlPr, rLam, hrPr) ←
      prepareElemReflection "elem_sep_mem" kExpr xd xFv (xb.instantiate1 xFv) extras
    let heTy ← withLocalDecl `x .default xd fun yFv ↦ do
      mkForallFVars #[yFv] (← mkArrow (← mkAppM ``Membership.mem #[aExpr, yFv])
        (← mkAppM ``Iff #[mkApp rLam (← mkAppM ``TopologyByExample.Forcing.envCons
          #[yFv, ← mkAppM ``TopologyByExample.Forcing.envOfList #[lExpr]]), mkApp pPred yFv]))
    let heMv ← mkFreshExprMVar heTy
    setGoals [heMv.mvarId!]
    evalTactic (← `(tactic| intro _x _hx; simp only [Forcing.envCons_zero, Forcing.envCons_succ,
      Forcing.envOfList, List.getD_cons_zero, List.getD_cons_succ]; try rfl))
    let hePr ← instantiateMVars heMv
    let pr ← match ← findElemContext "elem_sep_mem" kExpr xd params with
      | .inl (hE, _, _) => mkAppM ``Elementary.ElemModel.sep #[hE, hrPr, lExpr, hlPr, hAK, hePr]
      | .inr (hθM, hθReg, hωθ, hEl, _, _, _) =>
        mkAppM ``FormulaMeta.elemSepMem_of_pureDelta0
          #[hθM, hθReg, hωθ, hEl, hAK, hrPr, lExpr, hlPr, hePr]
    setGoals [curG]; curG.assign pr

/-- Close `d ∈ K` given `huniq : ∀ z ∈ H(θ)^V, Q z ↔ z = d` by abstracting free
`∈ K` parameters into `l : List ZFSet` and applying `ElemModel.unique` (or
`elemUniqueMem_of_pureDelta0`). -/
syntax (name := elemUniqueMemTac) "elem_unique_mem" ("[" term,* "]")? "using" term : tactic

/-- Elaborator for `elem_unique_mem`. -/
@[tactic elemUniqueMemTac]
def evalElemUniqueMem : Tactic := fun stx ↦ withMainContext do
  let (extras, uniqStx) ← match stx with
    | `(tactic| elem_unique_mem using $u) => pure (#[], u)
    | `(tactic| elem_unique_mem [$xs,*] using $u) => pure (xs.getElems, u)
    | _ => throwError "elem_unique_mem: bad syntax"
  let curG ← getMainGoal; let rest := (← getGoals).filter (· != curG)
  let ty ← elemTarget; guard (ty.isAppOfArity ``Membership.mem 5)
  let kExpr := ty.getAppArgs[3]!; let dExpr := ty.getAppArgs[4]!
  let uPr ← Term.elabTerm uniqStx none
  let .forallE xn xd xb xbi ← whnfR (← inferType uPr)
    | throwError "elem_unique_mem: expected ∀ z ∈ H, Q z ↔ z = d"
  withLocalDecl xn xbi xd fun zFv ↦ do
    let .forallE _ hMemH iffExpr _ := (xb.instantiate1 zFv).headBeta
      | throwError "elem_unique_mem: expected ∀ z ∈ H, Q z ↔ z = d"
    guard (hMemH.isAppOfArity ``Membership.mem 5); guard (iffExpr.isAppOfArity ``Iff 2)
    let hSet := hMemH.getAppArgs[3]!
    let (params, lExpr, hlPr, rLam, hrPr) ←
      prepareElemReflection "elem_unique_mem" kExpr xd zFv iffExpr.getAppArgs[0]! extras
    let hdHMv ← mkFreshExprMVar (← mkAppM ``Membership.mem #[hSet, dExpr])
    let heTy ← withLocalDecl `z .default xd fun yFv ↦ do
      mkForallFVars #[yFv] (← mkArrow (← mkAppM ``Membership.mem #[hSet, yFv])
        (← mkAppM ``Iff #[mkApp rLam (← mkAppM ``TopologyByExample.Forcing.envCons
          #[yFv, ← mkAppM ``TopologyByExample.Forcing.envOfList #[lExpr]]),
          ← mkAppM ``Eq #[yFv, dExpr]]))
    let heMv ← mkFreshExprMVar heTy
    setGoals [heMv.mvarId!]
    let uStx ← Term.exprToSyntax uPr
    evalTactic (← `(tactic| intro _z _hz; simp only [Forcing.envCons_zero, Forcing.envCons_succ,
      Forcing.envOfList, List.getD_cons_zero, List.getD_cons_succ]; exact $uStx _z _hz))
    let hePr ← instantiateMVars heMv
    let pr ← match ← findElemContext "elem_unique_mem" kExpr xd params with
      | .inl (hE, _, _) =>
        mkAppM ``Elementary.ElemModel.unique #[hE, hrPr, lExpr, hlPr, hdHMv, hePr]
      | .inr (hθM, hθReg, hωθ, hEl, _, _, hne) =>
        mkAppM ``FormulaMeta.elemUniqueMem_of_pureDelta0
          #[hθM, hθReg, hωθ, hEl, hrPr, lExpr, hlPr, hne, hdHMv, hePr]
    setGoals [curG]; curG.assign pr; setGoals (hdHMv.mvarId! :: rest)

end TopologyByExample.Forcing.FormulaMeta
