/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Basic
public import Mathlib.Data.Nat.Bitwise

/-!
# Checking construction recipes

Give a separate index to each signed property and side condition. A rule may use facts
about either argument and facts already established about the result. A recipe supplies
a list of rule indices at each node. Failed applications add nothing. In particular,
cycles cannot establish a fact without a starting premise.

The invariant is that every accumulated fact holds of the current space. One step
preserves it by the corresponding transfer theorem. Induction over the program and then
the construction tree establishes it for a whole recipe. Checking a row asks for the
appropriate signed fact at every coordinate, including negative coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Slices.Recipe

/-- A Horn rule on the two inputs and the space being constructed. -/
structure Rule where
  /-- Requirements on the first input. -/
  left : List ℕ
  /-- Requirements on the second input. -/
  right : List ℕ
  /-- Requirements on the result. -/
  current : List ℕ
  /-- A signed fact about the result. -/
  conclusion : ℕ

/-- Computational data. The operator selects a bank of rules. -/
structure Tables where
  /-- Signed facts initially available on each base space. -/
  seed : ℕ → List ℕ
  /-- A transfer or implication for this operator. -/
  rule : ℕ → ℕ → Rule

/-- A unary operation can ignore the second argument. -/
inductive Term where
  /-- Index of a base space. -/
  | base (i : ℕ)
  /-- Apply an operator and replay the indicated rules in order. -/
  | node (op : ℕ) (left right : Term) (steps : List ℕ)

/-- Check a single transfer. -/
def Rule.fire (r : Rule) (x y z : ℕ) : ℕ :=
  if r.left.all x.testBit && r.right.all y.testBit && r.current.all z.testBit then
    z ||| 1 <<< r.conclusion
  else z

/-- Pack a set of signed indices for kernel evaluation. -/
def mask : List ℕ → ℕ
  | [] => 0
  | i :: is => mask is ||| 1 <<< i

/-- Compute the facts justified by this recipe. -/
def Term.facts (t : Tables) : Term → ℕ
  | .base i => mask (t.seed i)
  | .node op x y steps =>
    steps.foldl (fun z i ↦ (t.rule op i).fire (x.facts t) (y.facts t) z) 0

/-- Mathematical interpretation, kept separate from all computation. -/
structure Model where
  /-- The indexed spaces, with their topologies. -/
  base : ℕ → TopCat.{0}
  /-- A construction on spaces. -/
  apply : ℕ → TopCat.{0} → TopCat.{0} → TopCat.{0}
  /-- Meaning of a signed property or condition. -/
  holds : TopCat.{0} → ℕ → Prop

/-- Interpret a construction independently of the derivation trace. -/
def Term.space (m : Model) : Term → TopCat.{0}
  | .base i => m.base i
  | .node op x y _ => m.apply op (x.space m) (y.space m)

/-- All the facts in a partial profile are justified. -/
def Model.Agrees (m : Model) (x : TopCat.{0}) (xs : List ℕ) : Prop :=
  ∀ i ∈ xs, m.holds x i

/-- The mathematical obligations for the two tables. -/
structure Valid (m : Model) (t : Tables) : Prop where
  /-- The base facts hold. -/
  seed : ∀ i, m.Agrees (m.base i) (t.seed i)
  /-- Every indexed deduction is valid on arbitrary arguments. -/
  rule : ∀ op i x y, m.Agrees x (t.rule op i).left → m.Agrees y (t.rule op i).right →
    m.Agrees (m.apply op x y) (t.rule op i).current →
      m.holds (m.apply op x y) (t.rule op i).conclusion

/-- A vocabulary of signed properties and auxiliary hypotheses. -/
abbrev Meaning := TopCat.{0} → ℕ → Prop

/-- Conjunction for entering a known profile into the library. -/
def Claims (p : Meaning) (x : TopCat.{0}) : List ℕ → Prop
  | [] => True
  | i :: is => p x i ∧ Claims p x is

/-- A curried rule takes the proofs of its input facts in order. -/
def Needs (p : Meaning) (x : TopCat.{0}) (goal : Prop) : List ℕ → Prop
  | [] => goal
  | i :: is => p x i → Needs p x goal is

/-- A base space with a certified partial profile. -/
structure Seed (p : Meaning) where
  /-- The example. -/
  space : TopCat.{0}
  /-- Its supplied signed facts. -/
  facts : List ℕ
  /-- Evidence for the facts in order. -/
  proof : Claims p space facts

/-- An operation on bundled spaces. -/
abbrev Operation := TopCat.{0} → TopCat.{0} → TopCat.{0}

