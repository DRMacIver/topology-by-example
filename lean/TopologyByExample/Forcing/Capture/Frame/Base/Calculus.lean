/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.Capture.Frame.Base.Traces

/-!
# First-order operations on traces

The environment is presented as a list of expressions in one configuration.
An additional bound variable is supplied by taking the two projections of a pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

variable {P Q : (ℕ → ZFSet.{u}) → Prop} {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- A formula in one variable. -/
def Unary (S B : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop := Read S B fun ρ ↦ P (ρ 0)

/-- A formula in two variables. -/
def Binary (S B : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  Read S B fun ρ ↦ P (ρ 0) (ρ 1)

/-- A formula in three variables. -/
def Ternary (S B : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  Read S B fun ρ ↦ P (ρ 0) (ρ 1) (ρ 2)

/-- Restrict a test to equivalent expressions on its domain. -/
theorem Test.of_iff {P Q : ZFSet.{u} → Prop} (hp : Test S B P)
    (he : ∀ x ∈ S, P x ↔ Q x) : Test S B Q := by
  have h : ZFSet.sep P S = ZFSet.sep Q S := by
    ext x
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right (he x)
  unfold Test at *
  rwa [← h]

/-- Read a test at the input variable. -/
theorem Unary.test {P : ZFSet.{u} → Prop} (hp : Unary S B P) : Test S B P :=
  hp (fun _ x ↦ x) (fun _ ↦ .var)

/-- Get the binary relation as a single test on coded pairs. -/
theorem Binary.test {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Binary S B P) :
    Test S B (fun z ↦ P (unpack z).1 (unpack z).2) :=
  hp (fun | 0 => fun x ↦ (unpack x).1 | _ => fun x ↦ (unpack x).2)
    (fun i ↦ by cases i <;> [exact .left .var; exact .right .var])

/-- Get a ternary relation as a single test on coded triples. -/
theorem Ternary.test {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hp : Ternary S B P) :
    Test S B (fun z ↦ P (unpack z).1 (unpack (unpack z).2).1 (unpack (unpack z).2).2) :=
  hp (fun | 0 => fun x ↦ (unpack x).1 | 1 => fun x ↦ (unpack (unpack x).2).1
          | _ => fun x ↦ (unpack (unpack x).2).2)
    (fun i ↦ by
      rcases i with _ | _ | _
      · exact .left .var
      · exact .left (.right .var)
      · exact .right (.right .var))

/-- A variable expression. -/
theorem Term.var (i : ℕ) : Term S (fun ρ ↦ ρ i) := fun _ he ↦ he i

/-- A constant expression. -/
theorem Term.const (hx : x ∈ S) : Term S (fun _ ↦ x) := fun _ _ ↦ .const hx

/-- Pairing expressions. -/
theorem Term.pair (hs : Term S s) (ht : Term S t) :
    Term S (fun ρ ↦ ZFSet.pair (s ρ) (t ρ)) :=
  fun e he ↦ .pair (hs e he) (ht e he)

/-- The first projection. -/
theorem Term.left (hs : Term S s) : Term S (fun ρ ↦ (unpack (s ρ)).1) :=
  fun e he ↦ .left (hs e he)

/-- The second projection. -/
theorem Term.right (hs : Term S s) : Term S (fun ρ ↦ (unpack (s ρ)).2) :=
  fun e he ↦ .right (hs e he)

/-- Evaluation on configurations gives a configuration. -/
theorem Term.mem (h : Domain S) (hs : Term S s) (ρ) (hρ : ∀ i, ρ i ∈ S) : s ρ ∈ S :=
  (hs (fun i _ ↦ ρ i) (fun i ↦ .const (hρ i))).mem h h.empty

/-- Substitution into unary predicates. -/
theorem Unary.app {P : ZFSet.{u} → Prop} (hp : Unary S B P) (hs : Term S s) :
    Read S B fun ρ ↦ P (s ρ) := fun e he ↦
  hp (fun _ z ↦ s (fun i ↦ e i z)) (fun _ ↦ hs e he)

/-- Substitution into binary predicates. -/
theorem Binary.app {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Binary S B P)
    (hs : Term S s) (ht : Term S t) : Read S B fun ρ ↦ P (s ρ) (t ρ) := fun e he ↦
  hp (fun | 0 => fun z ↦ s (fun i ↦ e i z) | _ => fun z ↦ t (fun i ↦ e i z))
    (fun i ↦ by cases i <;> [exact hs e he; exact ht e he])

/-- Substitution into ternary predicates. -/
theorem Ternary.app {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {r : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hp : Ternary S B P)
    (hs : Term S s) (ht : Term S t) (hr : Term S r) : Read S B fun ρ ↦ P (s ρ) (t ρ) (r ρ) :=
  fun e he ↦ hp (fun | 0 => fun z ↦ s (fun i ↦ e i z) | 1 => fun z ↦ t (fun i ↦ e i z)
                      | _ => fun z ↦ r (fun i ↦ e i z))
    (fun i ↦ by rcases i with _ | _ | _ <;> [exact hs e he; exact ht e he; exact hr e he])

namespace Read

/-- Equivalent formulas. -/
theorem of_iff (h : Domain S) (hp : Read S B P)
    (he : ∀ ρ, (∀ i, ρ i ∈ S) → (P ρ ↔ Q ρ)) : Read S B Q :=
  fun e hv ↦ (hp e hv).of_iff (fun _ hx ↦ he _ fun i ↦ (hv i).mem h hx)

/-- Membership in a fixed test. -/
theorem pred (h : Algebra S B) (ha : A ∈ B) (hs : Term S s) :
    Read S B fun ρ ↦ s ρ ∈ A := fun e hv ↦ h.pred ha (hs e hv)

/-- Membership of one input in another. -/
theorem mem (h : Algebra S B) (hs : Term S s) (ht : Term S t) :
    Read S B fun ρ ↦ s ρ ∈ t ρ := fun e hv ↦ h.mem (hs e hv) (ht e hv)

/-- Equality. -/
theorem eq (h : Algebra S B) (hs : Term S s) (ht : Term S t) :
    Read S B fun ρ ↦ s ρ = t ρ := fun e hv ↦ h.eq (hs e hv) (ht e hv)

/-- Negation. -/
theorem not (h : Algebra S B) (hp : Read S B P) : Read S B fun ρ ↦ ¬ P ρ :=
  fun e hv ↦ h.neg (hp e hv)

/-- Conjunction. -/
theorem and (h : Algebra S B) (hp : Read S B P) (hq : Read S B Q) :
    Read S B fun ρ ↦ P ρ ∧ Q ρ := fun e hv ↦ h.conj (hp e hv) (hq e hv)

/-- Disjunction. -/
theorem or (h : Algebra S B) (hp : Read S B P) (hq : Read S B Q) :
    Read S B fun ρ ↦ P ρ ∨ Q ρ :=
  of_iff h.toDomain (not h (and h (not h hp) (not h hq))) fun _ _ ↦ by tauto

/-- Implication. -/
theorem imp (h : Algebra S B) (hp : Read S B P) (hq : Read S B Q) :
    Read S B fun ρ ↦ P ρ → Q ρ :=
  of_iff h.toDomain (or h (not h hp) hq) fun _ _ ↦ by tauto

/-- Equivalence. -/
theorem iff (h : Algebra S B) (hp : Read S B P) (hq : Read S B Q) :
    Read S B fun ρ ↦ P ρ ↔ Q ρ :=
  of_iff h.toDomain (and h (imp h hp hq) (imp h hq hp)) fun _ _ ↦ iff_iff_implies_and_implies.symm

/-- A predicate independent of the inputs. -/
theorem prop (h : Algebra S B) (p : Prop) : Read S B (fun _ ↦ p) := by
  have ht := eq h (.var 0) (.var 0)
  by_cases hp : p
  · exact of_iff h.toDomain ht fun _ _ ↦ iff_of_true rfl hp
  · exact of_iff h.toDomain (not h ht) fun _ _ ↦ iff_of_false (not_not.mpr rfl) hp

/-- Shifting the environment leaves an expression in the calculus. -/
theorem _root_.TopologyByExample.Forcing.Capture.Trace.Term.shift (hs : Term S s) :
    Term S (fun ρ ↦ s (fun i ↦ ρ (i + 1))) :=
  fun e he ↦ hs (fun i ↦ e (i + 1)) fun i ↦ he (i + 1)

variable {R : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- Existential quantification over all configurations. -/
theorem ex (h : Algebra S B) (hr : Read S B fun ρ ↦ R (ρ 0) (fun i ↦ ρ (i + 1))) :
    Read S B fun ρ ↦ ∃ y ∈ S, R y ρ := by
  intro e he
  refine (h.proj (hr (fun | 0 => fun x ↦ (unpack x).1
                           | i + 1 => fun x ↦ e i (unpack x).2) ?_)).of_iff ?_
  · rintro (_ | i)
    · exact .left .var
    · exact (he i).comp (.right .var)
  · intro z _
    simp only [unpack_pair]

/-- Universal quantification. -/
theorem all (h : Algebra S B) (hr : Read S B fun ρ ↦ R (ρ 0) (fun i ↦ ρ (i + 1))) :
    Read S B fun ρ ↦ ∀ y ∈ S, R y ρ :=
  of_iff h.toDomain (not h (ex h (R := fun y ρ ↦ ¬ R y ρ) (not h hr))) fun _ _ ↦ by simp

/-- Existential quantification over a fixed test. -/
theorem bexA (h : Algebra S B) (ha : A ∈ B)
    (hr : Read S B fun ρ ↦ R (ρ 0) (fun i ↦ ρ (i + 1))) :
    Read S B fun ρ ↦ ∃ y ∈ A, R y ρ := by
  refine of_iff h.toDomain (ex h (R := fun y ρ ↦ y ∈ A ∧ R y ρ)
    (and h (pred h ha (.var 0)) hr)) fun ρ _ ↦ ?_
  exact ⟨fun ⟨y, _, hy, hr⟩ ↦ ⟨y, hy, hr⟩, fun ⟨y, hy, hr⟩ ↦ ⟨y, h.sub ha hy, hy, hr⟩⟩

/-- Universal quantification over a fixed test. -/
theorem ballA (h : Algebra S B) (ha : A ∈ B)
    (hr : Read S B fun ρ ↦ R (ρ 0) (fun i ↦ ρ (i + 1))) :
    Read S B fun ρ ↦ ∀ y ∈ A, R y ρ :=
  of_iff h.toDomain (not h (bexA h ha (R := fun y ρ ↦ ¬ R y ρ) (not h hr))) fun _ _ ↦ by simp

/-- Existential quantification over the members of a term. -/
theorem bex (h : Algebra S B) (hs : Term S s)
    (hr : Read S B fun ρ ↦ R (ρ 0) (fun i ↦ ρ (i + 1))) :
    Read S B fun ρ ↦ ∃ y ∈ s ρ, R y ρ := by
  refine of_iff h.toDomain (ex h (R := fun y ρ ↦ y ∈ s ρ ∧ R y ρ)
    (and h (mem h (.var 0) hs.shift) hr)) fun ρ hρ ↦ ?_
  exact ⟨fun ⟨y, _, hy, hr⟩ ↦ ⟨y, hy, hr⟩, fun ⟨y, hy, hr⟩ ↦
    ⟨y, h.trans (hs.mem h.toDomain ρ hρ) hy, hy, hr⟩⟩

/-- Universal quantification over the members of a term. -/
theorem ball (h : Algebra S B) (hs : Term S s)
    (hr : Read S B fun ρ ↦ R (ρ 0) (fun i ↦ ρ (i + 1))) :
    Read S B fun ρ ↦ ∀ y ∈ s ρ, R y ρ :=
  of_iff h.toDomain (not h (bex h hs (R := fun y ρ ↦ ¬ R y ρ) (not h hr))) fun _ _ ↦ by simp

end Read

/-- Use the first-order calculus with the given algebra and additional tests. -/
syntax "trace_def " ident (" [" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| trace_def $h:ident) => `(tactic| trace_def $h:ident [])
| `(tactic| trace_def $h:ident [$hs,*]) => do
  let alts ← hs.getElems.mapM fun p ↦ `(tactic| first
    | with_reducible exact $p
    | with_reducible apply $p
    | with_reducible apply Unary.app $p
    | with_reducible apply Binary.app $p
    | with_reducible apply Ternary.app $p)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    try unfold Unary
    try unfold Binary
    try unfold Ternary
    repeat' ((try beta_reduce); first
      | with_reducible exact Term.var _
      | with_reducible exact Term.const (by assumption)
      | with_reducible exact Term.const (Domain.empty (Algebra.toDomain $h))
      | with_reducible exact Term.const (Domain.nat (Algebra.toDomain $h) (zfNat_mem_omega _))
      | ($user:tactic)
      | with_reducible refine Term.pair ?_ ?_
      | with_reducible refine Term.left ?_
      | with_reducible refine Term.right ?_
      | with_reducible exact Read.prop $h _
      | with_reducible refine Read.pred $h (by assumption) ?_
      | with_reducible refine Read.mem $h ?_ ?_
      | with_reducible refine Read.eq $h ?_ ?_
      | with_reducible refine Read.not $h ?_
      | with_reducible refine Read.and $h ?_ ?_
      | with_reducible refine Read.or $h ?_ ?_
      | with_reducible refine Read.iff $h ?_ ?_
      | with_reducible refine Read.ex $h ?_
      | with_reducible refine Read.all $h ?_
      | with_reducible refine Read.bexA $h (by assumption) ?_
      | with_reducible refine Read.ballA $h (by assumption) ?_
      | with_reducible refine Read.bex $h ?_ ?_
      | with_reducible refine Read.ball $h ?_ ?_
      | with_reducible refine Read.imp $h ?_ ?_)))

end Trace

end TopologyByExample.Forcing.Capture
