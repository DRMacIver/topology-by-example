/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.CH
public import TopologyByExample.Forcing.HechlerIteration.Book

/-!
# Definability by terms

A term is a function of the variables whose graph is definable in a model and whose values belong
to it. Atomic formulas between terms and quantifiers bounded by terms are definable. The tactic
`definable_terms` applies these rules.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- A function of the variables with definable graph and values in the model. -/
structure Term (N : Set ZFSet.{u}) (t : (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop where
  /-- The graph is definable. -/
  graph : DefinablePred N (fun ρ ↦ ρ 0 = t (fun i ↦ ρ (i + 1)))
  /-- The values belong to the model. -/
  mem : ∀ ρ, (∀ i, ρ i ∈ N) → t ρ ∈ N

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem cons_eq (x : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    (fun i ↦ envCons x ρ (i + 1)) = ρ := rfl

omit [TransitiveModel N] in
private theorem env_mem {x : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} (hx : x ∈ N) (hρ : ∀ i, ρ i ∈ N) :
    ∀ i, envCons x ρ i ∈ N
  | 0 => hx
  | i + 1 => hρ i

namespace Term

variable {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

omit [TransitiveModel N] in
/-- Substitute a term in a definable predicate. -/
theorem subst (ht : Term N t) {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    DefinablePred N (fun ρ ↦ Q (t ρ) ρ) :=
  (DefinablePred.ex (ht.graph.and hQ)).of_iff fun ρ hρ ↦
    ⟨fun ⟨x, _, h, hq⟩ ↦ by
        have h' : x = t ρ := h
        exact h' ▸ hq,
      fun h ↦ ⟨t ρ, ht.mem ρ hρ, rfl, h⟩⟩

omit [TransitiveModel N] in
/-- A term with further variables in front. -/
theorem lift (ht : Term N t) (k : ℕ) : Term N (fun ρ ↦ t (fun i ↦ ρ (i + k))) :=
  ⟨(ht.graph.reindex (fun | 0 => 0 | i + 1 => i + k + 1)).of_iff fun _ _ ↦ Iff.rfl,
    fun _ hρ ↦ ht.mem _ fun i ↦ hρ (i + k)⟩

/-- A variable is a term. -/
theorem var (i : ℕ) : Term N (fun ρ ↦ ρ i) :=
  ⟨(DefinablePred.eq nonempty 0 (i + 1)).of_iff fun _ _ ↦ Iff.rfl, fun _ h ↦ h i⟩

omit [TransitiveModel N] in
/-- A member of the model is a term. -/
theorem const {c : ZFSet.{u}} (hc : c ∈ N) : Term N (fun _ ↦ c) :=
  ⟨DefinablePred.eq_const hc 0, fun _ _ ↦ hc⟩

omit [TransitiveModel N] in
/-- A binary operation with definable graph gives a term. -/
theorem map₂ {f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hf : DefinablePred N (fun ρ ↦ ρ 0 = f (ρ 1) (ρ 2))) (hm : ∀ x ∈ N, ∀ y ∈ N, f x y ∈ N)
    (ht : Term N t) (hs : Term N s) : Term N (fun ρ ↦ f (t ρ) (s ρ)) := by
  refine ⟨?_, fun ρ hρ ↦ hm _ (ht.mem ρ hρ) _ (hs.mem ρ hρ)⟩
  exact subst (Q := fun x ρ ↦ ρ 0 = f x (s (fun i ↦ ρ (i + 1)))) (ht.lift 1)
    (subst (Q := fun y ρ ↦ ρ 1 = f (ρ 0) y) (hs.lift 2)
      ((hf.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl))

/-- An ordered pair of terms is a term. -/
theorem pair (ht : Term N t) (hs : Term N s) : Term N (fun ρ ↦ ZFSet.pair (t ρ) (s ρ)) :=
  map₂ (PureDelta0.isPair 1 2 0).toDefinablePred (fun _ hx _ hy ↦ pair_mem hx hy) ht hs

/-- The insertion of a term in a term is a term. -/
theorem insert (ht : Term N t) (hs : Term N s) : Term N (fun ρ ↦ Insert.insert (t ρ) (s ρ)) :=
  map₂ (PureDelta0.isInsert 1 2 0).toDefinablePred (fun _ hx _ hy ↦ insert_mem hx hy) ht hs

/-- A union of terms is a term. -/
theorem union (ht : Term N t) (hs : Term N s) : Term N (fun ρ ↦ t ρ ∪ s ρ) :=
  map₂ (PureDelta0.isUnion 1 2 0).toDefinablePred (fun _ hx _ hy ↦ union_mem hx hy) ht hs

/-- The singleton of a term is a term. -/
theorem singleton (ht : Term N t) : Term N (fun ρ ↦ ({t ρ} : ZFSet.{u})) :=
  map₂ (f := fun x _ ↦ {x}) ((PureDelta0.isUPair 1 1 0).toDefinablePred.of_iff fun ρ _ ↦ by simp)
    (fun _ hx _ _ ↦ singleton_mem hx) ht ht

/-- The restriction of a term to a term is a term. -/
theorem restrict (ht : Term N t) (hs : Term N s) :
    Term N (fun ρ ↦ Forcing.restrict (t ρ) (s ρ)) :=
  map₂ (Delta0Pred.isRestrict trans nonempty 1 2 0).toDefinable
    (fun _ hx _ hy ↦ restrict_mem hx hy) ht hs

/-- Membership between terms is definable. -/
theorem in_ (ht : Term N t) (hs : Term N s) : DefinablePred N (fun ρ ↦ t ρ ∈ s ρ) :=
  subst (Q := fun x ρ ↦ x ∈ s ρ) ht (subst (Q := fun y ρ ↦ ρ 0 ∈ y) (hs.lift 1)
    ((DefinablePred.mem nonempty 1 0).of_iff fun _ _ ↦ Iff.rfl))

/-- Equality of terms is definable. -/
theorem eq (ht : Term N t) (hs : Term N s) : DefinablePred N (fun ρ ↦ t ρ = s ρ) :=
  subst (Q := fun x ρ ↦ x = s ρ) ht (subst (Q := fun y ρ ↦ ρ 0 = y) (hs.lift 1)
    ((DefinablePred.eq nonempty 1 0).of_iff fun _ _ ↦ Iff.rfl))

/-- Inclusion of terms is definable. -/
theorem subset (ht : Term N t) (hs : Term N s) : DefinablePred N (fun ρ ↦ t ρ ⊆ s ρ) :=
  subst (Q := fun x ρ ↦ x ⊆ s ρ) ht (subst (Q := fun y ρ ↦ ρ 0 ⊆ y) (hs.lift 1)
    ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl))

/-- Membership in the domain of a term is definable. -/
theorem inDom (ht : Term N t) (hs : Term N s) : DefinablePred N (fun ρ ↦ t ρ ∈ dom (s ρ)) :=
  subst (Q := fun x ρ ↦ x ∈ dom (s ρ)) ht (subst (Q := fun y ρ ↦ ρ 0 ∈ dom y) (hs.lift 1)
    ((Delta0Pred.mem_dom trans nonempty 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl))

/-- Being a function between terms is definable. -/
theorem isFunc {r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term N t) (hs : Term N s)
    (hr : Term N r) : DefinablePred N (fun ρ ↦ ZFSet.IsFunc (t ρ) (s ρ) (r ρ)) :=
  subst (Q := fun x ρ ↦ ZFSet.IsFunc x (s ρ) (r ρ)) ht
    (subst (Q := fun y ρ ↦ ZFSet.IsFunc (ρ 0) y (r (fun i ↦ ρ (i + 1)))) (hs.lift 1)
      (subst (Q := fun z ρ ↦ ZFSet.IsFunc (ρ 1) (ρ 0) z) (hr.lift 2)
        ((PureDelta0.isFunc 2 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)))

/-- Existential quantification over the members of a term keeps definability. -/
theorem bex (ht : Term N t) {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    DefinablePred N (fun ρ ↦ ∃ x ∈ t ρ, Q x ρ) :=
  subst (Q := fun y ρ ↦ ∃ x ∈ y, Q x ρ) ht
    ((DefinablePred.bex trans 0 (hQ.reindex (fun | 0 => 0 | i + 1 => i + 2))).of_iff
      fun _ _ ↦ Iff.rfl)

/-- Universal quantification over the members of a term keeps definability. -/
theorem ball (ht : Term N t) {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    DefinablePred N (fun ρ ↦ ∀ x ∈ t ρ, Q x ρ) :=
  subst (Q := fun y ρ ↦ ∀ x ∈ y, Q x ρ) ht
    ((DefinablePred.ball trans 0 (hQ.reindex (fun | 0 => 0 | i + 1 => i + 2))).of_iff
      fun _ _ ↦ Iff.rfl)

end Term

omit [TransitiveModel N] in
/-- Existential quantification over the model keeps definability. -/
theorem definable_ex {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    DefinablePred N (fun ρ ↦ ∃ x ∈ N, Q x ρ) :=
  (DefinablePred.ex hQ).of_iff fun _ _ ↦ Iff.rfl

omit [TransitiveModel N] in
/-- Universal quantification over the model keeps definability. -/
theorem definable_all {Q : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred N (fun ρ ↦ Q (ρ 0) (fun i ↦ ρ (i + 1)))) :
    DefinablePred N (fun ρ ↦ ∀ x ∈ N, Q x ρ) :=
  (DefinablePred.all hQ).of_iff fun _ _ ↦ Iff.rfl

omit [TransitiveModel N] in
/-- A conjunction of definable predicates is definable. -/
theorem definable_and {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred N P)
    (hQ : DefinablePred N Q) : DefinablePred N (fun ρ ↦ P ρ ∧ Q ρ) := hP.and hQ

omit [TransitiveModel N] in
/-- A disjunction of definable predicates is definable. -/
theorem definable_or {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred N P)
    (hQ : DefinablePred N Q) : DefinablePred N (fun ρ ↦ P ρ ∨ Q ρ) := hP.or hQ

omit [TransitiveModel N] in
/-- An implication between definable predicates is definable. -/
theorem definable_imp {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred N P)
    (hQ : DefinablePred N Q) : DefinablePred N (fun ρ ↦ P ρ → Q ρ) := hP.imp hQ

omit [TransitiveModel N] in
/-- An equivalence of definable predicates is definable. -/
theorem definable_iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred N P)
    (hQ : DefinablePred N Q) : DefinablePred N (fun ρ ↦ P ρ ↔ Q ρ) := hP.iff hQ

omit [TransitiveModel N] in
/-- The negation of a definable predicate is definable. -/
theorem definable_not {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred N P) :
    DefinablePred N (fun ρ ↦ ¬ P ρ) := hP.not

/-- Prove that a formula built from terms is definable. Side conditions that constants belong to
the model are closed by assumption. -/
macro (name := definableTerms) "definable_terms" : tactic => `(tactic| repeat' first
  | assumption
  | exact Term.var _
  | (refine Term.const ?_; assumption)
  | exact Term.const (TransitiveModel.empty_mem _)
  | exact Term.const TransitiveModel.omega_mem
  | exact Term.const aleph1In_mem
  | refine Term.isFunc ?_ ?_ ?_
  | refine Term.inDom ?_ ?_
  | refine Term.in_ ?_ ?_
  | refine Term.eq ?_ ?_
  | refine Term.subset ?_ ?_
  | refine definable_and ?_ ?_
  | refine definable_or ?_ ?_
  | refine definable_iff ?_ ?_
  | refine definable_not ?_
  | refine definable_ex ?_
  | refine definable_all ?_
  | refine Term.bex ?_ ?_
  | refine Term.ball ?_ ?_
  | refine definable_imp ?_ ?_
  | refine Term.pair ?_ ?_
  | refine Term.union ?_ ?_
  | refine Term.singleton ?_
  | refine Term.insert ?_ ?_
  | refine Term.restrict ?_ ?_)

/-- Separation for a predicate of the first variable. -/
theorem sep_mem' {P : ZFSet.{u} → Prop} {a : ZFSet.{u}} (ha : a ∈ N)
    (hP : DefinablePred N (fun ρ ↦ P (ρ 0))) : ZFSet.sep P a ∈ N :=
  sep_mem_of_definable hP ha

/-! ### Uniform formulas -/

/-- Existential quantification over the model keeps a formula uniform. -/
theorem pure_ex {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∃ x ∈ T, Q T x ρ) :=
  hQ.ex.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Universal quantification over the model keeps a formula uniform. -/
theorem pure_all {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∀ x ∈ T, Q T x ρ) :=
  hQ.all.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Existential quantification over a variable keeps a formula uniform. -/
theorem pure_bex (k : ℕ) {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∃ x ∈ ρ k, Q T x ρ) :=
  (hQ.bex k).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Universal quantification over a variable keeps a formula uniform. -/
theorem pure_ball (k : ℕ) {Q : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hQ : PureFormula (fun T ρ ↦ Q T (ρ 0) (fun i ↦ ρ (i + 1)))) :
    PureFormula (fun T ρ ↦ ∀ x ∈ ρ k, Q T x ρ) :=
  (hQ.ball k).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Membership of a triple of variables in a variable is uniform. -/
theorem pure_triple (i j k l : ℕ) :
    PureFormula (fun (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) ∈ ρ l) := by
  refine (((PureDelta0.isPair (j + 1) (k + 1) 0).toPureFormula.and
    (PureDelta0.pair_mem (i + 1) 0 (l + 1)).toPureFormula).ex).of_iff fun T hT ρ hρ ↦ ?_
  refine ⟨fun ⟨w, _, h, h'⟩ ↦ ?_, fun h ↦ ⟨ZFSet.pair (ρ j) (ρ k), ?_, rfl, h⟩⟩
  · change w = ZFSet.pair (ρ j) (ρ k) at h
    exact h ▸ h'
  have h₂ : ({ρ i, ZFSet.pair (ρ j) (ρ k)} : ZFSet.{u}) ∈
      ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) := by simp [ZFSet.pair]
  exact hT (hT (hT (hρ l) h) h₂) (by simp)

/-- Prove that a formula built from variables is uniformly definable. -/
macro (name := pureTerms) "pure_terms" : tactic => `(tactic| repeat' first
  | with_reducible refine pure_ex ?_
  | with_reducible refine pure_all ?_
  | with_reducible refine pure_bex _ ?_
  | with_reducible refine pure_ball _ ?_
  | with_reducible refine PureFormula.and ?_ ?_
  | with_reducible refine PureFormula.or ?_ ?_
  | with_reducible refine PureFormula.not ?_
  | with_reducible refine PureFormula.imp ?_ ?_
  | with_reducible exact pure_triple _ _ _ _
  | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
  | with_reducible exact (PureDelta0.mem _ _).toPureFormula
  | with_reducible exact (PureDelta0.subset _ _).toPureFormula
  | with_reducible exact (PureDelta0.isEmpty _).toPureFormula)

end TopologyByExample.Forcing.CanjarIteration
