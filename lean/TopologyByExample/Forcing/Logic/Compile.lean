/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Notation
public meta import Lean.Elab.Command

/-!
# Quoting first-order predicates on membership structures

`derive_membership P` reads a definition `P (M : MembershipModel) (x y : M.Domain)`
and declares its formula and a proof of correctness for every M and every
assignment. Earlier predicates are composed by their interpretation lemmas.
Use `unfolding` for higher-order abbreviations such as bounded quantifiers.

Only membership, equality, the propositional connectives and first-order
quantifiers are primitives. The generated proof is checked in Lean. In
particular, no definability or absoluteness axiom is introduced.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.MembershipModel.Compiler

open Lean Meta Elab Command

private structure Context where
  model : Expr
  domain : Expr
  free : Array (Expr × Ident)
  bound : Array Expr := #[]
  abbreviations : Array Name
  allowParams : Bool := false

private structure Collected where
  rules : Array Ident := #[]
  params : Array Expr := #[]

private abbrev Build := StateT Collected MetaM

private def slot (c : Context) (x : Expr) : Build Term := do
  let x := x.consumeMData
  if let some i := c.bound.idxOf? x then
    return quote (c.bound.size - i - 1)
  for (v, id) in c.free do
    if v == x then
      let mut t : Term := id
      for _ in [0:c.bound.size] do t ← `(($t + 1))
      return t
  if c.allowParams then
    unless ← isDefEq (← inferType x) c.domain do
      throwError "expected an object of the model, found {x}"
    if c.bound.any fun v => (x.find? (· == v)).isSome then
      throwError "term {x} depends on a bound variable, use its defining relation"
    let params := (← get).params
    if let some i := params.idxOf? x then return quote (c.bound.size + i)
    modify fun st => { st with params := params.push x }
    return quote (c.bound.size + params.size)
  throwError "expected a variable of the model, found {x}"

private def addRule (n : Name) : Build Unit := do
  let rule := mkIdent n
  modify fun st => if st.rules.contains rule then st else
    { st with rules := st.rules.push rule }

/-- Recognize an operation only by a checked graph characterization.
Use the fully applied operation on the right of an equality. The
left of the equivalence is a first-order relation in its output. -/
private def graphOf (op output : Expr) (rule : Name) : Build Expr := do
  let lemma ← mkConstWithFreshMVarLevels rule
  let (_, _, body) ← forallMetaTelescope (← inferType lemma)
  unless body.isAppOfArity ``Iff 2 && body.appArg!.isAppOfArity ``Eq 3 do
    throwError "{rule} should conclude R ↔ y = f …"
  let eq := body.appArg!
  unless (← isDefEq eq.appFn!.appArg! output) && (← isDefEq eq.appArg! op) do
    throwError "{rule} is not a graph characterization for {op}"
  let graph ← instantiateMVars body.appFn!.appArg!
  if graph.hasExprMVar then
    throwError "{rule} does not determine the graph from its result term"
  addRule rule
  addRule ``exists_eq_left
  return graph

/-- Only bound-dependent terms require a graph. Closed expressions
are parameters, which also permits names for arbitrary internal sets. -/
private def operation? (c : Context) (e : Expr) : Build (Option (Expr × Name)) := do
  if !c.allowParams then return none
  for arg in e.getAppArgs do
    let t := arg.consumeMData
    if t.isApp && c.bound.any (fun v => (t.find? (· == v)).isSome) then
      if let some op := t.getAppFn.constName? then
        let lemma := op ++ `graph_iff
        if (← getEnv).contains lemma && (← isDefEq (← inferType t) c.domain) then
          return some (t, lemma)
  return none

