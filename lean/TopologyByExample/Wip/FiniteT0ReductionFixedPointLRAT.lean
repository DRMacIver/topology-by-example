/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Std.Tactic.BVDecide.LRAT.Checker
public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Wip.FiniteT0ReductionFixedPointSAT

/-!
# LRAT certificates for fixed-point searches

The clauses use a row for each point and support implications in both directions along
ordered pairs. A fixed-point-free monotone map extends to an assignment satisfying the
clauses, including the sequential counters. An LRAT refutation therefore proves that
the poset has the fixed-point property. The hypothesis on domains allows the search to
remove images using sound propagation before generating the clauses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FixedPointLRAT

open Std.Sat
open Std.Tactic.BVDecide

/-- Input variables select an image. An auxiliary variable records selection in a row prefix. -/
inductive Variable (α : Type*)
  | image (x y : α)
  | seen (x : α) (k : ℕ)

variable {α : Type*}

/-- A clause over image and prefix variables, before encoding the variable numbers. -/
abbrev Clause (α : Type*) := List (Variable α × Bool)

/-- Clauses for at most one selected image. The position numbers name the row prefixes. -/
def counter (x : α) : Option ℕ → ℕ → List α → List (Clause α)
  | _, _, [] => []
  | prev, k, y :: ys =>
    let noneTogether := prev.toList.map fun j ↦
      [(Variable.image x y, false), (Variable.seen x j, false)]
    if ys.isEmpty then noneTogether
    else
      noneTogether ++
      [[(Variable.image x y, false), (Variable.seen x k, true)]] ++
      (prev.toList.map fun j ↦ [(Variable.seen x j, false), (Variable.seen x k, true)]) ++
      counter x (some k) (k + 1) ys

/-- Exactly-one clauses in a row, using a single inequality for two images. -/
def rowClauses (x : α) (ys : List α) : List (Clause α) :=
  (ys.map fun y ↦ (Variable.image x y, true)) ::
    (match ys with
    | [y, z] => [[(Variable.image x y, false), (Variable.image x z, false)]]
    | _ => counter x none 1 ys)

section Ordered

variable [PartialOrder α] [DecidableLE α]

