/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Adjoin

/-!
# Extending a retraction over the added band

Over a lower set containing p, the attachment lands in the old ambient
subset. Its retraction fixes the attaching image, and so extends by
the identity on the added product and the middle of the cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.KanThurston.Diagram

open Set Cylinder

variable {P : Type} [PartialOrder P] {T : Diagram P} {A L : Set P} {p : P} (D : Seed)

theorem Valid.retract_include (h : T.Valid L) (hA : IsLowerSet A) (hp : p ∈ A) :
    (T.adjoin p D).Retracts A := by
  obtain ⟨r, hr⟩ := h.retracts hA
  let f := T.u.comp (T.source p)
  have he (x : T.part (Iio p)) : (r (f x)).val = f x :=
    hr _ (T.restricts hA x (hA (mem_Iio.mp x.property).le hp))
  let l : T.W →o T.sector p D A := ⟨fun w ↦ ⟨.left (r w).val, (r w).property⟩,
    fun _ _ h ↦ r.monotone h⟩
  let b : T.part (Iio p) × D.H →o T.sector p D A := ⟨fun y ↦ ⟨.right y, hp⟩, fun _ _ h ↦ h⟩
  let m : T.part (Iio p) →o T.sector p D A := ⟨fun z ↦ ⟨.mid z, hp⟩, fun _ _ h ↦ h⟩
  refine ⟨desc f (slice _ D.loop.b) l b m (fun x ↦ (he x).le)
    (fun x ↦ le_refl (slice _ D.loop.b x)), ?_⟩
  rintro (w | y | z) hw
  · exact congrArg FinitePoset.DoubleCylinder.left (hr w hw)
  · rfl
  · rfl

end TopologyByExample.KanThurston.Diagram
