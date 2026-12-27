/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.Capture.Frame.Formula.Syntax

/-!
# Bounded quantifiers for uniform formulas

The composition rules allow the formula of an iterand to use the same
explicit bounded quantifiers as its mathematical specification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel TreePoset



variable {s t r : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {P Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
  {A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- The first uncountable ordinal. -/
theorem Term.aleph1 : Term.{u} fun V _ _ ↦ aleph1In V :=
  .const (fun _ _ ↦ aleph1In_mem) uniform_aleph1

/-- The result of inserting one element into a set. -/
theorem Term.insert (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ Insert.insert (t V ρ) (s V ρ) :=
  ⟨fun V _ ρ h ↦ insert_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = Insert.insert x z)
      (.bounded (PureDelta0.isInsert 1 2 0)) (.var 0) ht.shift hs.shift⟩

/-- Union of a family. -/
theorem Term.unions (ht : Term t) : Term fun V _ ρ ↦ ZFSet.sUnion (t V ρ) :=
  ⟨fun V _ ρ h ↦ sUnion_mem (ht.mem V ρ h), app₂ (R := fun _ _ y x ↦ y = ZFSet.sUnion x)
    (.bounded (PureDelta0.isSUnion 1 0)) (.var 0) ht.shift⟩

/-- Membership of terms. -/
theorem mem (ht : Term t) (hs : Term s) : Uniform fun V _ ρ ↦ t V ρ ∈ s V ρ :=
  app₂ (R := fun _ _ a b ↦ a ∈ b) (.bounded (PureDelta0.mem 0 1)) ht hs

/-- Equality of terms. -/
theorem eq (ht : Term t) (hs : Term s) : Uniform fun V _ ρ ↦ t V ρ = s V ρ :=
  app₂ (R := fun _ _ a b ↦ a = b) (.bounded (PureDelta0.eq 0 1)) ht hs

/-- Inclusion of terms. -/
theorem sub (ht : Term t) (hs : Term s) : Uniform fun V _ ρ ↦ t V ρ ⊆ s V ρ :=
  app₂ (R := fun _ _ a b ↦ a ⊆ b) (.bounded (PureDelta0.subset 0 1)) ht hs

/-- Function graphs between two sets. -/
theorem func (ht : Term t) (hs : Term s) (hr : Term r) :
    Uniform fun V _ ρ ↦ ZFSet.IsFunc (t V ρ) (s V ρ) (r V ρ) :=
  app₃ (R := fun _ _ a b c ↦ ZFSet.IsFunc a b c)
    (.bounded (PureDelta0.isFunc 0 1 2)) ht hs hr

/-- Existential quantification bounded by a term. -/
theorem bex (ht : Term t) (h : Uniform fun V _ ρ ↦ A V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ ∃ x ∈ t V ρ, A V x ρ := by
  have h' : Uniform fun V _ ρ ↦ ∃ x ∈ V, x ∈ t V ρ ∧ A V x ρ :=
    ex ((mem (.var 0) ht.shift).and h)
  exact h'.of_iff fun V _ ρ hρ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩,
    fun ⟨x, h⟩ ↦ ⟨x, trans (ht.mem V ρ hρ) h.1, h⟩⟩

/-- Universal quantification bounded by a term. -/
theorem ball (ht : Term t) (h : Uniform fun V _ ρ ↦ A V (ρ 0) (fun i ↦ ρ (i + 1))) :
    Uniform fun V _ ρ ↦ ∀ x ∈ t V ρ, A V x ρ :=
  (bex (A := fun V _ x ρ ↦ ¬ A V x ρ) ht h.not).not.of_iff fun _ _ _ _ ↦ by simp

/-- Prove uniform definability by decomposing a formula into terms and relations. -/
syntax "uform" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| uform) => `(tactic| uform [])
| `(tactic| uform [$hs,*]) => do
  let alts ← hs.getElems.mapM fun p ↦ `(tactic| first
    | with_reducible exact $p
    | with_reducible apply app₁ $p
    | with_reducible apply app₂ $p
    | with_reducible apply app₃ $p
    | with_reducible apply $p)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    repeat' ((try beta_reduce); first
      | with_reducible exact Term.var _
      | with_reducible exact Term.omega
      | with_reducible exact Term.empty
      | with_reducible exact Term.aleph1
      | with_reducible refine Term.pair ?_ ?_
      | with_reducible refine Term.insert ?_ ?_
      | with_reducible refine Term.unions ?_
      | with_reducible refine CaptureFormula.mem ?_ ?_
      | with_reducible refine CaptureFormula.eq ?_ ?_
      | with_reducible refine sub ?_ ?_
      | with_reducible refine func ?_ ?_ ?_
      | with_reducible refine Uniform.not ?_
      | with_reducible refine Uniform.and ?_ ?_
      | with_reducible refine Uniform.or ?_ ?_
      | with_reducible refine Uniform.iff ?_ ?_
      | with_reducible refine ex ?_
      | with_reducible refine all ?_
      | with_reducible refine bex ?_ ?_
      | with_reducible refine ball ?_ ?_
      | with_reducible refine imp ?_ ?_
      | ($user:tactic))))

/-- Injectivity and its function clause. -/
theorem injection : Uniform.{u} fun _ _ ρ ↦ IsInjection (ρ 0) (ρ 1) (ρ 2) := by
  unfold IsInjection
  uform

/-- Existence of an injection in the model. -/
theorem has_injection : Uniform.{u} fun V _ ρ ↦ HasInjectionIn V (ρ 0) (ρ 1) := by
  unfold HasInjectionIn
  uform [injection]

end TopologyByExample.Forcing.CaptureFormula
