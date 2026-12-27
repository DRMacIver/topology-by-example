/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Action
public import TopologyByExample.Spaces.CWSeamBase

/-!
# Flat transports on finite double cylinders

The transport between the ends of each cylinder relates the two
restrictions to the common order. Conversely two flat labellings which
agree there extend over the double cylinder with identity transport
between the ends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.KanThurston

open FinitePoset

variable {X Y Z R G : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder Z]
  [PartialOrder R] [Group G] (f : R →o X) (g : R →o Y)

namespace Cylinder

/-- Inclusion of the left target. -/
def left : X →o DoubleCylinder f g := ⟨.left, fun _ _ h ↦ h⟩

/-- Inclusion of the right target. -/
def right : Y →o DoubleCylinder f g := ⟨.right, fun _ _ h ↦ h⟩

/-- Inclusion of the domain. -/
def mid : R →o DoubleCylinder f g := ⟨.mid, fun _ _ h ↦ h⟩

theorem left_le (x : R) : left f g (f x) ≤ mid f g x := le_refl (f x)

theorem right_le (x : R) : right f g (g x) ≤ mid f g x := le_refl (g x)

/-- A monotone map out of the cylinder is given by maps on the three
orders respecting the two sets of joining edges. -/
def desc (l : X →o Z) (r : Y →o Z) (m : R →o Z)
    (hl : ∀ x, l (f x) ≤ m x) (hr : ∀ x, r (g x) ≤ m x) :
    DoubleCylinder f g →o Z where
  toFun
    | .left x => l x
    | .right y => r y
    | .mid z => m z
  monotone' := by
    rintro (x | y | z) (u | v | w) h <;>
      first | exact h.elim | exact l.monotone h | exact r.monotone h | exact m.monotone h |
        exact (l.monotone h).trans (hl w) | exact (r.monotone h).trans (hr w)

end Cylinder

namespace Flat

open Cylinder

variable {f g} (L : Flat (DoubleCylinder f g) G)

/-- The two edge labels combined into the label of the passage from
the left end to the right end. -/
def across (x : R) : G := (L.step (right_le f g x))⁻¹ * L.step (left_le f g x)

theorem natural_left {x y : R} (h : x ≤ y) :
    L.step (left_le f g y) * L.step ((left f g).monotone (f.monotone h)) =
      L.step ((mid f g).monotone h) * L.step (left_le f g x) := by
  rw [← L.comp, ← L.comp]

theorem natural_right {x y : R} (h : x ≤ y) :
    L.step (right_le f g y) * L.step ((right f g).monotone (g.monotone h)) =
      L.step ((mid f g).monotone h) * L.step (right_le f g x) := by
  rw [← L.comp, ← L.comp]

theorem natural_across {x y : R} (h : x ≤ y) :
    L.across y * L.step ((left f g).monotone (f.monotone h)) =
      L.step ((right f g).monotone (g.monotone h)) * L.across x := by
  rw [across, across, mul_assoc, L.natural_left h, inv_mul_eq_iff_eq_mul, ← mul_assoc,
    L.natural_right h, mul_assoc, mul_inv_cancel_left]

variable (f g) (S : Flat X G) (T : Flat Y G)

/-- Compatibility of two labellings at the attaching maps. -/
def Agree : Prop :=
  ∀ ⦃x y : R⦄ (h : x ≤ y), S.step (f.monotone h) = T.step (g.monotone h)

/-- Transport along a single cylinder edge, calculated at its endpoint. -/
def glueStep : ∀ {x y : DoubleCylinder f g}, x ≤ y → G
  | .left _, .left _, h => S.step h
  | .right _, .right _, h => T.step h
  | .mid _, .mid _, h => S.step (f.monotone h)
  | .left _, .mid _, h => S.step h
  | .right _, .mid _, h => T.step h
  | .left _, .right _, h => h.elim
  | .right _, .left _, h => h.elim
  | .mid _, .left _, h => h.elim
  | .mid _, .right _, h => h.elim

/-- Two compatible labellings extend to a labelling with identity
transport across each fibre of the cylinder. -/
def glue (h : Agree f g S T) : Flat (DoubleCylinder f g) G where
  step := glueStep f g S T
  unit := by
    rintro (x | y | z)
    · exact S.unit x
    · exact T.unit y
    · exact S.unit (f z)
  comp := by
    rintro (x | y | z) (a | b | c) (u | v | w) p q <;>
      try first | exact p.elim | exact q.elim |
        exact S.comp p q | exact T.comp p q |
        exact S.comp p (f.monotone q) | exact S.comp (f.monotone p) (f.monotone q)
    change y ≤ g c at p
    change c ≤ w at q
    change T.step (p.trans (g.monotone q)) = S.step (f.monotone q) * T.step p
    rw [h q, T.comp p (g.monotone q)]

theorem glue_left (h : Agree f g S T) {x y : X} (p : x ≤ y) :
    (glue f g S T h).step ((left f g).monotone p) = S.step p := rfl

theorem glue_right (h : Agree f g S T) {x y : Y} (p : x ≤ y) :
    (glue f g S T h).step ((right f g).monotone p) = T.step p := rfl

theorem glue_across (h : Agree f g S T) (x : R) : (glue f g S T h).across x = 1 := by
  change (T.step (le_refl (g x)))⁻¹ * S.step (le_refl (f x)) = 1
  rw [S.unit, T.unit, inv_one, one_mul]

end Flat

end TopologyByExample.KanThurston
