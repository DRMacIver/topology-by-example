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
the last argument supplies these at the condition. Consecutive
existentials in the conclusion produce simultaneous witnesses on a
dense set. Negated sentences use the literal forced negation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.NameModel

/-- A negative view rules out every stronger condition forcing the
positive sentence. Failure at the starting condition alone is weaker. -/
theorem negative_view {P : ForcingOrder} {S : NameModel P} {p : P.Condition}
    {φ : ZFFormula} (hc : φ.IsSentence) {D : P.Condition → Prop}
    (he : ∀ q, S.Forces q φ ↔ D q) :
    S.Forces p φ.not ↔ ∀ q, P.le q p → ¬ D q := by
  rw [forces_not hc]
  exact forall_congr' fun q => imp_congr_right fun _ => not_congr (he q)

theorem Forces.of_dense {P : ForcingOrder} {S : NameModel P} {p : P.Condition}
    {φ : ZFFormula} (h : P.DenseBelow p fun q => S.Forces q φ) : S.Forces p φ :=
  fun ρ => force.of_dense (h.map fun _ _ k => k ρ)

end TopologyByExample.Forcing.NameModel

end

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
          unused out s!"param{out.size}" else mkIdent name
        out := out.push id
    return out

private def negative? (S p : Ident) (e : Expr) : MetaM (Option (Term × Term)) := do
  unless e.isAppOfArity ``ZFFormula.not 1 do return none
  let a := e.appArg!.consumeMData
  if a.isAppOfArity ``MembershipModel.stated 2 then
    let some n := a.appFn!.appArg!.constName? | return none
    let code := mkIdent n
    let law ← `(NameModel.forces_not (S := $S) (p := $p) (φ := $code) (by rfl))
    return some (← `(NameModel.Forces $S $p (ZFFormula.not $code)), law)
  let some n := a.constName? | return none
  let root := n.getPrefix
  unless n == root ++ `formula && (← getEnv).contains (root ++ `forced) do return none
  let code := mkIdent n
  let closed := mkIdent (root ++ `closed)
  let forced := mkIdent (root ++ `forced)
  let law ← `(NameModel.negative_view (p := $p) $closed ($forced $S))
  return some (← `(NameModel.Forces $S $p (ZFFormula.not $code)), law)

/-- Strip the outer universal quantifiers and implication premises.
Apply them at p itself. Nested quantifiers in a premise or conclusion
still use all strengthenings as required by the forcing semantics. -/
private partial def specialize (P S p : Ident) (names : Array Ident) (r : Rule) (e : Expr) :
    MetaM (Rule × Expr) := do
  let e := e.consumeMData
  if e.isAppOfArity ``ZFFormula.all 1 then
    let some x := names[r.names.size]? | throwError "missing name for quantified object"
    let r := { r with names := r.names.push x, args := r.args.push x }
    return ← specialize P S p names r e.appArg!
  if e.isAppOfArity ``ZFFormula.imp 2 then
    let premise := e.appFn!.appArg!.consumeMData
    let h := unused (names ++ r.hypotheses) s!"h{r.hypotheses.size}"
    let (t, arg) ← if let some (ty, law) ← negative? S p premise then
      pure (ty, ← `(($law).mp $h))
    else pure (← openView P S p r.names.reverse premise, (h : Term))
    let args := r.args.push p |>.push (← `(ForcingOrder.refl $P $p)) |>.push arg
    let r := { r with hypotheses := r.hypotheses.push h, types := r.types.push t, args }
    return ← specialize P S p names r e.appArg!
  return (r, e)

/-- Keep the earlier names, choosing the later witnesses below the
conditions that supplied the earlier ones. -/
private partial def gather (xs avoid kept : Array Ident) (src : Term) : MetaM Term := do
  if xs.size < 2 then
    if kept.isEmpty then return src
    let h := unused avoid "lastWitness"
    let mut result : Term := h
    for x in kept.reverse do result ← `(Exists.intro $x $result)
    return ← `(ForcingOrder.DenseBelow.map $src (fun _ _ $h => $result))
  let x := xs[0]!
  let h := unused avoid s!"nextWitness{kept.size}"
  let inner ← gather (xs.eraseIdx! 0) (avoid.push h) (kept.push x) h
  `(ForcingOrder.DenseBelow.bind $src (fun _ _ pair =>
    Exists.elim pair fun $x $h => $inner))

private def conclude (P S p : Ident) (r : Rule) (e : Expr) (src : Term) :
    MetaM (Term × Term) := do
  if let some (ty, law) ← negative? S p e then return (ty, ← `(($law).mpr $src))
  let mut body := e
  let mut xs := #[]
  let taken := r.names ++ r.hypotheses
  while body.isAppOfArity ``ZFFormula.ex 1 do
    xs := xs.push (unused (taken ++ xs) s!"witness{xs.size}")
    body := body.appArg!.consumeMData
  if xs.size < 2 then return (← openView P S p r.names.reverse e, src)
  let q := unused taken "stage"
  let mut payload ← openView P S q (r.names ++ xs).reverse body
  for x in xs.reverse do
    payload ← `(Exists (fun ($x : NameModel.Name $S) => $payload))
  return (← `(ForcingOrder.DenseBelow $P $p (fun $q => $payload)),
    ← gather xs (taken ++ xs) #[] src)

/-- Replay a checked first-order law at a condition with named parameters. -/
elab "derive_forcing_law " id:ident " as " out:ident : command => do
  let source ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let n := MembershipModel.Compiler.lawName source
  let label (suffix : Name) := mkIdentFrom id (`_root_ ++ n ++ suffix)
  let some f := (← getConstInfo (n ++ `formula)).value?
    | throwError "expected a law from derive_law"
  let P := mkIdent `P
  let S := mkIdent `S
  let p := mkIdent `p
  let names ← liftTermElabM <| parameterNames source
  let (r, goal) ← liftTermElabM <| specialize P S p names {} f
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
  let src ← `(($forced $S $p).mp (NameModel.ForcesTheory.sound $theory $proof) $args*)
  let (result, solution) ← liftTermElabM <| conclude P S p r goal src
  deriveView id n false
  elabCommand (← `(command|
    /-- The model theorem specialized to names and forced hypotheses at a condition. -/
    theorem $out {$P : ForcingOrder} {$S : NameModel $P} {$p : ForcingOrder.Condition $P}
        $[{$xs : $types}]* $[($hs : $ts)]* : $result := $solution))

end TopologyByExample.Forcing.Views
