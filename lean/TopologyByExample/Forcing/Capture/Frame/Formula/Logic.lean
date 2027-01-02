/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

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

variable {Δ : Set ZFSet.{u} → Prop}

variable {s t r : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
  {A : ∀ (V : Set ZFSet.{u}) [ModelOf Δ V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- The first uncountable ordinal. -/
theorem TermOver.aleph1 : TermOver Δ fun V _ _ ↦ aleph1In V :=
  .const (fun _ _ ↦ aleph1In_mem) uniform_aleph1

/-- The result of inserting one element into a set. -/
theorem TermOver.insert (ht : TermOver Δ t) (hs : TermOver Δ s) :
    TermOver Δ fun V _ ρ ↦ Insert.insert (t V ρ) (s V ρ) :=
  ⟨fun V _ ρ h ↦ insert_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = Insert.insert x z)
      (.bounded (PureDelta0.isInsert 1 2 0)) (.var 0) ht.shift hs.shift⟩

/-- Union of a family. -/
theorem TermOver.unions (ht : TermOver Δ t) : TermOver Δ fun V _ ρ ↦ ZFSet.sUnion (t V ρ) :=
  ⟨fun V _ ρ h ↦ sUnion_mem (ht.mem V ρ h), app₂ (R := fun _ _ y x ↦ y = ZFSet.sUnion x)
    (.bounded (PureDelta0.isSUnion 1 0)) (.var 0) ht.shift⟩

/-- Membership of terms. -/
theorem mem (ht : TermOver Δ t) (hs : TermOver Δ s) : UniformOver Δ fun V _ ρ ↦ t V ρ ∈ s V ρ :=
  app₂ (R := fun _ _ a b ↦ a ∈ b) (.bounded (PureDelta0.mem 0 1)) ht hs

/-- Equality of terms. -/
theorem eq (ht : TermOver Δ t) (hs : TermOver Δ s) : UniformOver Δ fun V _ ρ ↦ t V ρ = s V ρ :=
  app₂ (R := fun _ _ a b ↦ a = b) (.bounded (PureDelta0.eq 0 1)) ht hs

/-- Inclusion of terms. -/
theorem sub (ht : TermOver Δ t) (hs : TermOver Δ s) : UniformOver Δ fun V _ ρ ↦ t V ρ ⊆ s V ρ :=
  app₂ (R := fun _ _ a b ↦ a ⊆ b) (.bounded (PureDelta0.subset 0 1)) ht hs

/-- Function graphs between two sets. -/
theorem func (ht : TermOver Δ t) (hs : TermOver Δ s) (hr : TermOver Δ r) :
    UniformOver Δ fun V _ ρ ↦ ZFSet.IsFunc (t V ρ) (s V ρ) (r V ρ) :=
  app₃ (R := fun _ _ a b c ↦ ZFSet.IsFunc a b c)
    (.bounded (PureDelta0.isFunc 0 1 2)) ht hs hr

/-- Existential quantification bounded by a term. -/
theorem bex (ht : TermOver Δ t) (h : UniformOver Δ fun V _ ρ ↦ A V (ρ 0) (fun i ↦ ρ (i + 1))) :
    UniformOver Δ fun V _ ρ ↦ ∃ x ∈ t V ρ, A V x ρ := by
  have h' : UniformOver Δ fun V _ ρ ↦ ∃ x ∈ V, x ∈ t V ρ ∧ A V x ρ :=
    ex ((mem (.var 0) ht.shift).and h)
  exact h'.of_iff fun V _ ρ hρ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩,
    fun ⟨x, h⟩ ↦ ⟨x, trans (ht.mem V ρ hρ) h.1, h⟩⟩

/-- Universal quantification bounded by a term. -/
theorem ball (ht : TermOver Δ t) (h : UniformOver Δ fun V _ ρ ↦ A V (ρ 0) (fun i ↦ ρ (i + 1))) :
    UniformOver Δ fun V _ ρ ↦ ∀ x ∈ t V ρ, A V x ρ :=
  (bex (A := fun V _ x ρ ↦ ¬ A V x ρ) ht h.not).not.of_iff fun _ _ _ _ ↦ by simp

namespace Term

export TermOver (aleph1)

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Insert one element. -/
theorem insert (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ Insert.insert (t V ρ) (s V ρ) :=
  TermOver.insert ht hs

/-- Take the union of a set. -/
theorem unions (ht : Term t) : Term fun V _ ρ ↦ ZFSet.sUnion (t V ρ) :=
  TermOver.unions ht

end Term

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
      | with_reducible exact TermOver.var _
      | with_reducible exact TermOver.omega
      | with_reducible exact TermOver.empty
      | with_reducible exact TermOver.aleph1
      | with_reducible refine TermOver.pair ?_ ?_
      | with_reducible refine TermOver.insert ?_ ?_
      | with_reducible refine TermOver.unions ?_
      | with_reducible refine CaptureFormula.mem ?_ ?_
      | with_reducible refine CaptureFormula.eq ?_ ?_
      | with_reducible refine sub ?_ ?_
      | with_reducible refine func ?_ ?_ ?_
      | with_reducible refine UniformOver.not ?_
      | with_reducible refine UniformOver.and ?_ ?_
      | with_reducible refine UniformOver.or ?_ ?_
      | with_reducible refine UniformOver.iff ?_ ?_
      | with_reducible refine ex ?_
      | with_reducible refine all ?_
      | with_reducible refine bex ?_ ?_
      | with_reducible refine ball ?_ ?_
      | with_reducible refine imp ?_ ?_
      | ($user:tactic))))

/-- Injectivity and its function clause. -/
theorem injection : UniformOver Δ fun _ _ ρ ↦ IsInjection (ρ 0) (ρ 1) (ρ 2) := by
  unfold IsInjection
  uform

/-- Existence of an injection in the model. -/
theorem has_injection : UniformOver Δ fun V _ ρ ↦ HasInjectionIn V (ρ 0) (ρ 1) := by
  unfold HasInjectionIn
  uform [injection]

end TopologyByExample.Forcing.CaptureFormula
