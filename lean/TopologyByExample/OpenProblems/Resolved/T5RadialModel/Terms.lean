/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Definable

/-!
# Uniform terms for first-order specifications

Substitution of terms defined by the same graph in every transitive
model preserves uniform definability.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

open TreePoset

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {P Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
  {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- A term with an internal value and a uniform graph. -/
structure Term (t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop where
  /-- The value lies in the model. -/
  mem : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ V) → t V ρ ∈ V
  /-- The defining relation on a result followed by inputs. -/
  graph : Uniform fun V _ ρ ↦ ρ 0 = t V (fun i ↦ ρ (i + 1))

/-- A variable is a term. -/
theorem Term.var (i : ℕ) : Term.{u} fun _ _ ρ ↦ ρ i :=
  ⟨fun _ _ _ h ↦ h i, .bounded (.eq 0 (i + 1))⟩

/-- The model's first uncountable cardinal is a term. -/
theorem Term.aleph : Term.{u} fun V _ _ ↦ aleph1In V :=
  ⟨fun _ _ _ _ ↦ aleph1In_mem, uniform_aleph1⟩

/-- Ignoring the first variable preserves uniformity. -/
theorem Term.shift (h : Term t) : Term fun V _ ρ ↦ t V (fun i ↦ ρ (i + 1)) :=
  ⟨fun V _ _ hm ↦ h.mem V _ fun i ↦ hm (i + 1),
    h.graph.reindex (fun | 0 => 0 | i + 1 => i + 2)⟩

/-- Substitution for the first input. -/
theorem Term.bind (h : Term t) (hp : Uniform P) :
    Uniform fun V _ ρ ↦ P V (envCons (t V ρ) ρ) := by
  refine (h.graph.and hp).ex.of_iff fun V _ ρ hρ ↦ ⟨?_, fun h' ↦
    ⟨_, h.mem V ρ hρ, rfl, h'⟩⟩
  rintro ⟨x, _, he, h'⟩
  change x = t V ρ at he
  subst x
  exact h'

/-- Binary substitution for a predicate. -/
theorem Term.binary
    {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Uniform fun V _ ρ ↦ F V (ρ 0) (ρ 1)) (ht : Term t) (hs : Term s) :
    Uniform fun V _ ρ ↦ F V (t V ρ) (s V ρ) :=
  hs.bind (ht.shift.bind h)

/-- Equality of terms. -/
theorem Term.eq (ht : Term t) (hs : Term s) : Uniform fun V _ ρ ↦ t V ρ = s V ρ :=
  binary (F := fun _ _ ↦ Eq) (.bounded (.eq 0 1)) ht hs

/-- Membership of terms. -/
theorem Term.member (ht : Term t) (hs : Term s) : Uniform fun V _ ρ ↦ t V ρ ∈ s V ρ :=
  binary (F := fun _ _ x y ↦ x ∈ y) (.bounded (.mem 0 1)) ht hs

/-- Inclusion of terms. -/
theorem Term.subset (ht : Term t) (hs : Term s) : Uniform fun V _ ρ ↦ t V ρ ⊆ s V ρ :=
  binary (F := fun _ _ x y ↦ x ⊆ y) (.bounded (.subset 0 1)) ht hs

/-- Ordinalhood of a term. -/
theorem Term.ordinal (ht : Term t) : Uniform fun V _ ρ ↦ ZFSet.IsOrdinal (t V ρ) :=
  ht.bind (.bounded (.isOrdinal 0))

/-- Countability of a term. -/
theorem Term.countable (ht : Term t) : Uniform fun V _ ρ ↦ IsCountableIn V (t V ρ) :=
  ht.bind uniform_countable

/-- Finiteness of a term. -/
theorem Term.finite (ht : Term t) : Uniform fun V _ ρ ↦ IsFiniteIn V (t V ρ) :=
  ht.bind TreePoset.uniform_finite

/-- Pairing of terms. -/
theorem Term.pair (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ ZFSet.pair (t V ρ) (s V ρ) :=
  ⟨fun V _ ρ h ↦ pair_mem (ht.mem V ρ h) (hs.mem V ρ h),
    hs.shift.bind (ht.shift.shift.bind (.bounded (.isPair 0 1 2)))⟩

/-- Uniform implication. -/
theorem implication (hp : Uniform P) (hq : Uniform Q) :
    Uniform fun V _ ρ ↦ P V ρ → Q V ρ :=
  (hp.and hq.not).not.of_iff fun _ _ _ _ ↦ by rw [not_and_not_right]

/-- Existential quantification over the model. -/
theorem existsIn (h : Uniform fun V _ ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ ∃ x ∈ V, R V x ρ := h.ex

/-- Universal quantification over the model. -/
theorem forallIn (h : Uniform fun V _ ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ ∀ x ∈ V, R V x ρ := by
  refine h.not.ex.not.of_iff fun _ _ _ _ ↦ ?_
  push Not
  rfl

/-- Existential quantification over a term. -/
theorem existsMem (ht : Term t) (h : Uniform fun V _ ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ ∃ x ∈ t V ρ, R V x ρ := by
  refine (((Term.var 0).member ht.shift).and h).ex.of_iff fun V _ ρ hρ ↦ ?_
  exact ⟨fun ⟨x, _, hx, hr⟩ ↦ ⟨x, hx, hr⟩,
    fun ⟨x, hx, hr⟩ ↦ ⟨x, trans (ht.mem V ρ hρ) hx, hx, hr⟩⟩

/-- Universal quantification over a term. -/
theorem forallMem (ht : Term t) (h : Uniform fun V _ ρ ↦ R V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ ∀ x ∈ t V ρ, R V x ρ := by
  refine (implication ((Term.var 0).member ht.shift) h).not.ex.not.of_iff fun V _ ρ hρ ↦ ?_
  push Not
  exact ⟨fun h x hx ↦ h x (trans (ht.mem V ρ hρ) hx) hx, fun h x _ ↦ h x⟩

end TopologyByExample.Forcing.StageChoice
