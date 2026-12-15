/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Projection

/-!
# From catalogue proofs to the clauses of a projection

Each implication has ordered hypotheses, including its side conditions, and either a
signed conclusion or a contradiction. Its curried type accepts the original proof directly.
The external SAT solver consumes the same data, with one blocking clause per projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Slices.Sparse.Projection

/-- A law in the order of the binders in its catalogue theorem. -/
structure Law (n : ℕ) where
  /-- Property hypotheses and side conditions. -/
  premises : List (Literal n)
  /-- An absent conclusion denotes False. -/
  result : Option (Literal n)

variable {n : ℕ}

/-- The disjunction equivalent to the implication. -/
def Law.clause (l : Law n) : List (Literal n) :=
  l.premises.map (fun p => (p.1, !p.2)) ++ l.result.toList

/-- Interpret a signed property. -/
def meaning (P : Fin n → Prop) (l : Literal n) : Prop :=
  if l.2 then P l.1 else ¬ P l.1

/-- Bind the premises in order. -/
def needs (P : Fin n → Prop) (goal : Prop) : List (Literal n) → Prop
  | [] => goal
  | i :: rest => meaning P i → needs P goal rest

/-- The proposition to be supplied by the catalogue. -/
def Law.Valid (P : Fin n → Prop) (l : Law n) : Prop :=
  needs P (match l.result with | none => False | some i => meaning P i) l.premises

theorem Law.sound (P : Fin n → Prop) (l : Law n) (h : l.Valid P) :
    Satisfies l.clause (fun j => @decide (P j) (Classical.propDecidable _)) := by
  classical
  by_contra miss
  have applyAll (xs : List (Literal n)) (goal : Prop) (pr : needs P goal xs)
      (all : ∀ i ∈ xs, meaning P i) : goal := by
    induction xs with
    | nil => exact pr
    | cons i xs ih =>
      exact ih (pr (all i List.mem_cons_self))
        (fun j hj => all j (List.mem_cons_of_mem _ hj))
  have conclusion := applyAll _ _ h (by
    rintro ⟨i, b⟩ hi
    by_contra hn
    apply miss
    exact ⟨(i, !b), List.mem_append_left _ (List.mem_map.mpr ⟨_, hi, rfl⟩),
      by cases b <;> simp_all [meaning]⟩)
  cases he : l.result with
  | none => rw [he] at conclusion; exact conclusion
  | some i =>
    rcases i with ⟨j,b⟩
    refine miss ⟨(j,b), List.mem_append_right _ (by simp [he]), ?_⟩
    cases b <;> simp_all [meaning]

/-- Evidence for all leaves, with the same shape as the data. -/
def Table.All {α : Type} (p : α → Prop) : Table α → Prop
  | .leaf x => p x
  | .fork _ x y => x.All p ∧ y.All p

theorem Table.All.get {α : Type} {p : α → Prop} {t : Table α} (h : t.All p) (i : ℕ) :
    p (t.get i) := by
  induction t with
  | leaf _ => exact h
  | fork _ x y hx hy => rw [Table.get]; split <;> [exact hx h.1; exact hy h.2]

end TopologyByExample.Slices.Sparse.Projection

public meta section
open Lean TopologyByExample.Slices.Sparse TopologyByExample.Slices.Sparse.Projection

/-- Read certificate data. The file need not be trusted. -/
def readData {α : Type} [FromJson α] (file : String) : MetaM α := do
  let result := Json.parse (← IO.FS.readFile file) >>= fromJson?
  match result with
  | .ok x => return x
  | .error msg => throwError "{file}: {msg}"

/-- A catalogue declaration, signed one-based premises and a conclusion (zero for False). -/
abbrev LawData := Array (String × Array Int × Int)

/-- Decode the law table. -/
elab "read_laws%" size:num file:str : term => do
  let n := size.getNat
  let data : LawData ← readData file.getString
  let lit := mkApp (mkConst ``TopologyByExample.Slices.Sparse.Literal) (mkRawNatLit n)
  let law := mkApp (mkConst ``Law) (mkRawNatLit n)
  let decode (i : Int) : MetaM Expr := do
    if i == 0 || i.natAbs > n then throwError "invalid literal {i}"
    return mkApp4 (mkConst ``Prod.mk [.zero, .zero]) (mkApp (mkConst ``Fin) (mkRawNatLit n))
      (mkConst ``Bool) (mkApp2 (mkConst ``Certificate.bounded) (mkRawNatLit (n-1))
        (mkRawNatLit (i.natAbs-1))) (toExpr (i > 0 : Bool))
  if data.isEmpty then throwError "empty law table"
  let entries ← data.mapM fun (_, hs, c) => do
    let result ← if c == 0 then pure (mkApp (mkConst ``Option.none [.zero]) lit)
      else pure (mkApp2 (mkConst ``Option.some [.zero]) lit (← decode c))
    return mkApp3 (mkConst ``Law.mk) (mkRawNatLit n)
      (← Meta.mkListLit lit (← hs.toList.mapM (fun x => do decode x))) result
  return tableExpr law entries

/-- Apply each proof at the given carrier and topology. Only kernel typechecking can
establish that the cited proofs really have the types specified by the data. -/
elab "certify_laws%" file:str x:ident t:ident : term => do
  let data : LawData ← readData file.getString
  let X ← Elab.Term.elabTerm x none
  let T ← Elab.Term.elabTerm t none
  let some u := (← Meta.getLevel X).dec | throwError "expected a type"
  let rec tree (lo len : Nat) : MetaM Expr := do
    if len ≤ 1 then
      let name := data[lo]!.1.toName
      return mkApp2 (mkConst name [u]) X T
    let mid := len / 2
    Meta.mkAppM ``And.intro #[← tree lo mid, ← tree (lo + mid) (len - mid)]
  termination_by len
  decreasing_by all_goals omega
  tree 0 data.size
