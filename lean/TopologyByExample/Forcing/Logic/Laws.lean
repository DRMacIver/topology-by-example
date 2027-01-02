/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NamedAxioms
public import TopologyByExample.Forcing.Logic.SetDefinable
public meta import Lean.Elab.Command

/-!
# First-order laws from proofs over membership models

Use `derive_law P` on a theorem over an arbitrary membership
model. Each assumption of the form `[M.Has a]` contributes a
named axiom. Other parameters are quantified in the sentence.

The results `P.assumptions`, `P.formula` and `P.proof` record a
sufficient list and a checked derivability theorem for that list.
Different proofs of the same statement can use different lists.
The command makes no claim of minimality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.MembershipModel.Compiler

open Lean Meta Elab Command

private structure Law where
  code : Term
  rules : Array Ident
  assumptions : Array Ident
  introArgs : Array Ident
  proofArgs : Array Term

private def analyze (n : Name) (hm : Ident) (unfold : Array Name) : MetaM Law := do
  let info ← getConstInfo n
  forallTelescope info.type fun xs result => do
    unless (← isProp result) && !xs.isEmpty do
      throwError "expected a theorem about a membership model"
    let M := xs[0]!
    unless (← inferType M).isConstOf ``MembershipModel do
      throwError "the first parameter must be a membership model"
    let mut axioms := #[]
    let mut rest := #[]
    let mut introArgs := #[]
    let mut proofArgs : Array Term := #[]
    for x in xs[1...*] do
      let t ← inferType x
      if t.isAppOfArity ``Has 2 && t.appFn!.appArg! == M then
        let some a := t.appArg!.constName?
          | throwError "expected one named axiom, found {t.appArg!}"
        let ax := mkIdent a
        if !axioms.contains ax then axioms := axioms.push ax
        proofArgs := proofArgs.push
          (← `(MembershipModel.Models.named_has $hm $ax (by decide)))
      else
        rest := rest.push x
        let binder := mkIdent (.mkSimple s!"arg{rest.size}")
        introArgs := introArgs.push binder
        proofArgs := proofArgs.push binder
    let statement ← mkForallFVars rest result
    let (code, rules, parameters, _) ← quoteOpen M statement 0 unfold
    unless parameters.isEmpty do
      throwError "the statement uses a term with no defining relation: {parameters[0]!}"
    return ⟨code, rules, axioms, introArgs, proofArgs⟩

/-- Place generated definitions under a camel-case name, even when
the source theorem uses Lean's usual snake case for theorems. -/
def lawName : Name → Name
  | .str p s =>
    match s.splitOn "_" with
    | [] => .str p s
    | first :: more => .str p (more.foldl (fun out word => out ++ word.capitalize) first)
  | n => n

/-- Record a proof's model axioms and prove its sentence in the corresponding theory. -/
syntax "derive_law " ident (" unfolding " ident+)? : command

elab_rules : command
| `(command| derive_law $id:ident $[unfolding $extra:ident*]?) => do
  let decl ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let defs := extra.getD #[]
  let names ← defs.mapM fun d => liftCoreM <| realizeGlobalConstNoOverloadWithInfo d
  let m := mkIdent `V
  let hm := mkIdent `hm
  let a ← liftTermElabM <| analyze decl hm names
  let label (suffix : Name) := mkIdentFrom id (`_root_ ++ lawName decl ++ suffix)
  let code := label `formula
  let closed := label `closed
  let assumptions := label `assumptions
  let proof := label `proof
  let axioms := a.assumptions
  let body := a.code
  let args := a.proofArgs
  let vars := a.introArgs
  elabCommand (← `(command|
    /-- Named axiom assumptions of this proof. -/
    abbrev $assumptions : List SetAxiom := [$axioms,*]))
  elabCommand (← `(command|
    /-- The universal closure of the asserted law. -/
    def $code : ZFFormula := $body))
  elabCommand (← `(command|
    theorem $closed : ZFFormula.IsSentence $code := rfl))
  let hints : TSyntaxArray ``Parser.Tactic.simpLemma ← (#[code] ++ defs ++ a.rules).mapM
    fun i => `(Parser.Tactic.simpLemma| $i:term)
  let locals ← axioms.mapM fun ax =>
    `(tactic| haveI := MembershipModel.Models.named_has $hm $ax (by decide))
  let term ← `(@$id $m $args*)
  let term ← if vars.isEmpty then pure term else `(fun $vars* => $term)
  let finish ← `(tactic|
    simpa (disch := first | assumption | set_definable) only
      [Included.eval_formula, Ne, eval_imp, eval_iff, eval_or,
       eval_all, eval_ex, eval_mem, eval_eq, eval_not, eval_and, cons_zero, cons_succ,
       $hints,*] using! $term)
  let steps := locals.push finish
  elabCommand (← `(command|
    /-- First-order derivability with precisely the listed background. -/
    theorem $proof : Provable (AxiomSystem.named $assumptions).theory $code := by
      apply AxiomSystem.prove
      intro $m $hm ρ
      $steps:tactic*))

end TopologyByExample.Forcing.MembershipModel.Compiler