/-- A rule with evidence at arbitrary input spaces. -/
structure Transfer (p : Meaning) (f : Operation) where
  /-- Data used by the checker. -/
  rule : Rule
  /-- The proof corresponding to this particular direction of inference. -/
  proof : ∀ x y, Needs p x
    (Needs p y (Needs p (f x y) (p (f x y) rule.conclusion) rule.current) rule.right) rule.left

/-- The operators and their transfer laws. -/
structure Bank (p : Meaning) where
  /-- The construction. -/
  op : Operation
  /-- Its inference rules, including implications applied to its result. -/
  get : ℕ → Transfer p op

/-- A directed implication valid on every space. -/
structure Implication (p : Meaning) where
  /-- Required facts on this space. -/
  premises : List ℕ
  /-- Deduced fact. -/
  result : ℕ
  /-- The corresponding proof. -/
  proof : ∀ x, Needs p x (p x result) premises

/-- Even indices name shared implications, odd indices name local transfers. -/
def Bank.extend {p : Meaning} (global : ℕ → Implication p) (f : Operation)
    (localRule : Option (ℕ → Transfer p f)) : Bank p :=
  ⟨f, fun i ↦
    let r := global (i / 2)
    let step : Transfer p f := ⟨⟨[], [], r.premises, r.result⟩, fun x y ↦ r.proof (f x y)⟩
    match localRule with
    | none => step
    | some entries => if i % 2 = 0 then step else entries (i / 2)⟩

/-- A reusable library. The recipe data do not occur in this structure. -/
structure Library (p : Meaning) where
  /-- Examples. -/
  seed : ℕ → Seed p
  /-- Supported constructions. -/
  bank : ℕ → Bank p

namespace Library

variable {p : Meaning} (lib : Library p)

/-- Forget the mathematical interpretations. -/
def tables : Tables :=
  ⟨fun i ↦ (lib.seed i).facts, fun op i ↦ ((lib.bank op).get i).rule⟩

/-- Forget the computational tables. -/
def model : Model :=
  ⟨fun i ↦ (lib.seed i).space, fun op ↦ (lib.bank op).op, p⟩

private theorem claims_sound {x : TopCat.{0}} {xs : List ℕ} (h : Claims p x xs) :
    ∀ i ∈ xs, p x i := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    intro i hi
    rcases List.mem_cons.mp hi with rfl | hi
    · exact h.1
    · exact ih h.2 i hi

private theorem discharge {x : TopCat.{0}} {xs : List ℕ} {goal : Prop}
    (h : ∀ i ∈ xs, p x i) (proof : Needs p x goal xs) : goal := by
  induction xs with
  | nil => exact proof
  | cons a xs ih =>
    exact ih (fun i hi ↦ h i (List.mem_cons_of_mem _ hi)) (proof (h a List.mem_cons_self))

/-- Supplying proofs for the entries suffices for the whole library. -/
theorem valid : Valid lib.model lib.tables where
  seed i := claims_sound (lib.seed i).proof
  rule op i x y hx hy hz := by
    exact discharge hz (discharge hy (discharge hx (((lib.bank op).get i).proof x y)))

end Library

variable {m : Model} {t : Tables}

/-- Every set bit indexes a true fact. -/
def Model.Sound (model : Model) (x : TopCat.{0}) (bits : ℕ) : Prop :=
  ∀ i, bits.testBit i = true → model.holds x i

private theorem restrictFacts {x : TopCat.{0}} {xs : ℕ} {ys : List ℕ}
    (h : m.Sound x xs) (hsub : ys.all xs.testBit = true) : m.Agrees x ys :=
  fun i hi ↦ h i (List.all_eq_true.mp hsub i hi)

private theorem setBit {a i j : ℕ} :
    (a ||| 1 <<< i).testBit j = true ↔ a.testBit j = true ∨ i = j := by
  simp [Nat.testBit_or, Nat.one_shiftLeft, Nat.testBit_two_pow]

private theorem mask_sound {x : TopCat.{0}} {xs : List ℕ} (h : m.Agrees x xs) :
    m.Sound x (mask xs) := by
  induction xs with
  | nil => simp [Model.Sound, mask]
  | cons a xs ih =>
    intro i hi
    rcases setBit.mp hi with hi | rfl
    · exact ih (fun j hj ↦ h j (List.mem_cons_of_mem _ hj)) i hi
    · exact h _ List.mem_cons_self

