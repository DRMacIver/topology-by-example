/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Cylinder

/-!
# Equivariance on a double cylinder

Two maps of actions, one at either end, extend across a double cylinder
if the transport between the ends preserves them. The middle value can
then be taken from either end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.KanThurston

open Equiv FinitePoset Cylinder

variable {X Y R G A : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder R] [Group G]

namespace Flat

/-- Equivariance on a single comparable pair. -/
def Fits (L : Flat X G) (T : Flat X (Perm A)) (d : X → A → G)
    {x y : X} (h : x ≤ y) : Prop :=
  ∀ s, d y (T.step h s) = L.step h * d x s

variable {L : Flat X G} {T : Flat X (Perm A)} {d : X → A → G} {x y z : X}

theorem Fits.trans {h : x ≤ y} {k : y ≤ z} (a : L.Fits T d h) (b : L.Fits T d k) :
    L.Fits T d (h.trans k) := by
  intro s
  rw [T.comp h k, L.comp h k, Perm.mul_apply, b, a, mul_assoc]

theorem Fits.cancel {h : x ≤ y} (k : y ≤ z) (a : L.Fits T d h)
    (b : L.Fits T d (h.trans k)) : L.Fits T d k := by
  intro s
  obtain ⟨s, rfl⟩ := (T.step h).surjective s
  rw [← Perm.mul_apply, ← T.comp h k, b, a, L.comp h k, mul_assoc]

variable {f : R →o X} {g : R →o Y}
  (S : Flat (DoubleCylinder f g) G) (U : Flat (DoubleCylinder f g) (Perm A))
  (l : X → A → G) (r : Y → A → G)

/-- Recover the values on the overlap by transport from the left. -/
def fill : DoubleCylinder f g → A → G
  | .left x => l x
  | .right y => r y
  | .mid z => fun s ↦ S.step (left_le f g z) * l (f z) ((U.step (left_le f g z))⁻¹ s)

theorem fill_left (z : R) : S.Fits U (S.fill U l r) (left_le f g z) := by
  intro s
  change S.step (left_le f g z) * l (f z)
    ((U.step (left_le f g z))⁻¹ (U.step (left_le f g z) s)) = _
  rw [← Perm.mul_apply, inv_mul_cancel]
  rfl

theorem fill_right (z : R)
    (he : ∀ s, r (g z) (U.across z s) = S.across z * l (f z) s) :
    S.Fits U (S.fill U l r) (right_le f g z) := by
  intro s
  obtain ⟨s, rfl⟩ := (U.across z).surjective s
  change S.fill U l r _ _ = S.step (right_le f g z) * r (g z) (U.across z s)
  have e : U.step (right_le f g z) * U.across z = U.step (left_le f g z) := by
    rw [across, mul_inv_cancel_left]
  rw [he, ← Perm.mul_apply, e, S.fill_left U l r z s, ← mul_assoc, across, mul_inv_cancel_left]
  rfl

/-- The cylinder criterion for equivariance. -/
theorem fill_fits
    (hl : ∀ ⦃x y : X⦄ (h : x ≤ y) s,
      l y (U.step ((left f g).monotone h) s) = S.step ((left f g).monotone h) * l x s)
    (hr : ∀ ⦃x y : Y⦄ (h : x ≤ y) s,
      r y (U.step ((right f g).monotone h) s) = S.step ((right f g).monotone h) * r x s)
    (he : ∀ z s, r (g z) (U.across z s) = S.across z * l (f z) s)
    {x y : DoubleCylinder f g} (h : x ≤ y) : S.Fits U (S.fill U l r) h := by
  have h₁ {x y : X} (h : x ≤ y) :
      S.Fits U (S.fill U l r) ((left f g).monotone h) := hl h
  have h₂ {x y : Y} (h : x ≤ y) :
      S.Fits U (S.fill U l r) ((right f g).monotone h) := hr h
  rcases x with x | x | x <;> rcases y with y | y | y <;> try exact h.elim
  · exact h₁ h
  · exact (h₁ h).trans (S.fill_left U l r y)
  · exact h₂ h
  · exact (h₂ h).trans (S.fill_right U l r y (he y))
  · exact (S.fill_left U l r x).cancel h ((h₁ (f.monotone h)).trans (S.fill_left U l r y))

end Flat

end TopologyByExample.KanThurston
