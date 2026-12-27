/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Primitive
public import TopologyByExample.Spaces.KanThurston.Join
public import TopologyByExample.Spaces.KanThurston.Passage

/-!
# Collapsing a band with simply connected parameter order

A regular action on the original target determines the action over
the band by transport from the attaching section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset Cylinder

variable {X R J : Type} [PartialOrder X] [PartialOrder R] [PartialOrder J]

/-- A product projection admits extensions when the second factor admits
normalised primitives for all flat labellings. -/
theorem extends_fst (R : Type) [PartialOrder R] (hJ : Splits J) (l : J) :
    Extends (OrderHom.fst : R × J →o R) := by
  intro G _ L
  let T := (L.pull (slice R l)).map (MulAction.toPermHom G G)
  refine ⟨G, ⟨1⟩, T, fun x s ↦ L.along hJ l x.1 x.2 * s, ?_⟩
  rintro ⟨x, i⟩ ⟨y, j⟩ h s
  change L.along hJ l y j * (L.step ((slice R l).monotone h.1) * s) = _
  rw [← mul_assoc, L.along_prod hJ l h, mul_assoc]

/-- The collapse of a band admits extensions under the same hypothesis. -/
theorem Band.collapse_extends (f : R →o X) (hJ : Splits J) (l : J) :
    Extends (collapse f l) := by
  intro G _ S
  let g := slice R l
  let C := S.pull (right f g)
  let T := (S.pull (left f g)).map (MulAction.toPermHom G G)
  let U := T.pull (collapse f l)
  let r (x : R × J) (s : G) := C.along hJ l x.1 x.2 * (S.across x.1 * s)
  refine ⟨G, ⟨1⟩, T, S.fill U (fun _ ↦ id) r, fun _ _ h ↦
    S.fill_fits U _ r (fun _ _ _ _ ↦ rfl) ?_ ?_ h⟩
  · rintro ⟨x, i⟩ ⟨y, j⟩ h s
    change C.along hJ l y j * (S.across y *
      (S.step ((left f g).monotone (f.monotone h.1)) * s)) =
        C.step h * (C.along hJ l x i * (S.across x * s))
    rw [← mul_assoc (S.across y), S.natural_across h.1, mul_assoc]
    change C.along hJ l y j * (C.step ((slice R l).monotone h.1) * _) = _
    rw [← mul_assoc, C.along_prod hJ l h, mul_assoc]
  · intro x s
    have he : U.across x = 1 := by
      change (T.step (le_refl (f x)))⁻¹ * T.step (le_refl (f x)) = 1
      exact inv_mul_cancel _
    rw [he, Equiv.Perm.one_apply]
    change C.along hJ l x l * (S.across x * s) = _
    rw [C.along_left, one_mul]
    rfl

end TopologyByExample.KanThurston
