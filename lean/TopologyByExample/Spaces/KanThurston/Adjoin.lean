/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Data
public import TopologyByExample.Spaces.KanThurston.Diagram

/-!
# Adjoining one element to a replacement diagram

Use the replacement and the acyclic envelope of the strict predecessors
as the domain and the second end of the passage. All of the new points
project to the new element. Likewise the new part of the ambient order
enters precisely the ambient subsets indexed by sets containing that element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston.Diagram

open Set Cylinder

variable {P : Type} [PartialOrder P] (T : Diagram P) (p : P) (D : Seed)

/-- Inclusion of the replacement over the strict predecessors into X. -/
def source : T.part (Iio p) →o T.X := ⟨Subtype.val, fun _ _ h ↦ h⟩

/-- The comparison over the strict predecessors of p. -/
abbrev destination : T.part (Iio p) →o T.ambient (Iio p) := T.link (IsLowerSet.Iio p)

/-- Inclusion of the corresponding ambient order into W. -/
def includeAmbient : T.ambient (Iio p) →o T.W := ⟨Subtype.val, fun _ _ h ↦ h⟩

/-- The new replacement order. -/
abbrev extension := Passage (T.source p) (T.destination p) D.loop.l D.loop.r

/-- The new ambient order. -/
abbrev enlargement := Band (T.u.comp (T.source p)) D.loop.b

/-- The projection to P, extended constantly outside X. -/
def project : T.extension p D →o P :=
  let f := T.source p
  let c := OrderHom.const ↥(T.part (Iio p)) p
  let l := desc f (slice _ D.loop.l) T.q (OrderHom.const _ p) c
    (fun x ↦ (mem_Iio.mp x.property).le) (fun _ ↦ le_rfl)
  desc (Band.tip f D.loop.l D.loop.r) (T.destination p) l (OrderHom.const _ p) c
    (fun _ ↦ le_rfl) (fun _ ↦ le_rfl)

/-- The enlarged ambient subset over A. -/
def sector (A : Set P) : Set (T.enlargement p D) := {z | match z with
  | .left w => w ∈ T.ambient A
  | _ => p ∈ A}

/-- Extend the replacement to p. -/
def adjoin : Diagram P where
  X := T.extension p D
  W := T.enlargement p D
  q := T.project p D
  ambient := T.sector p D
  mono := by
    intro A B h
    rintro (w | y | z) hw
    · exact T.mono h hw
    · exact h hw
    · exact h hw
  u := D.loop.wind (T.source p) (T.destination p) T.u (T.includeAmbient p) (fun _ ↦ rfl)
  restricts := by
    intro A hA
    rintro ((x | y | z) | w | z) hx
    · exact T.restricts hA x hx
    · exact hx
    · exact hx
    · exact T.mono (show Iio p ⊆ A from fun _ h ↦ hA (mem_Iio.mp h).le hx) w.property
    · exact hx

theorem adjoin_support {L : Set P} (h : T.Valid L) :
    ∀ x, (T.adjoin p D).q x ∈ insert p L := by
  rintro ((x | y | z) | w | z)
  · exact mem_insert_of_mem p (h.support x)
  all_goals exact mem_insert p L

end TopologyByExample.KanThurston.Diagram
