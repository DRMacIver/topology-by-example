/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Positive
public import TopologyByExample.Forcing.Capture.Frame.Events.Induction

/-!
# Transport of Borel events along patterns

A condition can be matched by a pattern. Matches persist under
strengthening the pattern, and two conditions matching the same
pattern are compatible. Projecting a Borel event along these matches
is assumed to give a Borel event in the pattern forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- An assignment of patterns with the Borel projection property. -/
structure Projection (P Q : ForcingPoset M.carrier) (X : ZFSet.{u})
    (D : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The set of vertices belongs to the common ground model. -/
  mem : X ∈ M.carrier
  /-- The forcing has the countable chain condition. -/
  pccc : HasCCC M.carrier P
  /-- The pattern forcing has the countable chain condition. -/
  qccc : HasCCC M.carrier Q
  /-- The matching relation is definable. -/
  definable : Definable2 M.carrier D
  /-- Every condition has a matching pattern. -/
  match_exists : ∀ p ∈ P.P, ∃ q ∈ Q.P, D p q
  /-- Stronger patterns still match. -/
  down : ∀ ⦃p q r⦄, p ∈ P.P → Q.Le r q → D p q → D p r
  /-- Any two conditions matching the same pattern are compatible. -/
  compat : ∀ ⦃p r q⦄, p ∈ P.P → r ∈ P.P → q ∈ Q.P → D p q → D r q → P.Compat p r
  /-- The pattern extension adds no countable subsets of ground sets. -/
  fixed : ∀ G, ∀ hG : IsGeneric Q G, FixedCounts M.carrier (M.extend _ hG).carrier
  /-- Projection of Borel events preserves Borel measurability in every finite power. -/
  project : ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel P X m E → ∃ F, Borel Q X m F ∧
    ∀ G, IsGeneric Q G → ∀ t ∈ tuples M.carrier X m, Happens F G t ↔
      ∃ p ∈ P.P, CaptureEvents.Forces P E p t ∧ ∃ q ∈ G, D p q

namespace Projection

variable (h : Projection P Q X D)
include h

/-- Matching two patterns in the same filter already suffices for compatibility. -/
theorem compatible (hG : IsFilter Q G) (hp : p ∈ P.P) (hr : r ∈ P.P)
    (h₁ : ∃ q ∈ G, D p q) (h₂ : ∃ q ∈ G, D r q) : P.Compat p r := by
  obtain ⟨q, hq, h₁⟩ := h₁
  obtain ⟨s, hs, h₂⟩ := h₂
  obtain ⟨a, ha, ha₁, ha₂⟩ := hG.directed hq hs
  exact h.compat hp hr (hG.subset ha) (h.down hp ha₁ h₁) (h.down hr ha₂ h₂)

/-- Every interpretation of a Borel pattern event is an old Borel set. -/
theorem old (hm : m ∈ ZFSet.omega) (hf : Borel Q X m F) (hG : IsGeneric Q G) :
    eval (tuples M.carrier X m) F G ∈ borel M.carrier X m := by
  rw [← (h.fixed _ hG).borel_eq h.mem hm]
  exact ((borel_iff h.mem hm).mp hf).2 _ hG

end Projection

end TopologyByExample.Forcing.CaptureTransport
