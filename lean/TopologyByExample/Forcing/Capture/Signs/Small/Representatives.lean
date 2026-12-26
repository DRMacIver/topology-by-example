/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Principal
public import TopologyByExample.Forcing.Capture.Signs.Small.Images
public import TopologyByExample.Forcing.Capture.Signs.Small.Canonical

/-!
# Representatives for a projected list of variables

Record the input name supplying each output label and its position in
the input list. Equality of labels decides a comparison of positions.
This gives both separation within one list and agreement of polynomial
projections obtained from different lists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}

/-- Each output variable is the label of an input name read from a position
in the current input list. -/
structure Representatives (A : GermMap f S T) (x : P.Generics)
    (v : Q.Generics → ℕ ↪ ZFSet.{u}) (σ : Q.Generics → ℕ → ℕ) (u : ℕ ↪ ZFSet.{u}) where
  /-- A variable name for each output position. -/
  var : ℕ → Q.ElementName S
  /-- The indicated input position gives the name's value. -/
  read : ∀ i, ∀ᶠ y in germFilter f x, (var i).eval y = v y (σ y i)
  /-- Projection of the name gives the indicated output label. -/
  label : ∀ i, (A.label (var i)).eval x = u i

namespace Representatives

variable {A : GermMap f S T} {x : P.Generics} {v : Q.Generics → ℕ ↪ ZFSet.{u}}
  {σ τ : Q.Generics → ℕ → ℕ} {u w : ℕ ↪ ZFSet.{u}}
  (h : Representatives A x v σ u)

include h

/-- Compare an arbitrary name with one represented position. -/
theorem compare_name (a : Q.ElementName S) {r : Q.Generics → ℕ}
    (hr : ∀ᶠ y in germFilter f x, a.eval y = v y (r y)) (i : ℕ) :
    ∀ᶠ y in germFilter f x, r y = σ y i ↔ (A.label a).eval x = u i := by
  filter_upwards [hr, h.read i, A.compare a (h.var i) x] with y hy hi he
  rw [hy, hi, h.label, (v y).injective.eq_iff] at he
  exact he

/-- A comparison between two choices of representatives. -/
theorem compare (k : Representatives A x v τ w) (i j : ℕ) :
    ∀ᶠ y in germFilter f x, σ y i = τ y j ↔ u i = w j := by
  have hh := k.compare_name (r := fun y ↦ σ y i) (h.var i) (h.read i) j
  rwa [h.label] at hh

/-- Distinct labels have distinct input positions eventually. -/
theorem distinct : Distinct (germFilter f x) σ :=
  fun i j hn ↦ (h.compare h i j).mono fun _ he e ↦ hn (u.injective (he.mp e))

/-- A comparison of the finite sets of labels in two monomials. -/
theorem compare_monomial (k : Representatives A x v τ w) (m n : Finset ℕ) :
    ∀ᶠ y in germFilter f x, imageVar σ y m = imageVar τ y n ↔ m.map u = n.map w :=
  eventually_image_eq fun i _ j _ ↦ h.compare k i j

/-- Each coefficient has a canonical value on its actual finite set of labels. -/
theorem canonical (k : Representatives A x v τ w)
    {F : Q.Generics → Series ℕ} {G H : Series ℕ}
    (hg : Projects (germFilter f x) (imageVar σ) F G)
    (hh : Projects (germFilter f x) (imageVar τ) F H)
    (hs : Tight (germFilter f x) (imageVar σ) F) (ht : Tight (germFilter f x) (imageVar τ) F) :
    carry u G = carry w H :=
  hg.canonical hh hs ht (h.compare_monomial k)

end Representatives

end TopologyByExample.Forcing.CaptureSmall.Walsh
