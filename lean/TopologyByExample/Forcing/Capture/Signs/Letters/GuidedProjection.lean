/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ConeBasis
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelLaw
public import TopologyByExample.Forcing.Capture.Signs.Small.PolynomialProjection

/-!
# A polynomial projection at one guide

This local form of projection only needs the label table of the guide.
An output position is represented by a name for an input variable.
Equality of labels decides equality of those representatives along the guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter ForcingPoset CaptureIteration

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {U T T' Z k y E : ZFSet.{u}}

/-- Polynomial projection computed using the labels at one guide. -/
structure GuidedProjection (D : Filter Q.Generics) (T T' Z k : ZFSet.{u})
    (v : Q.Generics → ℕ ↪ ZFSet.{u}) (F : Q.Generics → ℕ → Series ℕ)
    (u : ℕ ↪ ZFSet.{u}) (G : ℕ → Series ℕ) where
  /-- Positions in the input basis. -/
  pos : Q.Generics → ℕ → ℕ
  /-- Every label is in the output pool. -/
  mem : ∀ i, u i ∈ T'
  /-- Representatives compute the output labels at this guide. -/
  reps : ∀ i, ∃ a : Q.ElementName T, (∀ᶠ x in D, a.eval x = v x (pos x i)) ∧
    ∃ E, a.Realizes E ∧ LabelAt Z k E (u i)
  /-- Each significant coefficient is represented eventually. -/
  tight : ∀ n, Tight D (imageVar pos) (fun x ↦ F x n)
  /-- Coefficients converge to the indicated output coefficients. -/
  projects : ∀ n, Projects D (imageVar pos) (fun x ↦ F x n) (G n)

namespace GuidedProjection

variable {v : Q.Generics → ℕ ↪ ZFSet.{u}} {F : Q.Generics → ℕ → Series ℕ}
  {u : ℕ ↪ ZFSet.{u}} {G : ℕ → Series ℕ} {D : Q.ConeBasis U.toSet}
  (h : GuidedProjection D.filter T T' Z k v F u G)

/-- A comparison with a labelled name stabilizes to the comparison
of the two actual output labels. -/
theorem compare_name (hd : D.Decides) (hl : LabelLaw Q T T' U Z k)
    (a : Q.ElementName T) (ha : a.Realizes E) (hy : y ∈ T')
    (he : LabelAt Z k E y) (i : ℕ) :
    ∀ᶠ x in D.filter, a.eval x = v x (h.pos x i) ↔ y = u i := by
  obtain ⟨b, hr, A, hb, hb'⟩ := h.reps i
  have hiff : y = u i ↔ ∀ᶠ x in D.filter, a.eval x = b.eval x :=
    hl.eq a b E A ha hb y hy he _ (h.mem i) hb'
  by_cases e : y = u i
  · filter_upwards [hr, hiff.mp e] with x h₁ h₂
    exact iff_of_true (h₂.trans h₁) e
  rcases hd (a.name.equal b.name) with h' | h'
  · exact (e (hiff.mpr (h'.mono fun x hx ↦ (Name.point_equal _ _ x.property).mp hx))).elim
  filter_upwards [hr, h'] with x h₁ h₂
  exact iff_of_false (fun h ↦ h₂ ((Name.point_equal _ _ x.property).mpr (h.trans h₁.symm))) e

end GuidedProjection

end TopologyByExample.Forcing.CaptureSmall.Walsh
