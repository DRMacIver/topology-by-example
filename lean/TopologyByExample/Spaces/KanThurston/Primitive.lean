/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Action

/-!
# Primitives on a family of intervals

When every labelling on an order J admits a unique normalised primitive,
the labellings on a product R × J are identified by transport with their
restrictions at a chosen point of J.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

variable {X R J G : Type} [PartialOrder X] [PartialOrder R] [PartialOrder J] [Group G]

/-- A normalised primitive for a flat group labelling. -/
def Flat.Primitive (L : Flat X G) (l : X) (u : X → G) : Prop :=
  u l = 1 ∧ ∀ ⦃x y : X⦄ (h : x ≤ y), u y = L.step h * u x

/-- Existence and uniqueness of normalised primitives. -/
def Splits (J : Type) [PartialOrder J] : Prop :=
  ∀ (G : Type) [Group G] (L : Flat J G) (l : J), ∃! u, L.Primitive l u

/-- A section of the first projection. -/
abbrev slice (R : Type) [PartialOrder R] (j : J) : R →o R × J :=
  ⟨fun x ↦ (x, j), fun _ _ h ↦ ⟨h, le_rfl⟩⟩

/-- A section of the second projection. -/
abbrev fibre (J : Type) [PartialOrder J] (x : R) : J →o R × J :=
  ⟨fun t ↦ (x, t), fun _ _ h ↦ ⟨le_rfl, h⟩⟩

namespace Flat

variable (L : Flat (R × J) G) (hJ : Splits J) (l : J)

/-- Transport from the chosen section to each point in a product. -/
def along (hJ : Splits J) (l : J) (x : R) : J → G :=
  (hJ G (L.pull (fibre J x)) l).exists.choose

theorem along_left (x : R) : L.along hJ l x l = 1 :=
  (hJ G (L.pull (fibre J x)) l).exists.choose_spec.1

theorem along_step (x : R) {i j : J} (h : i ≤ j) :
    L.along hJ l x j = L.step ((fibre J x).monotone h) * L.along hJ l x i :=
  (hJ G (L.pull (fibre J x)) l).exists.choose_spec.2 h

theorem rect {x y : R} {i j : J} (h : x ≤ y) (k : i ≤ j) :
    L.step ((slice R j).monotone h) * L.step ((fibre J x).monotone k) =
      L.step ((fibre J y).monotone k) * L.step ((slice R i).monotone h) := by
  rw [← L.comp, ← L.comp]

theorem along_natural {x y : R} (h : x ≤ y) (i : J) :
    L.along hJ l y i * L.step ((slice R l).monotone h) =
      L.step ((slice R i).monotone h) * L.along hJ l x i := by
  let v (j : J) := L.step ((slice R j).monotone h) * L.along hJ l x j *
    (L.step ((slice R l).monotone h))⁻¹
  have hv : (L.pull (fibre J y)).Primitive l v := by
    constructor
    · simp only [v, along_left, mul_one, mul_inv_cancel]
    · intro j k hjk
      change v k = L.step ((fibre J y).monotone hjk) * v j
      unfold v
      rw [L.along_step hJ l x hjk, ← mul_assoc, L.rect h hjk]
      simp only [mul_assoc]
  have he : v = L.along hJ l y :=
    (hJ G (L.pull (fibre J y)) l).unique hv (hJ G _ l).exists.choose_spec
  rw [← he]
  exact inv_mul_cancel_right _ _

/-- Transport along any edge in the product can be calculated at the
chosen section and transported back. -/
theorem along_prod {x y : R} {i j : J} (h : (x, i) ≤ (y, j)) :
    L.along hJ l y j * L.step ((slice R l).monotone h.1) =
      L.step h * L.along hJ l x i := by
  rw [L.along_natural hJ l h.1 j, L.along_step hJ l x h.2, ← mul_assoc, ← L.comp]

end Flat

end TopologyByExample.KanThurston
