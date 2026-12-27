/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Bridge
public import TopologyByExample.Spaces.KanThurston.Join

/-!
# The order maps of an aspherical attachment

Thicken the common domain R by a parameter order J and attach the ends
by the two maps of a span. If the two target orders map into W agreeing
on R, a loop in H gives an order map to W with a copy of R × H attached.
This map follows the loop on the thickening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset Cylinder

variable {X Y W R H J K : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder R]
    [PartialOrder W] [PartialOrder H] [PartialOrder J]
    (f : R →o X) (g : R →o Y)

/-- Attach the product by the specified section. -/
abbrev Band (l : J) := DoubleCylinder f (slice R l)

namespace Band

variable (l r : J)

/-- Forget the parameter in the band. -/
def collapse : Band f l →o X :=
  desc f (slice R l) OrderHom.id (f.comp OrderHom.fst) f (fun _ ↦ le_rfl) (fun _ ↦ le_rfl)

/-- The section for a second attachment. -/
abbrev tip : R →o Band f l := (right f (slice R l)).comp (slice R r)

/-- Project the band onto its parameter order. -/
def project : Band f l →o J :=
  desc f (slice R l) (OrderHom.const X l) OrderHom.snd (OrderHom.const R l)
    (fun _ ↦ le_rfl) (fun _ ↦ le_rfl)

end Band

/-- Insert the parameter order between the two targets of a span. -/
abbrev Passage (l r : J) := DoubleCylinder (Band.tip f l r) g

namespace RisingLoop

variable (E : RisingLoop J H K) (u : X →o W) (v : Y →o W)

/-- Follow the loop on the product and use u on the first target. -/
def first : Band f E.l →o Band (u.comp f) E.b :=
  desc f (slice R E.l)
    ((left (u.comp f) (slice R E.b)).comp u)
    ((right (u.comp f) (slice R E.b)).comp E.traverse)
    (mid (u.comp f) (slice R E.b)) (fun _ ↦ le_rfl) fun x ↦ by
      change (x, E.path E.l) ≤ (x, E.b)
      rw [E.start]

/-- Map the two targets to the same end of the band, traversing the loop
as the parameter runs from l to r. -/
def wind (e : ∀ x, v (g x) = u (f x)) :
    Passage f g E.l E.r →o Band (u.comp f) E.b :=
  desc (Band.tip f E.l E.r) g (E.first f u)
    ((left (u.comp f) (slice R E.b)).comp v)
    (mid (u.comp f) (slice R E.b)) (fun x ↦ by
      change (x, E.path E.r) ≤ (x, E.b)
      rw [E.finish]) (fun x ↦ (e x).le)

end RisingLoop

end TopologyByExample.KanThurston
