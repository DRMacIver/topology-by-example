/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.AtomicRules
public import TopologyByExample.Forcing.Logic.ForcingAction
public import TopologyByExample.Forcing.Logic.SubstitutionForcing
public meta import Lean.Elab.Command

/-!
# A forcing view of a membership predicate

Use `derive_forcing P` after `derive_membership P`. It reads the
formula declaration and produces `P.forcing S p x …` in terms of
the forcing views of the constituents. The theorem `P.force_formula`
proves that this is the original forcing relation, for every assignment.
The rule `P.forcing.rename` applies the symmetry lemma to the names.
For a sentence, `P.forced` removes the assignment as well.

Use `forcing_atom P` to treat an existing primitive as opaque.
All generated equalities and equivalences are checked by Lean.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.Views

open Lean Meta Elab Command MembershipModel NameModel

private structure View where
  order : Ident
  model : Ident
  point : Ident
  slots : Array Ident
  depth : Nat := 0

private abbrev Build := StateT (Array Ident) MetaM

private def View.slot (v : View) (e : Expr) : Build Ident := do
  let some i ← getNatValue? (← whnf e) | throwError "expected a closed variable index, got {e}"
  let some x := v.slots[i]? | throwError "index {i} escapes the declared arguments"
  return x

/-- Avoid capturing a free argument when an open formula introduces
a condition, an existential witness or a universal variable. -/
def unused (xs : Array Ident) (suggestion : String) : Ident := Id.run do
  let mut s := suggestion
  for _ in [:xs.size] do
    if xs.any fun x => x.getId == .mkSimple s then s := s.push '_'
  return mkIdent (.mkSimple s)

