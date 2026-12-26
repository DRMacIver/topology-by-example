/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.PolynomialProjection

/-!
# Fixed polynomials at a terminal reading

If a column is already decided and the input variables have fixed
germs, it is its own projection. The comparison uses the identity
substitution. Only one column needs to be decided at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {A : GermMap f S T} {x : P.Generics}
  {v : Q.Generics → ℕ ↪ ZFSet.{u}} {F : Q.Generics → ℕ → Series ℕ}
  {u w : ℕ ↪ ZFSet.{u}} {G : ℕ → Series ℕ} {g : Series ℕ} {d n : ℕ} {C : ℝ}

/-- A fixed input basis projects to itself. Pointwise eventual equality suffices. -/
def Representatives.fixed (A : GermMap f S T) (hs : S ∈ M.carrier)
    (hv : ∀ i, ∀ᶠ y in germFilter f x, v y i = w i) (hw : ∀ i, w i ∈ S) :
    Representatives A x v (fun _ ↦ id) w where
  var i := ElementName.const Q hs (hw i)
  read i := (hv i).mono fun y h ↦ (ElementName.eval_const hs (hw i) y).trans h.symm
  label i := A.label_const x hs (hw i)

/-- A fixed column is unchanged on its actual labels. -/
theorem Projection.fixed (h : Projection A x v F u G) (hs : S ∈ M.carrier)
    (hv : ∀ i, ∀ᶠ y in germFilter f x, v y i = w i) (hw : ∀ i, w i ∈ S)
    (hg : Weight g d C) (he : ∀ᶠ y in germFilter f x, F y n = g) :
    carry u (G n) = carry w g := by
  refine h.reps.canonical (Representatives.fixed A hs hv hw) (h.projects n) ?_ (h.tight n) ?_
  · intro m
    refine tendsto_const_nhds.congr' (he.mono fun y hy ↦ ?_)
    simp [hy, imageVar]
  intro ε hε
  have hf := hg.large_finite hε
  refine ⟨hf.toFinset, he.mono fun y hy m hm ↦ ⟨m, ?_, by simp [imageVar]⟩⟩
  rw [Set.Finite.mem_toFinset]
  exact hy ▸ hm

/-- At a terminal reading the value is fixed for every external assignment. -/
theorem Projection.fixed_value (h : Projection A x v F u G) (hs : S ∈ M.carrier)
    (hv : ∀ i, ∀ᶠ y in germFilter f x, v y i = w i) (hw : ∀ i, w i ∈ S)
    (hg : Weight g d C) (he : ∀ᶠ y in germFilter f x, F y n = g)
    (z : ZFSet.{u} → Bool) : value (G n) (z ∘ u) = value g (z ∘ w) := by
  rw [← value_carry, ← value_carry, h.fixed hs hv hw hg he]

end TopologyByExample.Forcing.CaptureSmall.Walsh