private theorem run_sound (v : Valid m t) (op : ℕ) {x y : TopCat.{0}} {xs ys : ℕ}
    (hx : m.Sound x xs) (hy : m.Sound y ys) (steps : List ℕ)
    {zs : ℕ} (hz : m.Sound (m.apply op x y) zs) :
    m.Sound (m.apply op x y)
      (steps.foldl (fun z i ↦ (t.rule op i).fire xs ys z) zs) := by
  induction steps generalizing zs with
  | nil => exact hz
  | cons i rest ih =>
    apply ih
    simp only [Rule.fire]
    split
    · rename_i h
      simp only [Bool.and_eq_true] at h
      intro j hj
      rcases setBit.mp hj with hj | rfl
      · exact hz j hj
      · exact v.rule op i x y (restrictFacts hx h.1.1) (restrictFacts hy h.1.2)
          (restrictFacts hz h.2)
    · exact hz

namespace Seed
variable {p : Meaning}

/-- Replay the named space's own derivation from its direct facts and its arguments.
This gives named constructions the same rule semantics as anonymous recipes. -/
def checked (b : Bank p) (x y : Seed p) (direct steps facts : List ℕ) : Bool :=
  let bits := steps.foldl
    (fun z i ↦ (b.get i).rule.fire (mask x.facts) (mask y.facts) z) (mask direct)
  facts.all bits.testBit

private theorem claims {x : TopCat.{0}} {xs : List ℕ} (h : ∀ i ∈ xs, p x i) :
    Claims p x xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih => exact ⟨h a List.mem_cons_self, ih fun i hi ↦ h i (List.mem_cons_of_mem _ hi)⟩

theorem derived (b : Bank p) (x y : Seed p) (direct steps facts : List ℕ)
    (raw : Claims p (b.op x.space y.space) direct)
    (ok : checked b x y direct steps facts = true) :
    Claims p (b.op x.space y.space) facts := by
  let lib : Library p := ⟨fun _ ↦ x, fun _ ↦ b⟩
  apply claims
  have h := run_sound lib.valid 0 (x := x.space) (y := y.space)
    (mask_sound (xs := x.facts) (Library.claims_sound x.proof))
    (mask_sound (xs := y.facts) (Library.claims_sound y.proof)) steps
    (mask_sound (xs := direct) (Library.claims_sound raw))
  exact restrictFacts h ok

/-- Bundle a named example and the verified consequences of its direct facts. -/
def derive (b : Bank p) (x y : Seed p) (direct steps facts : List ℕ)
    (raw : Claims p (b.op x.space y.space) direct)
    (ok : checked b x y direct steps facts = true) : Seed p :=
  ⟨b.op x.space y.space, facts, derived b x y direct steps facts raw ok⟩

/-- Give a carrier to the implication rules before entering its asserted facts. -/
def empty (p : Meaning) (x : TopCat.{0}) : Seed p := ⟨x, [], trivial⟩

end Seed

/-- Every inferred fact holds of the space constructed by the recipe. -/
theorem Term.sound (v : Valid m t) (e : Term) : m.Sound (e.space m) (e.facts t) := by
  induction e with
  | base i => exact mask_sound (v.seed i)
  | node op x y steps hx hy =>
    exact run_sound v op hx hy steps (zs := 0) (by simp [Model.Sound])

variable {n : ℕ}

/-- The signed indices demanded by a row, together with the ambient assumptions. -/
def check (t : Tables) (ambient : List ℕ) (index : Fin n → Bool → ℕ)
    (e : Term) (r : Row n) : Bool :=
  let facts := e.facts t
  ambient.all facts.testBit && (List.finRange n).all fun i ↦ facts.testBit (index i (r i))

/-- A checked profile includes the ambient hypotheses and every prescribed truth value. -/
theorem check_sound (v : Valid m t) (ambient : List ℕ) (index : Fin n → Bool → ℕ)
    (P : Fin n → SpaceProperty.{0})
    (spec : ∀ x i b, m.holds x (index i b) → ((P i).Holds x ↔ b = true))
    (e : Term) (r : Row n) (h : check t ambient index e r = true) :
    m.Agrees (e.space m) ambient ∧ Realises P (e.space m) r := by
  obtain ⟨ha, hr⟩ := Bool.and_eq_true_iff.mp h
  exact ⟨restrictFacts (e.sound v) ha, fun i ↦ spec _ i _ (e.sound v _ (by
    simpa using List.all_eq_true.mp hr i (List.mem_finRange i)))⟩

end TopologyByExample.Slices.Recipe
