/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.Certificates.ZFSentence
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public meta import TopologyByExample.Forcing.FormulaMeta.Attr
public meta import Lean.Elab.Command

/-!
# Register a set-theoretic definition

`derive_zf Foo` proves `Foo.uniform` and registers it with `uform_auto` and
`in_model`. It reads the arity and the presence of a model argument from the
declaration. A predicate of a ZF model alone gives `Foo.statement`, the fixed
sentence used by the forcing API, along with `Foo.exists_sentence_zf`.
`derive_zf Foo unfolding Bar` additionally unfolds a local abbreviation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.FormulaMeta

open Lean Meta Elab Command

/-- The explicit set arguments are the slots of the formula. -/
private def signature (decl : Name) : MetaM (Bool × Nat × Bool × Bool) := do
  let info ← getConstInfo decl
  forallTelescope info.type fun xs result ↦ do
    let model ← if xs.isEmpty then pure false else do
      let ty ← inferType xs[0]!
      pure (ty.isAppOfArity ``Set 1 && ty.appArg!.isConstOf ``ZFSet)
    let (hasInst, zfc) ← if !model || xs.size < 2 then pure (false, false) else do
      let inst ← inferType xs[1]!
      let strong := inst.isAppOfArity ``TransitiveModel 1
      let weak := inst.isAppOfArity ``TransitiveZF 1
      pure ((strong || weak) && inst.appArg! == xs[0]!, strong)
    let start := if hasInst then 2 else if model then 1 else 0
    for x in xs[start...*] do
      let ty ← inferType x
      unless ty.isConstOf ``ZFSet && (← x.fvarId!.getDecl).binderInfo.isExplicit do
        throwError "expected explicit ZFSet arguments after the optional model, got {x} : {ty}"
    unless result.isProp || result.isConstOf ``ZFSet do
      throwError "expected a predicate or a ZFSet term, got {result}"
    return (model, xs.size - start, result.isProp, zfc)

/-- Derive and register the uniformity lemma of a predicate or a set-valued operation. -/
syntax "derive_zf " ident (" unfolding " ident+)? : command

elab_rules : command
| `(command| derive_zf $id:ident $[unfolding $extra:ident*]?) => do
  let decl ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let (model, arity, pred, zfc) ← liftTermElabM <| signature decl
  let ds := #[id] ++ extra.getD #[]
  if model && arity == 0 && pred then
    let thm := mkIdentFrom id (id.getId ++ `exists_sentence)
    if zfc then
      elabCommand (← `(command|
        /-- One closed sentence works in every transitive model of ZFC. -/
        theorem $thm : HasSentence (fun M _ ↦ $id M) :=
          HasSentence.of_uniform (by unfold $ds:ident*; uform_auto)))
    else
      let weak := mkIdentFrom id (id.getId ++ `exists_sentence_zf)
      elabCommand (← `(command|
        /-- One closed sentence works in every transitive model of ZF. -/
        theorem $weak : HasSentenceZF (fun M _ ↦ $id M) :=
          HasSentenceZF.of_uniform (by unfold $ds:ident*; uform_auto)))
      let code := mkIdentFrom id (id.getId ++ `statement)
      elabCommand (← `(command|
        /-- A fixed closed statement for use with ordinary or symmetric forcing. -/
        noncomputable def $code : Statement (fun M _ ↦ $id M) := HasSentenceZF.statement $weak))
      elabCommand (← `(command|
        /-- The ZF result restricted to transitive models of ZFC. -/
        theorem $thm : HasSentence (fun M _ ↦ $id M) := HasSentenceZF.zfc $weak))
    return
  let thm := mkIdentFrom id (id.getId ++ `uniform)
  let mut app ← if model then `(term| $id M) else `(term| $id)
  for i in [:arity] do
    app ← `(term| $app (ρ $(quote i)))
  let body ← `(term| fun M _ ρ ↦ $app)
  if !zfc && pred then
    elabCommand (← `(command|
      /-- This predicate is uniformly definable without Choice. -/
      @[zf_formula] theorem $thm {Δ : Set ZFSet → Prop} :
          TreePoset.UniformOver Δ $body := by
        unfold $ds:ident*
        uform_auto))
  else if !zfc then
    elabCommand (← `(command|
      /-- This operation is a uniform term without Choice. -/
      @[zf_term] theorem $thm {Δ : Set ZFSet → Prop} :
          CaptureFormula.TermOver Δ $body := by
        unfold $ds:ident*
        uform_auto))
  else if pred then
    elabCommand (← `(command|
      /-- This predicate is uniform in its set parameters. -/
      @[zf_formula] theorem $thm : TreePoset.Uniform $body := by
        unfold $ds:ident*
        uform_auto))
  else
    elabCommand (← `(command|
      /-- This operation is a uniform term in its set parameters. -/
      @[zf_term] theorem $thm : CaptureFormula.Term $body := by
        unfold $ds:ident*
        uform_auto))

/-- Use the explicit sentence of a predicate of arbitrary membership structures.
The bridge relates its reading on transitive classes to the internal API. -/
syntax "interpret_membership " ident " from " ident " using " ident : command

elab_rules : command
| `(command| interpret_membership $id:ident from $src:ident using $bridge:ident) => do
  let decl ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo src
  let φ := mkIdent (decl ++ `formula)
  let closed := mkIdent (decl ++ `closed)
  let holds := mkIdent (decl ++ `holds)
  let code := mkIdentFrom id (id.getId ++ `statement)
  let meaning := mkIdentFrom id (id.getId ++ `meaning)
  let weak := mkIdentFrom id (id.getId ++ `exists_sentence_zf)
  let strong := mkIdentFrom id (id.getId ++ `exists_sentence)
  elabCommand (← `(command|
    /-- The same first-order sentence in arbitrary structures and in forcing. -/
    @[expose] def $code : Statement (fun M _ ↦ $id M) :=
      ⟨$φ, $closed, fun M _ ↦
        (MembershipModel.holds_ofClass TransitiveZF.nonempty $closed).symm.trans
          (($holds _).trans $bridge)⟩))
  elabCommand (← `(command|
    /-- This interpretation needs no structural hypothesis on V. -/
    theorem $meaning (V : MembershipModel) : V.Holds (Statement.sentence $code) ↔ $src V :=
      $holds V))
  elabCommand (← `(command|
    /-- Uniform over transitive models of ZF. -/
    theorem $weak : HasSentenceZF (fun M _ ↦ $id M) := Statement.hasSentence $code))
  elabCommand (← `(command|
    /-- The same statement on restricting to models of ZFC. -/
    theorem $strong : HasSentence (fun M _ ↦ $id M) := HasSentenceZF.zfc $weak))

end TopologyByExample.Forcing.FormulaMeta
