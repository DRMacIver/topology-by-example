/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.Images
public import TopologyByExample.Forcing.Capture.Signs.Projections.Representatives

/-!
# Comparing representatives through an intermediate forcing

Consider a direct representative and a representative of the second
projection. Compare their names at the intermediate cut. This decides
the comparison of their positions in the original input list, and the
answer agrees with equality of the two final labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh.Representatives

open Filter ForcingPoset

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {S T U : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion}
  {A : GermMap f T U} {B : GermMap g S T} {x : P.Generics}
  {v : R.Generics → ℕ ↪ ZFSet.{u}} {w : Q.Generics → ℕ ↪ ZFSet.{u}}
  {σ : R.Generics → ℕ → ℕ} {τ : Q.Generics → R.Generics → ℕ → ℕ}
  {ξ : Q.Generics → ℕ → ℕ} {a b : ℕ ↪ ZFSet.{u}}
  (h : Representatives (A.comp B) x v σ a)
  (hi : ∀ᶠ y in germFilter f x, Nonempty (Representatives B y v (τ y) (w y)))

include h

private theorem read_comp (i : ℕ) :
    ∀ᶠ y in germFilter f x, ∀ᶠ z in germFilter g y, (h.var i).eval z = v z (σ z i) :=
  eventually_comp (b := x.property.point.comp f) (f := g)
    (R := fun z ↦ (h.var i).eval z = v z (σ z i)) (h.read i)

include hi

/-- At each intermediate point comparisons with all representatives are
decided, once we can read the finitely many direct variables there. -/
theorem inner_decides (m : Finset ℕ) : ∀ᶠ y in germFilter f x, ∀ l,
    (∀ᶠ z in germFilter g y, imageVar σ z m = imageVar (τ y) z l) ∨
      ∀ᶠ z in germFilter g y, imageVar σ z m ≠ imageVar (τ y) z l := by
  have hh := m.finite_toSet.eventually_all.mpr fun i _ ↦ h.read_comp i
  filter_upwards [hi, hh] with y hy he
  obtain ⟨k⟩ := hy
  intro l
  exact decide_image (a := fun i ↦ (B.label (h.var i)).eval y) (b := w y)
    fun i hm j _ ↦ k.compare_name (r := fun z ↦ σ z i) (h.var i) (he i hm) j

variable (k : Representatives A x w ξ b)
include k

/-- A direct input position and a position chosen over two projections
agree eventually precisely when their output labels are equal. -/
theorem compare_comp (i j : ℕ) :
    ∀ᶠ y in germFilter f x, ∀ᶠ z in germFilter g y,
      σ z i = τ y z (ξ y j) ↔ a i = b j := by
  filter_upwards [hi, h.read_comp i, k.read j, A.compare (B.label (h.var i)) (k.var j) x]
    with y hy he hj hh
  obtain ⟨l⟩ := hy
  have eq : (A.label (B.label (h.var i))).eval x = a i := h.label i
  rw [eq, k.label, hj] at hh
  exact (l.compare_name (r := fun z ↦ σ z i) (h.var i) he (ξ y j)).mono fun _ h ↦ h.trans hh

/-- The same comparison for a whole monomial. -/
theorem monomial_comp (m n : Finset ℕ) :
    ∀ᶠ y in germFilter f x, ∀ᶠ z in germFilter g y,
      imageVar σ z m = imageVar (τ y) z (imageVar ξ y n) ↔ m.map a = n.map b := by
  have hh := m.finite_toSet.eventually_all.mpr fun i _ ↦
    n.finite_toSet.eventually_all.mpr fun j _ ↦ h.compare_comp hi k i j
  filter_upwards [hh] with y hy
  simpa only [imageVar, Finset.image_image, Function.comp_def] using
    eventually_image_eq (σ := σ) (τ := fun z j ↦ τ y z (ξ y j)) hy

end TopologyByExample.Forcing.CaptureSmall.Walsh.Representatives
