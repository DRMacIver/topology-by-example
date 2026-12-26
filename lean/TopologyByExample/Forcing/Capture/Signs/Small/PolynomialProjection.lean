/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.CompareStages
public import TopologyByExample.Forcing.Capture.Signs.Small.Probe

/-!
# Projecting a sequence of polynomials

The sequence uses a common list of variables. Representatives of their
germs transport all its columns simultaneously. On the actual labels
the projected series agree for all choices of representatives and
compose through every intermediate cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter ForcingPoset

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {S T U : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion}

/-- A simultaneous projection of all columns of a polynomial sequence. -/
structure Projection (A : GermMap f S T) (x : P.Generics)
    (v : Q.Generics → ℕ ↪ ZFSet.{u}) (F : Q.Generics → ℕ → Series ℕ)
    (u : ℕ ↪ ZFSet.{u}) (G : ℕ → Series ℕ) where
  /-- Positions in the varying input basis. -/
  pos : Q.Generics → ℕ → ℕ
  /-- Each position represents the prescribed output label. -/
  reps : Representatives A x v pos u
  /-- Eventual representation of all significant monomials. -/
  tight : ∀ n, Tight (germFilter f x) (imageVar pos) (fun y ↦ F y n)
  /-- The coefficient at each monomial has the prescribed limit. -/
  projects : ∀ n, Projects (germFilter f x) (imageVar pos) (fun y ↦ F y n) (G n)

namespace Projection

variable {A : GermMap f S T} {x : P.Generics}
  {v : Q.Generics → ℕ ↪ ZFSet.{u}} {F : Q.Generics → ℕ → Series ℕ}
  {u w : ℕ ↪ ZFSet.{u}} {G K : ℕ → Series ℕ} {d : ℕ} {C L : ℝ}

/-- The same degree, mass and absolute column bounds hold at the output point. -/
theorem transfer (h : Projection A x v F u G)
    (hw : ∀ n, ∀ᶠ y in germFilter f x, Weight (F y n) d C)
    (hl : ∀ s : Finset ℕ, ∀ᶠ y in germFilter f x, ∀ m, ∑ n ∈ s, |F y n m| ≤ L) :
    ∃ p : Probe ℕ, p.tests = G ∧ p.degree = d ∧ p.cost = C ∧ p.budget = L :=
  Probe.transfer (F := F) h.reps.distinct.separates h.projects hw hl

/-- On the actual labels each output polynomial is unique. -/
theorem canonical (h : Projection A x v F u G) (k : Projection A x v F w K) (n : ℕ) :
    carry u (G n) = carry w (K n) :=
  h.reps.canonical k.reps (h.projects n) (k.projects n) (h.tight n) (k.tight n)

/-- Hence the evaluations agree even for an external assignment of signs. -/
theorem value_eq (h : Projection A x v F u G) (k : Projection A x v F w K)
    (z : ZFSet.{u} → Bool) (n : ℕ) :
    value (G n) (z ∘ u) = value (K n) (z ∘ w) := by
  rw [← value_carry, ← value_carry, h.canonical k]

variable {B : GermMap g U S} {r : R.Generics → ℕ ↪ ZFSet.{u}}
  {J : R.Generics → ℕ → Series ℕ}

/-- Projection along a composite agrees with projecting first to the
intermediate model and then to the given point. -/
theorem comp (h : Projection (A.comp B) x r J u G)
    (i : ∀ y, Projection B y r J (v y) (F y)) (o : Projection A x v F w K) (n : ℕ) :
    carry u (G n) = carry w (K n) := by
  have hs : TwoStages (germFilter (f.comp g) x) (germFilter f x) (germFilter g)
      (imageVar h.pos) (fun y ↦ imageVar (i y).pos) (imageVar o.pos)
      (fun z ↦ J z n) (G n) (fun y ↦ F y n) (K n) :=
    ⟨fun _ hh ↦ eventually_comp (b := x.property.point.comp f) (f := g) hh,
      h.projects n, .of_forall fun y ↦ (i y).projects n, o.projects n⟩
  have hi : ∀ᶠ y in germFilter f x, Nonempty (Representatives B y r (i y).pos (v y)) :=
    .of_forall fun y ↦ ⟨(i y).reps⟩
  exact hs.canonical (h.reps.monomial_comp hi o.reps)
    (.of_forall fun y ↦ (i y).tight n) (o.tight n) (h.reps.inner_decides hi) (h.tight n)

/-- An external evaluation bound passes through a composite exactly as
through the two individual projections. -/
theorem value_comp (h : Projection (A.comp B) x r J u G)
    (i : ∀ y, Projection B y r J (v y) (F y)) (o : Projection A x v F w K)
    (z : ZFSet.{u} → Bool) (n : ℕ) :
    value (G n) (z ∘ u) = value (K n) (z ∘ w) := by
  rw [← value_carry, ← value_carry, h.comp i o]

end Projection

end TopologyByExample.Forcing.CaptureSmall.Walsh
