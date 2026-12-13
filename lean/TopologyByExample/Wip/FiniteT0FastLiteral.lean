/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullGroupCertBasic
public meta import Lean.Data.Json
public meta import Lean.Elab.Term

/-!
# Group certificate literals

The finite space witnesses contain large nested lists of letters and conjugates.
Read these as JSON arrays to avoid elaborating each list, numeral and anonymous
constructor separately. The result consists entirely of ordinary constructors
and natural number literals. The kernel checks the same certificate predicates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public meta section

namespace TopologyByExample.GroupCert.Literal
open Lean

private def list (ty : Expr) (read : Json → Except String Expr) (j : Json) :
    Except String Expr := do
  let xs ← j.getArr?
  let vals ← xs.mapM read
  return vals.foldr (fun a b ↦ mkApp3 (mkConst ``List.cons [.zero]) ty a b)
    (mkApp (mkConst ``List.nil [.zero]) ty)

private def num (j : Json) : Except String Expr := do
  return mkRawNatLit (← j.getNat?)

private def word := list (mkConst ``Nat) num

private def words := list (mkApp (mkConst ``List [.zero]) (mkConst ``Nat)) word

private def factor (j : Json) : Except String Expr := do
  let #[w, n, b] ← j.getArr? | throw "expected a factor"
  return mkApp3 (mkConst ``Factor.mk) (← word w) (← num n) (toExpr (← b.getBool?))

private def nested (ty : Expr) (read : Json → Except String Expr) :=
  list (mkApp (mkConst ``List [.zero]) ty) (list ty read)

private def steps := nested (mkConst ``Factor) factor

private def readCert (j : Json) : Except String Expr := do
  match ← j.getArr? with
  | #[.num n, r] => return mkApp2 (mkConst ``Pres.mk) (← num (.num n)) (← words r)
  | #[t, l] =>
    let table := nested (mkApp (mkConst ``List [.zero]) (mkConst ``Nat)) word
    return mkApp2 (mkConst ``Derivation.mk) (← table t) (← steps l)
  | #[f, g, a, b, c, d] =>
    return mkAppN (mkConst ``Tietze.mk)
      #[← words f, ← words g, ← steps a, ← steps b, ← steps c, ← steps d]
  | _ => throw "unknown group certificate"

/-- Elaborate a generated group certificate directly as constructor applications. -/
elab "groupCert% " s:str : term => do
  match Json.parse s.getString >>= readCert with
  | .ok e => return e
  | .error msg => throwError "{msg}"

end TopologyByExample.GroupCert.Literal
