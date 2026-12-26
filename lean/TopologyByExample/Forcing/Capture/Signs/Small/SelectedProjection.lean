/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.PolynomialProjection
public import TopologyByExample.Forcing.Capture.Signs.Small.Selecting
public import TopologyByExample.Forcing.Capture.Signs.Small.ProjectScalar

/-!
# Existence of a simultaneous polynomial projection

In a bounded sequence use the names for the variables of large
coefficients at every positive threshold. These suffice for tightness.
Once the output labels are distinct, read the coefficients along the
corresponding representatives by rational cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {v : Q.Generics → ℕ ↪ ZFSet.{u}} {F : Q.Generics → ℕ → Series ℕ}
  {d : ℕ} {C L : ℝ}

/-- The required readings of a polynomial sequence. These involve just names
for individual selected variables and Boolean values of rational comparisons. -/
structure Readings (S : ZFSet.{u}) (v : Q.Generics → ℕ ↪ ZFSet.{u})
    (F : Q.Generics → ℕ → Series ℕ) : Prop where
  /-- The list includes the original positions and the variables of heavy monomials. -/
  names : ∀ i, ∃ a : Q.ElementName S, ∀ y, a.eval y = v y (selectVar id (F y) i)
  /-- Read a coefficient through any finite set of selected positions. -/
  cuts : ∀ (n : ℕ) (s : Finset ℕ), HasCuts fun y ↦ F y n (s.image (selectVar id (F y)))

namespace Readings

variable (h : Readings S v F) (A : GermMap f S T) (x : P.Generics)
include h

/-- Every simultaneous reading has a projection on actual variable labels. -/
theorem exists_projection (hw : ∀ n, ∀ᶠ y in germFilter f x, Weight (F y n) d C) :
    ∃ u G, Nonempty (Projection A x v F u G) := by
  let w y := selectVar id (F y)
  choose a ha using h.names
  obtain ⟨u, r, ⟨hr⟩, hc⟩ := Representatives.select (v := v) (w := w) A x a
    (fun i ↦ .of_forall (ha i)) (fun i ↦ ⟨Nat.pair 0 i, .of_forall fun _ ↦ selectVar_basic ..⟩)
  let σ y := w y ∘ r
  let G n := project (germFilter f x) (imageVar σ) (fun y ↦ F y n)
  refine ⟨u, G, ⟨⟨σ, hr, fun n ↦ hc.tight (F := F) (u := fun _ ↦ id) (hw n), ?_⟩⟩⟩
  intro n m
  have he : HasCuts fun y ↦ F y n (imageVar σ y m) := by
    simpa only [Finset.image_image, σ, w, imageVar] using h.cuts n (m.image r)
  exact he.tendsto (f := f) x ((hw n).mono fun _ h ↦ h.abs_le _)

/-- With a column bound the projected sequence remains a probe, with all
three bounds unchanged. -/
theorem exists_probe (hw : ∀ n, ∀ᶠ y in germFilter f x, Weight (F y n) d C)
    (hl : ∀ s : Finset ℕ, ∀ᶠ y in germFilter f x, ∀ m, ∑ n ∈ s, |F y n m| ≤ L) :
    ∃ (u : ℕ ↪ ZFSet.{u}) (p : Probe ℕ), Nonempty (Projection A x v F u p.tests) ∧
      p.degree = d ∧ p.cost = C ∧ p.budget = L := by
  obtain ⟨u, G, ⟨k⟩⟩ := h.exists_projection A x hw
  obtain ⟨p, he, hb⟩ := k.transfer hw hl
  exact ⟨u, p, he.symm ▸ (show Nonempty (Projection A x v F u G) from ⟨k⟩), hb⟩

end Readings

end TopologyByExample.Forcing.CaptureSmall.Walsh