private partial def read (v : View) (e : Expr) : Build Term := do
  let e := e.consumeMData.headBeta
  let args := e.getAppArgs
  let p := v.point
  let P := v.order
  let S := v.model
  let q := unused v.slots s!"q{v.depth}"
  let x := unused v.slots s!"y{v.depth}"
  let w := { v with depth := v.depth + 1, point := q }
  if e.isAppOfArity ``stated 2 then
    let some name := args[0]!.constName? | throwError "expected a named sentence"
    let φ := mkIdent name
    let rule := mkIdent ``force_stated
    modify fun st => if st.contains rule then st else st.push rule
    return ← `(NameModel.Forces $S $p $φ)
  if e.isAppOfArity ``ZFFormula.mem 2 then
    return ← `(NameModel.mem $S $p $(← v.slot args[0]!) $(← v.slot args[1]!))
  if e.isAppOfArity ``ZFFormula.eq 2 then
    return ← `(NameModel.eq $S $p $(← v.slot args[0]!) $(← v.slot args[1]!))
  if e.isAppOfArity ``ZFFormula.and 2 then
    return ← `($(← read v args[0]!) ∧ $(← read v args[1]!))
  if e.isAppOfArity ``ZFFormula.or 2 then
    return ← `(ForcingOrder.DenseBelow $P $p fun $q =>
      $(← read w args[0]!) ∨ $(← read w args[1]!))
  if e.isAppOfArity ``ZFFormula.imp 2 then
    return ← `(∀ $q, ForcingOrder.le $P $q $p → $(← read w args[0]!) → $(← read w args[1]!))
  if e.isAppOfArity ``ZFFormula.iff 2 then
    return ← `(∀ $q, ForcingOrder.le $P $q $p → ($(← read w args[0]!) ↔ $(← read w args[1]!)))
  if e.isAppOfArity ``ZFFormula.not 1 then
    return ← `(∀ $q, ForcingOrder.le $P $q $p → ¬ $(← read w args[0]!))
  if e.isAppOfArity ``ZFFormula.ex 1 then
    let body ← read { w with slots := #[x] ++ v.slots } args[0]!
    return ← `(ForcingOrder.DenseBelow $P $p fun $q =>
      Exists (fun ($x : NameModel.Name $S) => $body))
  if e.isAppOfArity ``ZFFormula.all 1 then
    let body ← read { w with point := p, slots := #[x] ++ v.slots } args[0]!
    return ← `(∀ ($x : NameModel.Name $S), $body)
  let some n := e.getAppFn.constName? | throwError "unexpected expression {e}"
  let prefixName := n.getPrefix
  let code := mkIdent (prefixName ++ `forcing)
  let rule := mkIdent (prefixName ++ `force_formula)
  unless n == prefixName ++ `formula && (← getEnv).contains rule.getId do
    throwError "no forcing view of {n}, first use 'derive_forcing' or 'forcing_atom'"
  modify fun st => if st.contains rule then st else st.push rule
  let xs ← args.mapM (v.slot ·)
  return ← `($code $S $p $xs*)

/-- Translate an expression with a given list of available names.
The first name denotes slot zero in the supplied formula. -/
def openView (P S p : Ident) (slots : Array Ident) (e : Expr) : MetaM Term := do
  let (t, _) ← (read ⟨P, S, p, slots, 0⟩ e).run #[]
  return t

private def body (n : Name) (atom : Bool) (p S P : Ident) :
    MetaM (Array Ident × Term × Array Ident) := do
  let info ← getConstInfo n
  let k := info.type.getForallArity
  let xs := (Array.range k).map fun i => mkIdent (.mkSimple s!"x{i}")
  if atom then
    if k == 0 then throwError "use 'derive_forcing' for a sentence"
    let mut code : Term := mkIdent n
    for i in [:k] do code ← `($code $(quote i))
    let last := xs.back!
    let mut env ← `(fun _ : Nat => $last)
    for x in xs.pop.reverse do env ← `(MembershipModel.cons $x $env)
    return (xs, ← `(NameModel.force $S $p $code $env), #[])
  let some f := info.value? | throwError "the body of {n} is unavailable"
  let e := mkAppN f ((Array.range k).map mkNatLit)
  let (rhs, rules) ← (read ⟨P, S, p, xs, 0⟩ e).run #[]
  return (xs, rhs, rules)

/-- Compile the forcing view in the namespace of an existing formula. -/
def deriveView (id : Ident) (n : Name) (atom : Bool) : CommandElabM Unit := do
  let code := mkIdent (n ++ `formula)
  let target := mkIdentFrom id (`_root_ ++ n ++ `forcing)
  let rule := mkIdentFrom id (`_root_ ++ n ++ `force_formula)
  let p := mkIdent `p
  let S := mkIdent `S
  let P := mkIdent `P
  let (xs, rhs, rules) ← liftTermElabM <| body code.getId atom p S P
  let types ← xs.mapM fun _ => `(NameModel.Name $S)
  let indices := (Array.range xs.size).map fun i => mkIdent (.mkSimple s!"i{i}")
  elabCommand (← `(command|
    /-- The forcing condition for this predicate, with names as parameters. -/
    def $target {$P : ForcingOrder} ($S : NameModel $P) ($p : ForcingOrder.Condition $P)
        $[($xs : $types)]* : Prop := $rhs))
  let hints : TSyntaxArray ``Parser.Tactic.simpLemma ← (#[code, target] ++ rules).mapM
    fun i => `(Parser.Tactic.simpLemma| $i:term)
  let mut view ← `($target $S $p)
  for i in indices do view ← `($view (ρ $i))
  let proof ← if atom then `(by rfl) else `(by
    simp only [force_imp, force_iff, force_all, force_or, force_mem, force_eq,
      force_and, force_not, force_ex, cons_zero, cons_succ, $hints,*] <;> try rfl)
  elabCommand (← `(command|
    /-- The forcing view agrees with the formula on every assignment. -/
    theorem $rule {$P : ForcingOrder} ($S : NameModel $P) ($p : ForcingOrder.Condition $P)
        $[($indices : Nat)]* (ρ : Nat → NameModel.Name $S) :
        NameModel.force $S $p ($code $indices*) ρ ↔
          $view := $proof))
  let regular := mkIdentFrom id (`_root_ ++ n ++ `forcing.regular)
  let rename := mkIdentFrom id (`_root_ ++ n ++ `forcing.rename)
  let g := mkIdent `g
  let a := mkIdent `a
  if xs.isEmpty then
    let closed := mkIdent (n ++ `closed)
    let forced := mkIdentFrom id (`_root_ ++ n ++ `forced)
    elabCommand (← `(command|
      /-- The forcing view for a sentence needs no assignment. -/
      theorem $forced {$P : ForcingOrder} ($S : NameModel $P) ($p : ForcingOrder.Condition $P) :
          NameModel.Forces $S $p $code ↔ $target $S $p := by
        obtain ⟨x⟩ := NameModel.nonempty $S
        exact (NameModel.forces_iff $closed (fun _ => x)).trans ($rule $S $p _)))
    elabCommand (← `(command|
      theorem $regular {$P : ForcingOrder} ($S : NameModel $P) :
          ForcingOrder.Regular $P (fun $p => $target $S $p) :=
        NameModel.regular_sentence (S := $S) $code ($forced $S)))
    elabCommand (← `(command|
      /-- A forced sentence is invariant under the action. -/
      theorem $rename {$P : ForcingOrder} {$S : NameModel $P} {$p : ForcingOrder.Condition $P}
          {$g : ForcingOrder.Aut $P} (h : $target $S $p) ($a : NameModel.Action $S $g) :
          $target $S (ForcingOrder.Aut.act $g $p) :=
        ($forced $S _).mp ((NameModel.Action.sentence $a $p $closed).mpr
          (($forced $S _).mpr h))))
  else
    let atNames := mkIdentFrom id (`_root_ ++ n ++ `atNames)
    let y := (Array.range xs.size).map fun i => mkIdent (.mkSimple s!"z{i}")
    let eqs := (Array.range xs.size).map fun i => mkIdent (.mkSimple s!"h{i}")
    let mut literal : Term := code
    let mut call ← `($rule $S $p)
    let mut moved ← `($rule $S (ForcingOrder.Aut.act $g $p))
    for i in [:xs.size] do
      literal ← `($literal $(quote i))
      call ← `($call $(quote i))
      moved ← `($moved $(quote i))
    let last := xs.back!
    let mut env ← `(fun _ : Nat => $last)
    let mut compat ← `(fun _ : Nat => $(eqs.back!))
    for i in [:xs.size-1] do
      let j := xs.size - 2 - i
      env ← `(MembershipModel.cons $(xs[j]!) $env)
      compat ← `(NameModel.compatible_cons $(eqs[j]!) $compat)
    elabCommand (← `(command|
      /-- Apply the formula directly to names in the displayed order. -/
      theorem $atNames {$P : ForcingOrder} ($S : NameModel $P) ($p : ForcingOrder.Condition $P)
          $[($xs : $types)]* :
          NameModel.force $S $p $literal $env ↔ $target $S $p $xs* := $call $env))
    elabCommand (← `(command|
      theorem $regular {$P : ForcingOrder} ($S : NameModel $P) $[($xs : $types)]* :
          ForcingOrder.Regular $P (fun $p => $target $S $p $xs*) :=
        NameModel.regular_view (S := $S) $literal $env (fun $p => $atNames $S $p $xs*)))
    let translated ← xs.mapM fun x => `(NameModel.Action.rename $a $x)
    elabCommand (← `(command|
      /-- Transport a forcing assertion along an action on names. -/
      theorem $rename {$P : ForcingOrder} {$S : NameModel $P} {$p : ForcingOrder.Condition $P}
          {$g : ForcingOrder.Aut $P} $[{$xs : $types}]*
          (h : $target $S $p $xs*) ($a : NameModel.Action $S $g) :
          $target $S (ForcingOrder.Aut.act $g $p) $translated* :=
        ($moved (NameModel.Action.rename $a ∘ $env)).mp
          ((NameModel.Action.force $a $p $literal $env).mpr (($atNames $S $p $xs*).mpr h))))
    let subst := mkIdentFrom id (`_root_ ++ n ++ `forcing.subst)
    let tests ← (Array.range xs.size).mapM fun i => do
      let x : Ident := xs[i]!
      let z : Ident := y[i]!
      `(NameModel.eq $S $p $x $z)
    elabCommand (← `(command|
      /-- Substitute names forced equal at the given condition. -/
      theorem $subst {$P : ForcingOrder} {$S : NameModel $P} {$p : ForcingOrder.Condition $P}
          $[{$xs : $types}]* $[{$y : $types}]*
          (h : $target $S $p $xs*) $[($eqs : $tests)]* : $target $S $p $y* :=
        ($atNames $S $p $y*).mp
          (NameModel.force.subst (($atNames $S $p $xs*).mpr h) $compat)))
  let mono := mkIdentFrom id (`_root_ ++ n ++ `forcing.mono)
  elabCommand (← `(command|
    theorem $mono {$P : ForcingOrder} {$S : NameModel $P} {$p q : ForcingOrder.Condition $P}
        $[{$xs : $types}]* (h : $target $S $p $xs*) (hq : ForcingOrder.le $P q $p) :
        $target $S q $xs* := ForcingOrder.Regular.mono ($regular $S $xs*) h hq))

private def derive (id : Ident) (atom : Bool) : CommandElabM Unit := do
  let n ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  deriveView id n atom

/-- Derive a compositional forcing condition from a first-order formula. -/
elab "derive_forcing " id:ident : command => derive id false

/-- Give an atomic forcing view to an existing primitive with parameters. -/
elab "forcing_atom " id:ident : command => derive id true

end TopologyByExample.Forcing.Views
