/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform

/-!
# Uniform formulas with parameters

An iterand is specified by one formula, interpreted in all intermediate
extensions. This calculus adds substitution of terms to the uniform formulas
and allows writing bounded quantifiers directly. The environment is indexed
as in `DefTerm`, with the first variable reserved for the value of a term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel TreePoset

variable {Δ : Set ZFSet.{u} → Prop}

variable {s t r : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {P Q : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → Prop}
  {A : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- A term with a single defining formula for its graph in every transitive model. -/
structure TermOver (Δ : Set ZFSet.{u} → Prop)
    (t : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop where
  /-- The value belongs to the model. -/
  mem : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V] ρ, (∀ i, ρ i ∈ V) → t V ρ ∈ V
  /-- The graph is uniformly definable. -/
  graph : UniformOver Δ fun V _ ρ ↦ ρ 0 = t V (fun i ↦ ρ (i + 1))

/-- Uniform terms for transitive models of ZFC. -/
abbrev Term (t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop := TermOver ChoiceIn t

/-- Existential quantification over the ambient model. -/
theorem ex (h : UniformOver Δ fun V _ ρ ↦ A V (ρ 0) (fun i ↦ ρ (i + 1))) :
    UniformOver Δ fun V _ ρ ↦ ∃ x ∈ V, A V x ρ :=
  h.ex.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Universal quantification over the ambient model. -/
theorem all (h : UniformOver Δ fun V _ ρ ↦ A V (ρ 0) (fun i ↦ ρ (i + 1))) :
    UniformOver Δ fun V _ ρ ↦ ∀ x ∈ V, A V x ρ :=
  (ex (A := fun V _ x ρ ↦ ¬ A V x ρ) h.not).not.of_iff fun _ _ _ _ ↦ by simp

/-- Implication is uniform. -/
theorem imp (hp : UniformOver Δ P) (hq : UniformOver Δ Q) :
    UniformOver Δ fun V _ ρ ↦ P V ρ → Q V ρ :=
  (hp.not.or hq).of_iff fun _ _ _ _ ↦ or_iff_not_imp_left.trans (by rw [not_not])

/-- Shift past a bound variable. -/
theorem TermOver.shift (ht : TermOver Δ t) : TermOver Δ fun V _ ρ ↦ t V (fun i ↦ ρ (i + 1)) :=
  ⟨fun V _ _ h ↦ ht.mem V _ fun i ↦ h (i + 1),
    (ht.graph.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ _ _ ↦ Iff.rfl⟩

/-- Two uniformly specified arguments can be compared by a binary relation. -/
theorem app₂ {R : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], ZFSet.{u} → ZFSet.{u} → Prop}
    (h : UniformOver Δ fun V _ ρ ↦ R V (ρ 0) (ρ 1)) (ht : TermOver Δ t) (hs : TermOver Δ s) :
    UniformOver Δ fun V _ ρ ↦ R V (t V ρ) (s V ρ) := by
  have h₁ : UniformOver Δ fun V _ ρ ↦ ∃ y ∈ V, y = s V (fun i ↦ ρ (i + 1)) ∧ R V (ρ 0) y :=
    ex (hs.shift.graph.and ((h.reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ _ _ ↦ Iff.rfl))
  have h₂ : UniformOver Δ fun V _ ρ ↦ ∃ x ∈ V, x = t V ρ ∧ ∃ y ∈ V, y = s V ρ ∧ R V x y :=
    ex (ht.graph.and h₁)
  exact h₂.of_iff fun V _ ρ hρ ↦ ⟨fun ⟨_, _, he, _, _, hf, hr⟩ ↦ he ▸ hf ▸ hr,
    fun hr ↦ ⟨_, ht.mem V ρ hρ, rfl, _, hs.mem V ρ hρ, rfl, hr⟩⟩

/-- Substitute into a unary predicate. -/
theorem app₁ {R : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], ZFSet.{u} → Prop}
    (h : UniformOver Δ fun V _ ρ ↦ R V (ρ 0)) (ht : TermOver Δ t) :
    UniformOver Δ fun V _ ρ ↦ R V (t V ρ) :=
  app₂ (R := fun V _ x _ ↦ R V x) h ht ht

/-- Substitute into a ternary relation. -/
theorem app₃ {R : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : UniformOver Δ fun V _ ρ ↦ R V (ρ 0) (ρ 1) (ρ 2))
    (ht : TermOver Δ t) (hs : TermOver Δ s) (hr : TermOver Δ r) :
    UniformOver Δ fun V _ ρ ↦ R V (t V ρ) (s V ρ) (r V ρ) := by
  have h₂ : UniformOver Δ fun V _ ρ ↦ ∃ z ∈ V, z = r V (fun i ↦ ρ (i + 2)) ∧ R V (ρ 1) (ρ 0) z :=
    ex (hr.shift.shift.graph.and ((h.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff
      fun _ _ _ _ ↦ Iff.rfl))
  have h₁ : UniformOver Δ fun V _ ρ ↦ ∃ y ∈ V, y = s V (fun i ↦ ρ (i + 1)) ∧
      ∃ z ∈ V, z = r V (fun i ↦ ρ (i + 1)) ∧ R V (ρ 0) y z :=
    ex (hs.shift.graph.and h₂)
  have h₀ : UniformOver Δ fun V _ ρ ↦ ∃ x ∈ V, x = t V ρ ∧ ∃ y ∈ V, y = s V ρ ∧
      ∃ z ∈ V, z = r V ρ ∧ R V x y z := ex (ht.graph.and h₁)
  exact h₀.of_iff fun V _ ρ hρ ↦ ⟨fun ⟨_, _, he, _, _, hf, _, _, hg, hh⟩ ↦ he ▸ hf ▸ hg ▸ hh,
    fun hh ↦ ⟨_, ht.mem V ρ hρ, rfl, _, hs.mem V ρ hρ, rfl, _, hr.mem V ρ hρ, rfl, hh⟩⟩

/-- Variables are terms. -/
theorem TermOver.var (i : ℕ) : TermOver Δ fun _ _ ρ ↦ ρ i :=
  ⟨fun _ _ _ h ↦ h i, .bounded (PureDelta0.eq 0 (i + 1))⟩

/-- A uniformly definable value. -/
theorem TermOver.const {c : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], ZFSet.{u}}
    (hm : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], c V ∈ V)
    (h : UniformOver Δ fun V _ ρ ↦ ρ 0 = c V) : TermOver Δ fun V _ _ ↦ c V :=
  ⟨fun V _ _ _ ↦ hm V, h⟩

/-- The natural numbers as a term. -/
theorem TermOver.omega : TermOver Δ fun _ _ _ ↦ ZFSet.omega :=
  .const (fun _ _ ↦ omega_mem) (.bounded (PureDelta0.isOmega 0))

/-- The empty set as a term. -/
theorem TermOver.empty : TermOver Δ fun _ _ _ ↦ ∅ :=
  .const (fun V _ ↦ empty_mem V) (.bounded (PureDelta0.isEmpty 0))

/-- Ordered pairing. -/
theorem TermOver.pair (ht : TermOver Δ t) (hs : TermOver Δ s) :
    TermOver Δ fun V _ ρ ↦ ZFSet.pair (t V ρ) (s V ρ) :=
  ⟨fun V _ ρ h ↦ pair_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = ZFSet.pair x z)
      (.bounded (PureDelta0.isPair 1 2 0)) (.var 0) ht.shift hs.shift⟩

namespace Term

export TermOver (var const omega empty)

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Shift a term over a bound variable. -/
theorem shift (ht : Term t) : Term fun V _ ρ ↦ t V (fun i ↦ ρ (i + 1)) :=
  TermOver.shift ht

/-- Ordered pairing. -/
theorem pair (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ ZFSet.pair (t V ρ) (s V ρ) :=
  TermOver.pair ht hs

end Term

end TopologyByExample.Forcing.CaptureFormula
