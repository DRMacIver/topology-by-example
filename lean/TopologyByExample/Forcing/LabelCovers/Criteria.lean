/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Basic

/-!
# Combinatorial criteria for preserving the label tests

Each term of a list has a condition attached. For the approximation tests we ask for an index
and a strengthening which leaves a matching term available below each further extension. For
finite covers all the relevant conditions must have a common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Matching terms of the list in the requested order remain available below a strengthening. -/
def Hit (P : ForcingPoset V) (S : ZFSet.{u} → ZFSet.{u} → Prop)
    (H n J f p : ZFSet.{u}) : Prop :=
  ∃ i ∈ J, ∃ r ∈ P.P, P.Le r (apply p i) ∧ ∃ ξ ∈ aleph1In V,
    ∀ t ∈ P.P, P.Le t r → ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ ξ) →
      ∃ j ∈ J, j ∈ ξ ∧ S i j ∧ Agree H n D (apply f i) (apply f j) ∧ P.Compat t (apply p j)

/-- A coverage witness whose conditions have a common extension. -/
def Joint (P : ForcingPoset V) (J f p : ZFSet.{u}) : Prop :=
  ∃ i ∈ J, ∃ F ∈ finSubsetsIn V (aleph1In V), F ⊆ J ∩ i ∧ Covers f F (apply f i) ∧
    ∃ r ∈ P.P, P.Le r (apply p i) ∧ ∀ j ∈ F, P.Le r (apply p j)

/-- The approximation criterion for one of the orders. -/
def Hits (P : ForcingPoset V) (B H : ZFSet.{u}) (S : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
    ∀ f ∈ V, ZFSet.IsFunc J (funsIn V n B) f →
    ∀ p ∈ V, ZFSet.IsFunc J P.P p → Hit P S H n J f p

/-- Sufficient conditions for lifting all label tests through a forcing step. -/
structure Keeps (P : ForcingPoset V) (B H : ZFSet.{u}) : Prop where
  /-- Preservation of approximation by earlier terms. -/
  left : Hits P B H (fun i j ↦ j ∈ i)
  /-- Preservation of approximation by later terms. -/
  right : Hits P B H (fun i j ↦ i ∈ j)
  /-- Preservation of the finite coverage test. -/
  cover : ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
    ∀ f ∈ V, ZFSet.IsFunc J B f → (∀ i ∈ J, apply f i ⊆ apply H i) →
    ∀ p ∈ V, ZFSet.IsFunc J P.P p → Joint P J f p

/-- An approximation witness with infinitely many matches for each sufficiently high test. -/
def Many (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u} → ZFSet.{u} → Prop)
    (H n J f : ZFSet.{u}) : Prop :=
  ∃ i ∈ J, ∃ ξ ∈ aleph1In V,
    ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ ξ) →
      ∀ F ∈ finSubsetsIn V (aleph1In V),
        ∃ j ∈ J, j ∈ ξ ∧ S i j ∧ j ∉ F ∧ Agree H n D (apply f i) (apply f j)

end TopologyByExample.Forcing.LabelCovers
