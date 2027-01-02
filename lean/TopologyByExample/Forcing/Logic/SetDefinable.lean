/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Compile
public meta import Lean.Elab.Tactic

/-!
# Local first-order definitions with parameters

Use `set_definable` for a class or relation in a proof. Objects which
are independent of the bound variables become parameters. A variable
from a larger model cannot inadvertently provide a parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

variable {M : MembershipModel.{u}}

theorem ClassDef.by_parameters {P : M.Domain → Prop} (φ : ZFFormula)
    (σ : M.Domain → Nat → M.Domain) (h : ∀ d x, M.eval φ (cons x (σ d)) ↔ P x) :
    M.ClassDef P := by
  obtain ⟨d⟩ := M.nonempty
  exact (ClassDef.of_eval φ (σ d)).congr (h d)

theorem RelDef.by_parameters {P : M.Domain → M.Domain → Prop} (φ : ZFFormula)
    (σ : M.Domain → Nat → M.Domain) (h : ∀ d x y, M.eval φ (cons x (cons y (σ d))) ↔ P x y) :
    M.RelDef P := by
  obtain ⟨d⟩ := M.nonempty
  exact (RelDef.of_eval φ (σ d)).congr (h d)

end TopologyByExample.Forcing.MembershipModel

public meta section

namespace TopologyByExample.Forcing.MembershipModel.Compiler

open Lean Meta Elab Tactic

/-- Derive first-order definability of a class or binary relation.
Local predicates are expanded automatically. List global abbreviations after `unfolding`. -/
syntax "set_definable" (" unfolding " ident+)? : tactic

elab_rules : tactic
| `(tactic| set_definable $[unfolding $extra:ident*]?) => withMainContext do
  let target ← instantiateMVars (← getMainTarget)
  let goal ← if target.isAppOfArity ``ClassDef 2 || target.isAppOfArity ``RelDef 2 then
    pure target
  else do
    -- E.g. TernaryDef is a binary relation on a coded pair and an object.
    pure ((← unfoldDefinition? target).getD target)
  let arity ←
    if goal.isAppOfArity ``ClassDef 2 then pure 1
    else if goal.isAppOfArity ``RelDef 2 then pure 2
    else throwError "expected a ClassDef or RelDef goal"
  let defs := extra.getD #[]
  let names ← defs.mapM fun d => liftM (m := CoreM) (realizeGlobalConstNoOverloadWithInfo d)
  let model := goal.appFn!.appArg!
  let mut known := #[]
  for decl in ← getLCtx do
    let type := decl.type.consumeTypeAnnotations
    if type.isAppOfArity ``ClassDef 2 || type.isAppOfArity ``RelDef 2 ||
        type.isAppOfArity ``MapDef 2 then
      known := known.push (decl.toExpr, ← Term.exprToSyntax decl.toExpr)
  let (φ, rules, params, streams) ← quoteOpen model goal.appArg! arity names known
  let domain ← mkAppM ``MembershipModel.Domain #[model]
  let σ ← withLocalDeclD `d domain fun d => do
    let mut tail ← withLocalDeclD `n (mkConst ``Nat) fun n => mkLambdaFVars #[n] d
    for s in streams.reverse do tail ← mkAppM ``Parameters.merge #[s, tail]
    for t in params.reverse do tail ← mkAppM ``cons #[t, tail]
    Term.exprToSyntax (← mkLambdaFVars #[d] tail)
  let proof := if arity == 1 then mkIdent ``ClassDef.by_parameters
    else mkIdent ``RelDef.by_parameters
  let hints : TSyntaxArray ``Parser.Tactic.simpLemma ← (defs ++ rules).mapM
    fun i => `(Parser.Tactic.simpLemma| $i:term)
  evalTactic (← `(tactic|
    (refine $proof $φ $σ ?_
     intros
     simp (disch := first
        | assumption
        | (intro n; simp only [cons_succ, Parameters.first, Parameters.rest] <;> try rfl; done)
        | set_definable) only [Included.eval_formula, Ne, eval_imp, eval_iff, eval_or,
      eval_all, eval_ex, eval_mem, eval_eq, eval_not, eval_and, cons_zero, cons_succ,
      $hints,*] <;> try rfl
     done)))

end TopologyByExample.Forcing.MembershipModel.Compiler
