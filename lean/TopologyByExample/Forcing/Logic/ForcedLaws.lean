/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Laws
public import TopologyByExample.Forcing.Logic.ForcedAssumptions
public import TopologyByExample.Forcing.Logic.ForcingViews
public meta import Lean.Elab.Command

/-!
# Using a model theorem at a condition

After `derive_law P`, the command `derive_forcing_law P as Q`
generates the ordinary forcing view and its specialization to
the current condition. It introduces the name parameters and the
forced premises of P directly. When P has named assumptions,
the last argument supplies these at the condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Forcing.Views

open Lean Meta Elab Command

private structure Rule where
  names : Array Ident := #[]
  hypotheses : Array Ident := #[]
  types : Array Term := #[]
  args : Array Term := #[]

/-- Keep the argument names of the source theorem when unambiguous.
These names matter when a quantified object must be specified by hand. -/
private def parameterNames (n : Name) : MetaM (Array Ident) := do
  forallTelescope (← getConstInfo n).type fun xs _ => do
    let d ← mkAppM ``MembershipModel.Domain #[xs[0]!]
    let mut out := #[]
    for x in xs[1...*] do
      if ← isDefEq (← inferType x) d then
        let name := (← x.fvarId!.getDecl).userName.eraseMacroScopes
        let used := out.map (·.getId)
        let id := if name.isAnonymous || name.isInternal || used.contains name ||
            #[`P, `S, `p, `background].contains name then
          mkIdent (.mkSimple s!"param{out.size}") else mkIdent name
        out := out.push id
    return out

/-- Strip the outer universal quantifiers and implication premises.
Apply them at p itself. Nested quantifiers in a premise or conclusion
still use all strengthenings as required by the forcing semantics. -/
private partial def specialize (P S p : Ident) (names : Array Ident) (r : Rule) (e : Expr) :
    MetaM (Rule × Term) := do
  let e := e.consumeMData
  if e.isAppOfArity ``ZFFormula.all 1 then
    let some x := names[r.names.size]? | throwError "missing name for quantified object"
    let r := { r with names := r.names.push x, args := r.args.push x }
    return ← specialize P S p names r e.appArg!
  if e.isAppOfArity ``ZFFormula.imp 2 then
    let t ← openView P S p r.names.reverse e.appFn!.appArg!
    let h := mkIdent (.mkSimple s!"h{r.hypotheses.size}")
    let args := r.args.push p |>.push (← `(ForcingOrder.refl $P $p)) |>.push h
    let r := { r with hypotheses := r.hypotheses.push h, types := r.types.push t, args }
    return ← specialize P S p names r e.appArg!
  return (r, ← openView P S p r.names.reverse e)

/-- Replay a checked first-order law at a condition with named parameters. -/
elab "derive_forcing_law " id:ident " as " out:ident : command => do
  let n ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let label (suffix : Name) := mkIdentFrom id (`_root_ ++ n ++ suffix)
  let some f := (← getConstInfo (n ++ `formula)).value?
    | throwError "expected a law from derive_law"
  let P := mkIdent `P
  let S := mkIdent `S
  let p := mkIdent `p
  let names ← liftTermElabM <| parameterNames n
  let (r, result) ← liftTermElabM <| specialize P S p names {} f
  let xs := r.names
  let args := r.args
  let types ← xs.mapM fun _ => `(NameModel.Name $S)
  let mut hs := r.hypotheses
  let mut ts := r.types
  let ax := label `assumptions
  let empty ← liftTermElabM do
    isDefEq (mkConst (n ++ `assumptions)) (← mkListLit (mkConst ``SetAxiom) [])
  let theory ← if empty then `(NameModel.empty_background $S $p) else do
    let ht := mkIdent `background
    hs := hs.push ht
    ts := ts.push (← `(NameModel.ForcesTheory $S $p (AxiomSystem.named $ax).theory))
    pure (ht : Term)
  let forced := label `forced
  let proof := label `proof
  elabCommand (← `(command| derive_forcing $id))
  elabCommand (← `(command|
    /-- The model theorem specialized to names and forced hypotheses at a condition. -/
    theorem $out {$P : ForcingOrder} {$S : NameModel $P} {$p : ForcingOrder.Condition $P}
        $[{$xs : $types}]* $[($hs : $ts)]* : $result :=
      ($forced $S $p).mp (NameModel.ForcesTheory.sound $theory $proof) $args*))

end TopologyByExample.Forcing.Views
