/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.Selecting
public import TopologyByExample.Forcing.Capture.Signs.Projections.PolynomialProjection
public import TopologyByExample.Forcing.Capture.Signs.Projections.ProjectScalar

/-!
# Projections by retaining first occurrences

A code for the output records all projected variables and their
coefficient cuts, including repeated labels. Keeping the first copy
of each label and substituting these positions in the projected cuts
gives a polynomial on an injective sequence of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}

/-- The data before removal of duplicates. Each coefficient corresponds
to a finite subset of the list of selected positions. -/
structure Selected (A : GermMap f S T) (x : P.Generics)
    (v : Q.Generics → ℕ ↪ ZFSet.{u}) (F : Q.Generics → ℕ → Series ℕ)
    (p : ℕ → ZFSet.{u}) (R : ℕ → Series ℕ) : Prop where
  /-- The raw labels. -/
  names : ∀ i, ∃ a : Q.ElementName S,
    (∀ y, a.eval y = v y (selectVar id (F y) i)) ∧ (A.label a).eval x = p i
  /-- Each rational cut has a Boolean value. -/
  cuts : ∀ (n : ℕ) (s : Finset ℕ), HasCuts fun y ↦ F y n (s.image (selectVar id (F y)))
  /-- The output coefficients are obtained by projecting all the rational cuts. -/
  coeff : ∀ (n : ℕ) (s : Finset ℕ), R n s = ratioLimit (germFilter f x)
    fun y ↦ F y n (s.image (selectVar id (F y)))

namespace Selected

variable {A : GermMap f S T} {x : P.Generics} {v : Q.Generics → ℕ ↪ ZFSet.{u}}
  {F : Q.Generics → ℕ → Series ℕ} {p : ℕ → ZFSet.{u}} {R : ℕ → Series ℕ}
  {d : ℕ} {C : ℝ} {u : ℕ ↪ ZFSet.{u}} {G : ℕ → Series ℕ} (h : Selected A x v F p R)

include h

/-- Removing duplicates leaves a list with all the required representatives. -/
theorem indices :
    Function.Injective (p ∘ retain p) ∧ Covers (germFilter f x)
      (fun y ↦ selectVar id (F y) ∘ retain p) (fun y ↦ selectVar id (F y)) := by
  choose a ha hp using h.names
  exact Representatives.retain (v := v) (w := fun y ↦ selectVar id (F y)) A x a
    (fun i ↦ .of_forall (ha i)) (fun i ↦ ⟨Nat.pair 0 i, .of_forall fun _ ↦ selectVar_basic ..⟩)
    hp

/-- Any codes for the retained variables and coefficients give a projection. -/
theorem projection (hu : ∀ i, u i = p (retain p i))
    (hg : ∀ n s, G n s = R n (s.image (retain p)))
    (hw : ∀ n, ∀ᶠ y in germFilter f x, Weight (F y n) d C) :
    Nonempty (Projection A x v F u G) := by
  choose a ha hp using h.names
  let w y := selectVar id (F y)
  let σ y := w y ∘ retain p
  refine ⟨⟨σ, ⟨a ∘ retain p, fun i ↦ .of_forall (ha _), fun i ↦ (hp _).trans (hu i).symm⟩,
    fun n ↦ h.indices.2.tight (F := F) (u := fun _ ↦ id) (hw n), ?_⟩⟩
  intro n m
  rw [hg, h.coeff]
  have he := (h.cuts n (m.image (retain p))).tendsto (f := f) x
    ((hw n).mono fun _ hw ↦ hw.abs_le _)
  simpa only [scalar, germFilter, σ, w, imageVar, Finset.image_image] using he

end Selected

end TopologyByExample.Forcing.CaptureSmall.Walsh
