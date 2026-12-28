/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.PolynomialProjection

/-!
# Comparing projected polynomials under a change of names

At a fixed output point the labels only enter through their evaluated
values. This lets us apply the composition law when the maps agree
pointwise but the chosen names for their labels may differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh.Projection

open ForcingPoset

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {S T U : ZFSet.{u}}
  {f f' : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion}
  {h : BoundedLatticeHom R.completion P.completion}
  {A : GermMap f S T} {A' : GermMap f' S T} {B : GermMap g U S} {H : GermMap h U T}
  {x : P.Generics} {u w : ℕ ↪ ZFSet.{u}} {G K : ℕ → Series ℕ}
  {v : Q.Generics → ℕ ↪ ZFSet.{u}} {F : Q.Generics → ℕ → Series ℕ}
  {r : R.Generics → ℕ ↪ ZFSet.{u}} {J : R.Generics → ℕ → Series ℕ}

/-- Change the names, keeping the same Boolean projection and the same labels. -/
def change (p : Projection A x v F u G) (hf : f = f')
    (hl : ∀ a, (A.label a).eval x = (A'.label a).eval x) : Projection A' x v F u G := by
  subst f'
  exact ⟨p.pos, ⟨p.reps.var, p.reps.read, fun i ↦ (hl _).symm.trans (p.reps.label i)⟩,
    p.tight, p.projects⟩

/-- Composition with pointwise rather than syntactic equality of the label maps. -/
theorem of_comp (p : Projection H x r J u G)
    (i : ∀ y, Projection B y r J (v y) (F y)) (o : Projection A x v F w K)
    (hf : f.comp g = h) (hl : ∀ a, (A.label (B.label a)).eval x = (H.label a).eval x)
    (n : ℕ) : carry u (G n) = carry w (K n) :=
  (p.change (A' := A.comp B) hf.symm fun a ↦ (hl a).symm).comp i o n

end TopologyByExample.Forcing.CaptureSmall.Walsh.Projection