/-- The two directions of the support constraints on one ordered pair. -/
def supportClauses (domain : α → List α) (x x' : α) : List (Clause α) :=
  ((domain x).map fun y ↦ (Variable.image x y, false) ::
      (((domain x').filter fun z ↦ decide (y ≤ z)).map fun z ↦ (Variable.image x' z, true))) ++
  ((domain x').map fun z ↦ (Variable.image x' z, false) ::
      (((domain x).filter fun y ↦ decide (y ≤ z)).map fun y ↦ (Variable.image x y, true)))

/-- The numbered clauses before packing them as a CNF. -/
def literalFormula (number : Variable α → ℕ) (points : List α) (domain : α → List α)
    (edges : List (α × α)) : Array (List (ℕ × Bool)) :=
  ((points.flatMap fun x ↦ rowClauses x (domain x)) ++
    (edges.flatMap fun e ↦ supportClauses domain e.1 e.2)).toArray.map fun c ↦
    c.map fun (v, sign) ↦ (number v, sign)

/-- The CNF for the given domain and ordered-pair lists. -/
def formula (number : Variable α → ℕ) (points : List α) (domain : α → List α)
    (edges : List (α × α)) : CNF Nat :=
  ⟨(literalFormula number points domain edges).map CNF.Clause.ofLiterals⟩

end Ordered

private def assignment [DecidableEq α] (domain : α → List α) (f : α → α) :
    Variable α → Bool
  | .image x y => decide (y = f x)
  | .seen x k => ((domain x).take k).contains (f x)

private def Satisfied (v : Variable α → Bool) (c : Clause α) : Prop :=
  ∃ lit ∈ c, v lit.1 = lit.2

private theorem notBoth {u v : Variable α} {assign : Variable α → Bool}
    (h : assign u = false ∨ assign v = false) :
    Satisfied assign [(u, false), (v, false)] := by
  rcases h with h | h
  · exact ⟨(u, false), by simp, h⟩
  · exact ⟨(v, false), by simp, h⟩

private theorem impliesLit {u v : Variable α} {assign : Variable α → Bool}
    (h : assign u = true → assign v = true) :
    Satisfied assign [(u, false), (v, true)] := by
  by_cases hu : assign u = true
  · exact ⟨(v, true), by simp, h hu⟩
  · exact ⟨(u, false), by simp, Bool.eq_false_of_not_eq_true hu⟩

private theorem assignment_seen_true [DecidableEq α] (domain : α → List α) (f : α → α)
    {x : α} {k : ℕ} :
    assignment domain f (.seen x k) = true ↔ f x ∈ (domain x).take k := by
  simp [assignment]

private theorem counter_satisfied [DecidableEq α] (domain : α → List α) (f : α → α)
    (x : α) (hnd : (domain x).Nodup) (ys : List α) (prev : Option ℕ) (start : ℕ)
    (htail : ys = (domain x).drop start) (hprev : prev = if start = 0 then none else some start) :
    ∀ c ∈ counter x prev (start + 1) ys, Satisfied (assignment domain f) c := by
  induction ys generalizing prev start with
  | nil => simp [counter]
  | cons y ys ih =>
    intro c hc
    have hs : (domain x).take start ++ y :: ys = domain x := by
      rw [htail, List.take_append_drop]
    have hn := List.nodup_append.mp (hs ▸ hnd)
    have hdisj : y ∉ (domain x).take start := fun hm ↦ hn.2.2 y hm y (by simp) rfl
    have htake : (domain x).take (start + 1) = (domain x).take start ++ [y] := by
      rw [List.take_add, ← htail]
      simp
    have hdrop : ys = (domain x).drop (start + 1) := by
      rw [List.drop_add_one_eq_tail_drop, ← htail]
      rfl
    have hp : ∀ j ∈ prev.toList, j = start := by
      intro j hj
      by_cases hz : start = 0 <;> simp_all
    have together : ∀ j ∈ prev.toList,
        Satisfied (assignment domain f) [(Variable.image x y, false), (.seen x j, false)] := by
      intro j hj
      rw [hp j hj]
      apply notBoth
      by_cases he : y = f x
      · right
        apply Bool.eq_false_of_not_eq_true
        exact fun h ↦ hdisj (he.symm ▸ (assignment_seen_true domain f).mp h)
      · exact Or.inl (by simp [assignment, he])
    by_cases hz : ys.isEmpty = true
    · simp only [counter, hz, ite_true, List.mem_map] at hc
      obtain ⟨j, hj, rfl⟩ := hc
      exact together j hj
    · simp only [counter, Bool.eq_false_of_not_eq_true hz, Bool.false_eq_true, ite_false,
        List.mem_append, List.mem_map, List.mem_singleton] at hc
      rcases hc with ((⟨j, hj, rfl⟩ | rfl) | ⟨j, hj, rfl⟩) | hc
      · exact together j hj
      · apply impliesLit
        intro h
        have he : y = f x := of_decide_eq_true h
        exact (assignment_seen_true domain f).mpr (by simp [htake, he])
      · apply impliesLit
        intro h
        have hj' := hp j hj
        exact (assignment_seen_true domain f).mpr
          (by rw [htake]; exact List.mem_append_left _ (hj' ▸ (assignment_seen_true domain f).mp h))
      · exact ih (some (start + 1)) (start + 1) hdrop (by simp) c hc

private theorem row_satisfied [DecidableEq α] (domain : α → List α) (f : α → α)
    (x : α) (hnd : (domain x).Nodup) (hf : f x ∈ domain x) :
    ∀ c ∈ rowClauses x (domain x), Satisfied (assignment domain f) c := by
  intro c hc
  unfold rowClauses at hc
  rw [List.mem_cons] at hc
  rcases hc with rfl | hc
  · exact ⟨(.image x (f x), true), List.mem_map.mpr ⟨_, hf, rfl⟩, by simp [assignment]⟩
  cases he : domain x with
  | nil => simp [he] at hf
  | cons y ys =>
    cases ys with
    | nil =>
      simp only [he] at hc
      exact counter_satisfied domain f x hnd [y] none 0 (by simpa using he.symm) (by simp) c hc
    | cons z zs =>
      cases zs with
      | nil =>
        simp only [he, List.mem_singleton] at hc
        subst c
        apply notBoth
        by_cases hy : y = f x
        · have hyz : y ≠ z := by simpa [he] using hnd
          exact Or.inr (by simp [assignment, show z ≠ f x from hy ▸ hyz.symm])
        · exact Or.inl (by simp [assignment, hy])
      | cons w ws =>
        simp only [he] at hc
        exact counter_satisfied domain f x hnd (y :: z :: w :: ws) none 0
          (by simpa using he.symm) (by simp) c hc

section Ordered

variable [PartialOrder α] [DecidableLE α]

private theorem support_satisfied [DecidableEq α] (domain : α → List α) (f : α → α)
    (hf : ∀ x, f x ∈ domain x) (hmono : Monotone f) {x x' : α} (hxx' : x ≤ x') :
    ∀ c ∈ supportClauses domain x x', Satisfied (assignment domain f) c := by
  intro c hc
  simp only [supportClauses, List.mem_append, List.mem_map] at hc
  rcases hc with ⟨y, _, rfl⟩ | ⟨z, _, rfl⟩
  · by_cases hy : y = f x
    · refine ⟨(.image x' (f x'), true), List.mem_cons_of_mem _ (List.mem_map.mpr ⟨_, ?_, rfl⟩),
        by simp [assignment]⟩
      exact List.mem_filter.mpr ⟨hf x', decide_eq_true (hy.symm ▸ hmono hxx')⟩
    · exact ⟨(.image x y, false), by simp, by simp [assignment, hy]⟩
  · by_cases hz : z = f x'
    · refine ⟨(.image x (f x), true), List.mem_cons_of_mem _ (List.mem_map.mpr ⟨_, ?_, rfl⟩),
        by simp [assignment]⟩
      exact List.mem_filter.mpr ⟨hf x, decide_eq_true (hz.symm ▸ hmono hxx')⟩
    · exact ⟨(.image x' z, false), by simp, by simp [assignment, hz]⟩

private theorem formula_satisfiable (number : Variable α → ℕ)
    (hn : Function.Injective number) (points : List α) (domain : α → List α)
    (edges : List (α × α)) (hnd : ∀ x, (domain x).Nodup)
    (hordered : ∀ e ∈ edges, e.1 ≤ e.2) (f : α → α)
    (hmono : Monotone f) (hf : ∀ x, f x ∈ domain x) :
    ∃ a, (formula number points domain edges).Sat a := by
  classical
  let encode : ℕ → Bool := fun i ↦ if h : ∃ v, number v = i
    then assignment domain f h.choose else false
  have he (v : Variable α) : encode (number v) = assignment domain f v := by
    unfold encode
    split
    · next h => rw [hn h.choose_spec]
    · next h => exact (h ⟨v, rfl⟩).elim
  refine ⟨encode, CNF.sat_of_all_mem_sat fun c hc ↦ ?_⟩
  simp only [CNF.Internal.mem_iff, formula, literalFormula, Array.map_map, Function.comp_def,
    Array.mem_map, List.mem_toArray,
    List.mem_append, List.mem_flatMap] at hc
  obtain ⟨clause, hclause, rfl⟩ := hc
  have hs : Satisfied (assignment domain f) clause := by
    rcases hclause with ⟨x, _, hx⟩ | ⟨e, he', hx⟩
    · exact row_satisfied domain f x (hnd x) (hf x) clause hx
    · exact support_satisfied domain f hf hmono (hordered e he') clause hx
  obtain ⟨⟨v, b⟩, hmem, hv⟩ := hs
  apply CNF.Clause.sat_iff_exists_mem_eq.mpr
  refine ⟨(number v, b), ?_, (he v).trans hv⟩
  change (number v, b) ∈ (CNF.Clause.ofLiterals _).literals
  rw [CNF.Clause.literals_ofLiterals]
  exact List.mem_map.mpr ⟨(v, b), hmem, rfl⟩

/-- A refutation certifies the fixed-point property when the domains retain every
fixed-point-free map and the support pairs are ordered. -/
theorem orderFixedPointProperty_of_unsat (number : Variable α → ℕ)
    (hn : Function.Injective number) (points : List α) (domain : α → List α)
    (edges : List (α × α)) (hnd : ∀ x, (domain x).Nodup)
    (hordered : ∀ e ∈ edges, e.1 ≤ e.2)
    (hdom : ∀ f : α → α, Monotone f → (∀ x, f x ≠ x) → ∀ x, f x ∈ domain x)
    (hproof : (formula number points domain edges).Unsat) :
    OrderFixedPointProperty α := by
  classical
  intro f hmono
  by_contra! hfree
  obtain ⟨a, ha⟩ := formula_satisfiable number hn points domain edges hnd hordered
    f hmono (hdom f hmono hfree)
  exact CNF.unsat_iff_not_sat.mp hproof a ha

/-- A checked LRAT proof certifies the fixed-point property. -/
theorem orderFixedPointProperty_of_lrat (number : Variable α → ℕ)
    (hn : Function.Injective number) (points : List α) (domain : α → List α)
    (edges : List (α × α)) (hnd : ∀ x, (domain x).Nodup)
    (hordered : ∀ e ∈ edges, e.1 ≤ e.2)
    (hdom : ∀ f : α → α, Monotone f → (∀ x, f x ≠ x) → ∀ x, f x ∈ domain x)
    (proof : Array LRAT.IntAction)
    (hproof : LRAT.check proof (formula number points domain edges)) :
    OrderFixedPointProperty α :=
  orderFixedPointProperty_of_unsat number hn points domain edges hnd hordered hdom
    (LRAT.check_sound _ _ hproof)

assert_standard_axioms orderFixedPointProperty_of_lrat

end Ordered

/-- Use even indices for image variables and odd indices for prefixes. DIMACS adds one to each. -/
def number (c : Code) : Variable c.Space → ℕ
  | .image x y => 2 * Nat.pair x.val y.val
  | .seen x k => 2 * Nat.pair x.val k + 1

theorem number_injective (c : Code) : Function.Injective (number c) := by
  intro u v h
  cases u <;> cases v <;> simp only [number] at h
  · rename_i x y x' y'
    have he : Nat.pair x.val y.val = Nat.pair x'.val y'.val := by omega
    obtain ⟨hx, hy⟩ := Nat.pair_eq_pair.mp he
    rw [Code.Space.ext hx, Code.Space.ext hy]
  · omega
  · omega
  · rename_i x k x' k'
    have he : Nat.pair x.val k = Nat.pair x'.val k' := by omega
    obtain ⟨hx, hk⟩ := Nat.pair_eq_pair.mp he
    rw [Code.Space.ext hx, hk]

/-- The points of a code in ascending label order. -/
def points (c : Code) : List c.Space := (List.finRange c.n).map c.equivFin.symm

/-- The initial domain of a point consists of all points incomparable with it. -/
def incomparable (c : Code) (x : c.Space) : List c.Space :=
  (points c).filter fun y ↦ decide (¬x ≤ y ∧ ¬y ≤ x)

theorem incomparable_nodup (c : Code) (x : c.Space) : (incomparable c x).Nodup := by
  exact ((List.nodup_finRange c.n).map c.equivFin.symm.injective).filter _

theorem mem_incomparable_of_free {c : Code} {f : c.Space → c.Space} (hmono : Monotone f)
    (hfree : ∀ x, f x ≠ x) (x : c.Space) : f x ∈ incomparable c x := by
  rw [incomparable, List.mem_filter]
  refine ⟨List.mem_map.mpr ⟨c.equivFin (f x), List.mem_finRange _, by simp⟩, ?_⟩
  apply decide_eq_true
  constructor <;> intro h
  · obtain ⟨y, hy⟩ := MapSearch.Problem.exists_fixed_of_le_apply hmono h
    exact hfree y hy
  · obtain ⟨y, hy⟩ := MapSearch.Problem.exists_fixed_of_apply_le hmono h
    exact hfree y hy

/-- A checked LRAT proof for a code with the initial incomparability domains. -/
theorem codeOrderFixedPointProperty_of_lrat (c : Code) (edges : List (c.Space × c.Space))
    (hordered : ∀ e ∈ edges, e.1 ≤ e.2) (proof : Array LRAT.IntAction)
    (hproof : LRAT.check proof (formula (number c) (points c) (incomparable c) edges)) :
    OrderFixedPointProperty c.Space :=
  orderFixedPointProperty_of_lrat (number c) (number_injective c) (points c) (incomparable c)
    edges (incomparable_nodup c) hordered (fun _ ↦ mem_incomparable_of_free) proof hproof

assert_standard_axioms codeOrderFixedPointProperty_of_lrat

end TopologyByExample.FinitePoset.FixedPointLRAT
