/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Envelope

/-!
# A system of aspherical replacements on lower sets

A map q to the given order prescribes each replacement by inverse image.
One further order W contains the ambient orders attached to the lower
sets. The comparison maps to them are restrictions of a single order map.
We retain a retraction onto each ambient order, so that its map to any
larger one admits extensions of actions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open Set

/-- The replacement map and its system of ambient orders. -/
structure Diagram (P : Type) [PartialOrder P] where
  /-- The finite replacement. -/
  X : Type
  [ordX : PartialOrder X]
  [topX : TopologicalSpace X]
  [upperX : Topology.IsUpperSet X]
  [finX : Finite X]
  /-- The finite ambient order. -/
  W : Type
  [ordW : PartialOrder W]
  [topW : TopologicalSpace W]
  [upperW : Topology.IsUpperSet W]
  [finW : Finite W]
  /-- The map prescribing all the restrictions of X. -/
  q : X →o P
  /-- The ambient orders attached to subsets of P. -/
  ambient : Set P → Set W
  /-- Larger subsets give larger ambient orders. -/
  mono : Monotone ambient
  /-- The comparison map to the ambient order. -/
  u : X →o W
  /-- The comparison map restricts over every lower set. -/
  restricts : ∀ {A : Set P}, IsLowerSet A → ∀ x, q x ∈ A → u x ∈ ambient A

attribute [instance] Diagram.ordX Diagram.topX Diagram.upperX Diagram.finX
  Diagram.ordW Diagram.topW Diagram.upperW Diagram.finW

variable {P : Type} [PartialOrder P] {A B L : Set P}

namespace Diagram

variable (T : Diagram P)

/-- The part lying over A. -/
abbrev part (A : Set P) : Set T.X := T.q ⁻¹' A

/-- The comparison on a lower set. -/
def link (hA : IsLowerSet A) : T.part A →o T.ambient A :=
  ⟨fun x ↦ ⟨T.u x, T.restricts hA x x.property⟩, fun _ _ h ↦ T.u.monotone h⟩

/-- Inclusion on the replacement side. -/
def incl (h : A ⊆ B) : T.part A →o T.part B :=
  ⟨fun x ↦ ⟨x, h x.property⟩, fun _ _ h ↦ h⟩

/-- Inclusion on the ambient side. -/
def embed (h : A ⊆ B) : T.ambient A →o T.ambient B :=
  ⟨fun x ↦ ⟨x, T.mono h x.property⟩, fun _ _ h ↦ h⟩

/-- A monotone retraction onto the ambient order for A. -/
def Retracts (A : Set P) : Prop :=
  ∃ r : T.W →o T.ambient A, ∀ w ∈ T.ambient A, (r w).val = w

/-- Conditions maintained after adjoining the elements of L. -/
structure Valid (L : Set P) : Prop where
  /-- Only the already processed elements occur. -/
  support : ∀ x, T.q x ∈ L
  /-- Every lower set has an aspherical replacement and an acyclic envelope. -/
  envelope : ∀ {A : Set P} (hA : IsLowerSet A), Envelope (T.link hA)
  /-- Every such ambient order is a retract of W. -/
  retracts : ∀ {A : Set P}, IsLowerSet A → T.Retracts A
  /-- Principal lower sets ending in L have acyclic replacements. -/
  principal : ∀ p ∈ L, AcyclicSpace (T.part (Iic p))

variable {T}

theorem Retracts.actions (hA : T.Retracts A) (h : A ⊆ B) : Extends (T.embed h) := by
  obtain ⟨r, hr⟩ := hA
  exact Extends.of_leftInverse ⟨fun w ↦ r w, fun _ _ hw ↦ r.monotone hw⟩
    (fun w ↦ Subtype.ext (hr w w.property))

theorem Valid.aspherical (h : T.Valid L) : AsphericalSpace T.X := by
  have := (h.envelope isLowerSet_univ).domain
  let e : T.part univ ≃ₜ T.X := Homeomorph.Set.univ _
  exact asphericalSpace_of_homeomorph e

end Diagram

/-- An order isomorphism from a surjection which preserves and reflects order. -/
def isoOfSurjective {X Y : Type} [PartialOrder X] [PartialOrder Y] (f : X → Y)
    (h : ∀ x y, f x ≤ f y ↔ x ≤ y) (s : Function.Surjective f) : X ≃o Y where
  toEquiv := Equiv.ofBijective f ⟨fun x y e ↦ le_antisymm ((h x y).mp e.le)
    ((h y x).mp e.ge), s⟩
  map_rel_iff' := h _ _

end TopologyByExample.KanThurston