private partial def compile (c : Context) (expr : Expr) : Build Term := do
  let e := expr.consumeMData
  if e.getAppFn.isMData then
    return ← compile c (mkAppN e.getAppFn.consumeMData e.getAppArgs)
  if e.getAppFn.isLambda && e.isApp then return ← compile c e.headBeta
  if e.isLet then return ← compile c (← zetaReduce e)
  if let .fvar id := e.getAppFn then
    let decl ← id.getDecl
    if let some body := decl.value? then
      addRule decl.userName
      return ← compile c (mkAppN body e.getAppArgs)
  if let .forallE n t body _ := e then
    if ← isProp t then
      if body.hasLooseBVar 0 then throwError "a set formula cannot depend on a proof"
      let p ← compile c t
      let q ← compile c (body.instantiate1 (.sort .zero))
      return ← `(ZFFormula.imp $p $q)
    unless ← isDefEq t c.domain do throwError "quantification outside the model over {t}"
    return ← withLocalDeclD n t fun x => do
      let φ ← compile { c with bound := c.bound.push x } (body.instantiate1 x)
      `(ZFFormula.all $φ)
  if e.isAppOfArity ``Exists 2 then
    let t := e.appFn!.appArg!
    unless ← isDefEq t c.domain do throwError "existential quantification outside the model over {t}"
    return ← withLocalDeclD `x t fun x => do
      let φ ← compile { c with bound := c.bound.push x } (mkApp e.appArg! x)
      `(ZFFormula.ex $φ)
  if e.isAppOfArity ``Not 1 then return ← `(ZFFormula.not $(← compile c e.appArg!))
  if e.isAppOfArity ``And 2 then
    return ← `(ZFFormula.and $(← compile c e.appFn!.appArg!) $(← compile c e.appArg!))
  if e.isAppOfArity ``Or 2 then
    return ← `(ZFFormula.or $(← compile c e.appFn!.appArg!) $(← compile c e.appArg!))
  if e.isAppOfArity ``Iff 2 then
    return ← `(ZFFormula.iff $(← compile c e.appFn!.appArg!) $(← compile c e.appArg!))
  if c.allowParams then
    for a in e.getAppArgs do
      let t := a.consumeMData
      if t.isApp && c.bound.any (fun v => (t.find? (· == v)).isSome) then
        let replace := fun r => mkAppN e.getAppFn (e.getAppArgs.map fun x => if x == a then r else x)
        if let .fvar id := t.getAppFn.consumeMData then
          let decl ← id.getDecl
          if let some body := decl.value? then
            addRule decl.userName
            return ← compile c (replace (mkAppN body t.getAppArgs).headBeta)
        if let some n := t.getAppFn.constName? then
          if c.abbreviations.contains n then
            if let some u ← unfoldDefinition? t then return ← compile c (replace u)
  if let some (op, rule) ← operation? c e then
    return ← withLocalDeclD `z c.domain fun z => do
      let sub := { c with bound := c.bound.push z }
      let r ← compile sub (← graphOf op z rule)
      let args := e.getAppArgs.map fun a => if a.consumeMData == op then z else a
      let body ← compile sub (mkAppN e.getAppFn args)
      `(ZFFormula.ex (ZFFormula.and $r $body))
  if e.isAppOfArity ``Eq 3 || e.isAppOfArity ``Ne 3 then
    let t ← `(ZFFormula.eq $(← slot c e.appFn!.appArg!) $(← slot c e.appArg!))
    if e.isAppOf ``Ne then return ← `(ZFFormula.not $t)
    return t
  if e.isAppOfArity ``Membership.mem 5 then
    unless ← isDefEq e.getAppArgs[2]! (← mkAppM ``membership #[c.model]) do
      throwError "membership in another structure, expected the relation of {c.model}"
    return ← `(ZFFormula.mem $(← slot c e.appArg!) $(← slot c e.appFn!.appArg!))
  if e.isAppOfArity ``HasSubset.Subset 4 then
    unless ← isDefEq e.getAppArgs[1]! (← mkAppM ``inclusion #[c.model]) do
      throwError "inclusion in another structure, expected the relation of {c.model}"
    return ← `(Included.formula $(← slot c e.appFn!.appArg!) $(← slot c e.appArg!))
  if e.isAppOfArity ``MembershipModel.mem 3 then
    unless ← isDefEq e.getAppArgs[0]! c.model do
      throwError "membership in another structure, expected the relation of {c.model}"
    return ← `(ZFFormula.mem $(← slot c e.appFn!.appArg!) $(← slot c e.appArg!))
  if let some n := e.getAppFn.constName? then
    if c.abbreviations.contains n then
      if let some t ← unfoldDefinition? e then return ← compile c t
      throwError "cannot unfold {n}"
    let args := e.getAppArgs
    if !args.isEmpty && args[0]! == c.model && (← getEnv).contains (n ++ `eval_formula) then
      let code := mkIdent (n ++ `formula)
      let rule := mkIdent (n ++ `eval_formula)
      modify fun st => if st.rules.contains rule then st else
        { st with rules := st.rules.push rule }
      let xs ← args[1...*].toArray.mapM (slot c)
      if xs.isEmpty then return code
      return ← `($code $xs*)
  throwError "no formula for {e}, derive it first or list the abbreviation after 'unfolding'"

private def quoteDefinition (n : Name) (unfold : Array Name) :
    MetaM (Array Ident × Term × Array Ident) := do
  let info ← getConstInfo n
  let some value := info.value? | throwError "{n} must be a definition"
  forallTelescope info.type fun xs result => do
    unless result.isProp && !xs.isEmpty do throwError "expected a membership predicate"
    let model := xs[0]!
    unless (← inferType model).isConstOf ``MembershipModel do
      throwError "expected the first parameter to be a membership model"
    let domain ← mkAppM ``MembershipModel.Domain #[model]
    let mut free := #[]
    for x in xs[1...*] do
      unless ← isDefEq (← inferType x) domain do
        throwError "expected an element of the model, got {x}"
      free := free.push (x, mkIdent (.mkSimple s!"i{free.size}"))
    let (body, st) ← (compile ⟨model, domain, free, #[], unfold, false⟩ (mkAppN value xs)).run {}
    return (free.map Prod.snd, body, st.rules)

/-- Quote a predicate local to a proof. The free arguments go first,
followed by the parameters in order of first occurrence. -/
def quoteOpen (model pred : Expr) (arity : Nat) (unfold : Array Name) :
    MetaM (Term × Array Ident × Array Expr) := do
  let domain ← mkAppM ``MembershipModel.Domain #[model]
  let rec visit (n : Nat) (xs : Array Expr) : MetaM (Term × Array Ident × Array Expr) := do
    match n with
    | 0 =>
      let c : Context := ⟨model, domain, #[], xs.reverse, unfold, true⟩
      let (body, st) ← (compile c (mkAppN pred xs)).run {}
      return (body, st.rules, st.params)
    | k+1 => withLocalDeclD `x domain fun x => visit k (xs.push x)
  visit arity #[]

