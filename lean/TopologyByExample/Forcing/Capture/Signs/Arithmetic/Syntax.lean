/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Core

/-!
# Arithmetical formulas with a function variable

Allow first-order operations on a countable set of finite objects and
access to the values of a function on that set. The free parameter is an
arbitrary finite configuration, and the initial predicates are trace
tests on that parameter and the finite objects.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

/-- A domain of finite objects inside a space with trace tests. -/
structure Language where
  /-- Parameter space. -/
  space : ZFSet.{u}
  /-- Tests on the parameter space. -/
  tests : ZFSet.{u}
  /-- The test calculus. -/
  alg : Algebra space tests
  /-- The natural numbers are a test. -/
  naturals : ZFSet.omega ∈ tests
  /-- Finite objects. -/
  objects : ZFSet.{u}
  /-- The finite objects are a test. -/
  known : objects ∈ tests
  /-- Finite objects are closed under finite sets and taking elements. -/
  domain : Domain objects
  /-- Every object is finite. -/
  finite : ∀ x ∈ objects, {a | a ∈ x}.Finite

/-- The language of the countable core of a frame. -/
def language (F : Frame V S X B) : Language.{u} :=
  ⟨S, B, F.alg, F.naturals, core F, Core.test F, Core.domain F, fun _ hx ↦ (Core.small F hx).1⟩

namespace Language

/-- A function variable is evaluated on finite objects. -/
abbrev Oracle := ZFSet.{u} → ZFSet.{u}

/-- The relation described by a formula. -/
abbrev Predicate := ZFSet.{u} → Oracle.{u} → ZFSet.{u} → Prop

variable {m : Language.{u}} {R : Predicate.{u}} {f : ZFSet.{u} → Oracle.{u}}
  {x y : ZFSet.{u}}

/-- Every object can also occur as a parameter. -/
theorem sub (m : Language.{u}) : m.objects ⊆ m.space := m.alg.sub m.known

/-- A permitted value of the function variable. -/
def Total (m : Language.{u}) (f : Oracle.{u}) := ∀ x ∈ m.objects, f x ∈ m.objects

theorem zero (m : Language.{u}) : m.Total (fun _ ↦ ∅) := fun _ _ ↦ m.domain.empty

/-- Reading one function for each parameter by a common trace test. -/
structure Visible (m : Language.{u}) (f : ZFSet.{u} → Oracle.{u}) : Prop where
  /-- All values are admissible. -/
  total : ∀ t ∈ m.space, m.Total (f t)
  /-- The graph is a trace test on the three coordinates. -/
  graph : Ternary m.space m.tests fun t x y ↦ x ∈ m.objects ∧ f t x = y

/-- First-order predicates with one additional function symbol. -/
inductive Formula (m : Language.{u}) : Predicate.{u} → Prop
  /-- Atomic trace test. -/
  | seed {P} : Binary m.space m.tests P → Formula m (fun t _ x ↦ P t x)
  /-- Reading the extra function symbol. -/
  | lookup : Formula m (fun _ f x ↦ f (unpack x).1 = (unpack x).2)
  /-- Negation. -/
  | neg {P} : Formula m P → Formula m (fun t f x ↦ ¬ P t f x)
  /-- Conjunction. -/
  | conj {P Q} : Formula m P → Formula m Q → Formula m (fun t f x ↦ P t f x ∧ Q t f x)
  /-- Quantify over the countable domain. -/
  | ex {P} : Formula m P → Formula m
      (fun t f x ↦ ∃ y ∈ m.objects, P t f (ZFSet.pair x y))
  /-- Substitution in the finite variables. -/
  | pull {P g} : Formula m P → Expr m.objects g → Formula m (fun t f x ↦ P t f (g x))
  /-- Equivalent predicates on the specified domains. -/
  | of_iff {P Q} : Formula m P → (∀ t ∈ m.space, ∀ f, m.Total f →
      ∀ x ∈ m.objects, P t f x ↔ Q t f x) → Formula m Q

theorem expr_term {g : Oracle.{u}} (hg : Expr m.objects g)
    {e : (ℕ → ZFSet.{u}) → ZFSet.{u}} (he : Term m.space e) :
    Term m.space fun ρ ↦ g (e ρ) := by
  induction hg with
  | var => exact he
  | const hx => exact .const (m.sub hx)
  | pair _ _ ih ik => exact .pair ih ik
  | left _ ih => exact .left ih
  | right _ ih => exact .right ih

/-- Substituting a trace-readable function gives another trace test. -/
theorem Formula.eval (h : m.Formula R) (hf : m.Visible f) :
    Binary m.space m.tests fun t x ↦ x ∈ m.objects ∧ R t (f t) x := by
  have a := m.alg
  have ha := m.known
  induction h with
  | seed hp => trace_def a [hp]
  | lookup =>
    have hp := hf.graph
    have hh : Binary m.space m.tests fun t x ↦ x ∈ m.objects ∧
        ((unpack x).1 ∈ m.objects ∧ f t (unpack x).1 = (unpack x).2) := by trace_def a [hp]
    exact Read.of_iff a.toDomain hh fun _ _ ↦ and_congr_right fun hx ↦
      and_iff_right (m.domain.projections hx).1
  | neg h ih =>
    have hh := Read.and a (Read.pred a ha (.var 1)) (Read.not a ih)
    exact Read.of_iff a.toDomain hh fun _ _ ↦ by tauto
  | conj _ _ ih ik =>
    exact Read.of_iff a.toDomain (Read.and a ih ik) fun _ _ ↦ by tauto
  | ex h ih =>
    rename_i P
    have hh : Binary m.space m.tests fun t x ↦ x ∈ m.objects ∧
        ∃ y ∈ m.objects, ZFSet.pair x y ∈ m.objects ∧ P t (f t) (ZFSet.pair x y) := by
      trace_def a [ih]
    exact Read.of_iff a.toDomain hh fun _ _ ↦ and_congr_right fun hx ↦
      exists_congr fun _ ↦ and_congr_right fun hy ↦ and_iff_right (m.domain.pair hx hy)
  | pull h hg ih =>
    have hh := Read.and a (Read.pred a ha (.var 1))
      (Binary.app ih (.var 0) (expr_term hg (.var 1)))
    exact Read.of_iff a.toDomain hh fun _ _ ↦ and_congr_right fun hx ↦
      and_iff_right (hg.mem m.domain hx)
  | of_iff h he ih =>
    exact Read.of_iff a.toDomain ih fun _ hρ ↦ and_congr_right fun hx ↦
      he _ (hρ 0) _ (hf.total _ (hρ 0)) _ hx

/-- The empty function variable is visible. -/
theorem visible_zero (m : Language.{u}) : m.Visible fun _ _ ↦ ∅ := by
  have h := m.alg
  have hh := m.known
  exact ⟨fun _ _ ↦ m.zero, by trace_def h⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
