/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingPrinciples
public import TopologyByExample.Forcing.Logic.ForcedLaws

public meta import Lean.Elab.Command

/-!
# Laws and counterexamples from pointwise topology statements

Read the conclusion and hypotheses from the definition of a principle
with one space parameter. Generate its specialization and a first-order
test for counterexamples. Each generated declaration has a proof against
the original definition. This command leaves the definition and its
first-order syntax unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.SpaceRules

open Lean Meta Elab Command MembershipModel MembershipModel.Topology


private structure Rule where
  args : Array Ident
  hypotheses : Array Ident
  statement : Term
  failure : Term

private def names (xs : Array Expr) : MetaM (Array Ident) :=
  xs.mapM fun x => do return mkIdent (← x.fvarId!.getDecl).userName.eraseMacroScopes

private def analyze (n : Name) : MetaM Rule := do
  let some v := (← getConstInfo n).value? | throwError "expected a definition"
  lambdaTelescope v fun ms e => do
    unless ms.size == 1 && e.isAppOfArity ``Exists 2 do
      throwError "expected an existentially quantified copy of the natural numbers"
    lambdaTelescope e.appArg! fun ws body => do
      unless ws.size == 1 && body.isAppOfArity ``And 2 &&
          body.appFn!.appArg!.isAppOfArity ``Naturals 2 &&
          body.appArg!.isAppOfArity ``ForSpaces 2 do
        throwError "expected Naturals followed by ForSpaces"
      lambdaTelescope body.appArg!.appArg! fun xs rule => do
        unless xs.size == 2 do throwError "expected a carrier and its open sets"
        let mut premises := #[]
        let mut goal := rule
        while goal.isForall do
          unless !goal.bindingBody!.hasLooseBVars && (← isProp goal.bindingDomain!) do
            throwError "additional quantified data require a separate test"
          premises := premises.push goal.bindingDomain!
          goal := goal.bindingBody!
        let mut counter := mkNot goal
        for pre in premises.reverse do counter := mkAnd pre counter
        let test ← mkAppM ``IsTopology #[ms[0]!, xs[0]!, xs[1]!]
        let args ← names (ms ++ ws ++ xs)
        let hypotheses := (Array.range premises.size).map fun i => mkIdent (.mkSimple s!"prem{i}")
        let statement ← PrettyPrinter.delab rule
        let failure ← PrettyPrinter.delab (mkAnd test counter)
        return { args, hypotheses, statement, failure }

/-- Generate rules in membership models and on forcing names from the same definition. -/
elab "derive_space_rules " id:ident : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let r ← liftTermElabM <| analyze n
  let label (suffix : Name) := mkIdentFrom id (`_root_ ++ n ++ suffix)
  let M := r.args[0]!
  let w := r.args[1]!
  let X := r.args[2]!
  let t := r.args[3]!
  let hs := r.hypotheses
  let result := r.statement
  let bad := label `Counterexample
  let failure := r.failure
  let onSpace := label `onSpace
  let find := label `counterexample
  let refute := label `Counterexample.refute
  elabCommand (← `(command|
    /-- The hypotheses hold in this space and the conclusion fails. -/
    def $bad ($M : MembershipModel) ($w $X $t : MembershipModel.Domain $M) : Prop :=
      $failure))
  elabCommand (← `(command| derive_membership $bad))
  elabCommand (← `(command|
    /-- Apply this principle using any verified copy of the natural numbers. -/
    theorem $onSpace {$M : MembershipModel} [MembershipModel.Has $M .extensionality]
        {$w $X $t : MembershipModel.Domain $M} (h : $id $M)
        (hw : MembershipModel.Naturals $M $w) (ht : IsTopology $M $X $t) : $result := by
      obtain ⟨a, ha, law⟩ := h
      rw [ha.unique hw] at law
      exact law $X $t ht))
  elabCommand (← `(command|
    theorem $find {$M : MembershipModel} {$w : MembershipModel.Domain $M}
        (hn : ¬ $id $M) (hw : MembershipModel.Naturals $M $w) :
        ∃ X t, $bad $M $w X t := by
      apply Classical.byContradiction
      intro none
      apply hn
      refine ⟨$w, hw, fun $X $t ht $hs* => ?_⟩
      exact Classical.byContradiction fun fail => none ⟨$X, $t, ht, $hs,*, fail⟩))
  elabCommand (← `(command|
    theorem $refute {$M : MembershipModel} [MembershipModel.Has $M .extensionality]
        {$w $X $t : MembershipModel.Domain $M} (bad : $bad $M $w $X $t)
        (hw : MembershipModel.Naturals $M $w) : ¬ $id $M := by
      obtain ⟨ht, $hs,*, fail⟩ := bad
      exact fun h => fail ($onSpace h hw ht $hs*)))
  let witness := label `witness
  let fw := label `forcing.witness
  elabCommand (← `(command|
    /-- A counterexample including the chosen copy of the natural numbers. -/
    theorem $witness {$M : MembershipModel} [MembershipModel.Has $M .extensionality]
        [MembershipModel.Has $M .separation] [MembershipModel.Has $M .infinity]
        (hn : ¬ $id $M) :
        ∃ w X t, MembershipModel.Naturals $M w ∧ $bad $M w X t := by
      obtain ⟨w, hw⟩ := exists_naturals (M := $M)
      obtain ⟨X, t, bad⟩ := $find hn hw
      exact ⟨w, X, t, hw, bad⟩))
  for key in #[onSpace, find, refute, witness] do
    elabCommand (← `(command| derive_law $key))

  let iffName := label `failure_iff
  let forcingName := label `forcing.failure_iff
  let ff := label `forcing.find
  let fr := label `Counterexample.forcing.refute
  let fo := label `forcing.onSpace
  let fc := label `Counterexample.forcing
  let formula := label `formula
  let ass := label `Counterexample.refute.assumptions
  elabCommand (← `(command|
    theorem $iffName {$M : MembershipModel} [MembershipModel.Has $M .extensionality]
        {$w : MembershipModel.Domain $M} (hw : MembershipModel.Naturals $M $w) :
        ¬ $id $M ↔ ∃ X t, $bad $M $w X t :=
      ⟨fun h => $find h hw, fun ⟨_, _, h⟩ => $refute h hw⟩))
  elabCommand (← `(command| derive_forcing $bad))
  elabCommand (← `(command| derive_forcing_law $onSpace as $fo))
  elabCommand (← `(command| derive_forcing_law $find as $ff))
  elabCommand (← `(command| derive_forcing_law $witness as $fw))
  elabCommand (← `(command| derive_forcing_law $refute as $fr))
  elabCommand (← `(command|
    /-- A forced failure is equivalent to counterexamples densely below the condition.
    The carrier and the topology are both supplied at that strengthening. -/
    theorem $forcingName {P : ForcingOrder} {S : NameModel P} {p : P.Condition}
        {w : S.Name} (hw : Naturals.forcing S p w)
        (he : S.ForcesTheory p (AxiomSystem.named $ass).theory) :
        S.Forces p (ZFFormula.not $formula) ↔
          P.DenseBelow p (fun q => ∃ X τ, $fc S q w X τ) :=
      ⟨fun h => $ff h hw, fun h => NameModel.Forces.of_dense
        (h.map fun _ hq ⟨_, _, k⟩ => $fr k (hw.mono hq) (he.mono hq))⟩))

end TopologyByExample.Forcing.SpaceRules
