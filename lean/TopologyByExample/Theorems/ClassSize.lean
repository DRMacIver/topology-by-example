/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Recognising the second coordinate from inseparability class sizes

When the first factor is T₀, projection onto the second factor identifies
each inseparability class of the product with the corresponding class in
the second factor. A homeomorphism preserves the cardinality of this class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ClassSize

/-- Different inseparability classes have different cardinalities. -/
def Distinct (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ a b : Y, Nonempty (↥{z : Y | Inseparable z a} ≃ ↥{z : Y | Inseparable z b}) →
    Inseparable a b

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T0Space X]

private def project (p : X × Y) :
    ↥{z : X × Y | Inseparable z p} ≃ ↥{z : Y | Inseparable z p.2} where
  toFun z := ⟨z.val.2, (inseparable_prod.mp z.property).2⟩
  invFun y := ⟨(p.1, y.val), inseparable_prod.mpr ⟨Inseparable.rfl, y.property⟩⟩
  left_inv z := Subtype.ext (Prod.ext
    (inseparable_iff_eq.mp (inseparable_prod.mp z.property).1).symm rfl)
  right_inv _ := rfl

/-- A homeomorphism preserves the second coordinate up to inseparability
when class cardinalities distinguish points up to inseparability. -/
theorem snd (h : Distinct Y) (e : X × Y ≃ₜ X × Y) (p : X × Y) :
    Inseparable (e p).2 p.2 := by
  let d : ↥{z : X × Y | Inseparable z p} ≃ ↥{z : X × Y | Inseparable z (e p)} :=
    e.toEquiv.subtypeEquiv fun _ ↦ e.isInducing.inseparable_iff.symm
  exact h _ _ ⟨(project (e p)).symm.trans (d.symm.trans (project p))⟩

end TopologyByExample.ClassSize