/-- Derive `P.formula`, `P.eval_formula`, and for a sentence `P.closed` and `P.holds`. -/
syntax "derive_membership " ident (" unfolding " ident+)? : command

elab_rules : command
| `(command| derive_membership $id:ident $[unfolding $extra:ident*]?) => do
  let decl ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let defs := extra.getD #[]
  let names ← defs.mapM fun d => liftCoreM <| realizeGlobalConstNoOverloadWithInfo d
  let (xs, body, rules) ← liftTermElabM <| quoteDefinition decl names
  let code := mkIdentFrom id (id.getId ++ `formula)
  let interp := mkIdentFrom id (id.getId ++ `eval_formula)
  elabCommand (← `(command|
    /-- The formula using the supplied slots for the free parameters. -/
    def $code $[($xs : Nat)]* : ZFFormula := $body))
  let mut rhs ← `($id V)
  let mut lhs : Term := code
  for x in xs do
    rhs ← `($rhs (ρ $x))
    lhs ← `($lhs $x)
  let hints : TSyntaxArray ``Parser.Tactic.simpLemma ← (#[code, id] ++ defs ++ rules).mapM
    fun i => `(Parser.Tactic.simpLemma| $i:term)
  elabCommand (← `(command|
    /-- Interpretation in every membership structure, at every assignment. -/
    theorem $interp (V : MembershipModel) $[($xs : Nat)]* (ρ : Nat → V.Domain) :
        V.eval $lhs ρ ↔ $rhs := by
      simp only [Included.eval_formula, Ne, eval_imp, eval_iff, eval_or,
        eval_all, eval_ex, eval_mem, eval_eq, eval_not, eval_and, cons_zero, cons_succ,
        $hints,*] <;> try rfl))
  if xs.isEmpty then
    let closed := mkIdentFrom id (id.getId ++ `closed)
    let holds := mkIdentFrom id (id.getId ++ `holds)
    elabCommand (← `(command|
      /-- The formula is a sentence. -/
      theorem $closed : ZFFormula.IsSentence $code := rfl))
    elabCommand (← `(command|
      /-- Truth of this particular sentence in the given structure. -/
      theorem $holds (V : MembershipModel) : V.Holds $code ↔ $id V := by
        obtain ⟨x⟩ := V.nonempty
        exact (V.holds_iff $closed (fun _ => x)).trans ($interp V _)))

end TopologyByExample.Forcing.MembershipModel.Compiler
