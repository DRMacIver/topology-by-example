/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Internal
public import TopologyByExample.Forcing.Cichon.Preparation.Layout

/-!
# Boolean orders with labels from the ground

The same Boolean step used by the iteration with memory can serve
as a named forcing over a transitive model. Its comparison table must
be coded in that model. Each individual Boolean value belonging to the
ground would be too weak.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

/-- A ground carrier and a distinguished weakest label. -/
structure GroundLabels (M : Set ZFSet.{u}) where
  /-- All labels, before evaluation. -/
  X : ZFSet.{u}
  /-- The weakest label. -/
  one : ZFSet.{u}
  /-- The labels are available together. -/
  mem : X ∈ M
  /-- The weakest label is available. -/
  one_mem : one ∈ X

namespace GroundLabels

variable {M : Set ZFSet.{u}} (L : GroundLabels M)

/-- Labels viewed as a type with its own default element. -/
def Label := ↥L.X

instance : Zero L.Label := ⟨⟨L.one, L.one_mem⟩⟩

/-- Read the set used to label a condition. -/
abbrev val (x : L.Label) : ZFSet.{u} := (show ↥L.X from x).val

theorem val_mem (x : L.Label) : L.val x ∈ L.X := (show ↥L.X from x).property

theorem val_zero : L.val 0 = L.one := rfl

end GroundLabels

/-- A Boolean order of labels, with a single ground code recording
when a condition of the first forcing forces a comparison. -/
structure BooleanStage {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (L : GroundLabels M) extends Preparation.Step L.Label P.completion where
  /-- A ground relation on conditions and ordered pairs of labels. -/
  table : ZFSet.{u}
  /-- The ground has the whole comparison table. -/
  table_mem : table ∈ M
  /-- Each column is exactly the regular open of the comparison. -/
  entry : ∀ {p}, p ∈ P.P → ∀ x y : L.Label,
    ZFSet.pair p (ZFSet.pair (L.val x) (L.val y)) ∈ table ↔ p ∈ P.openCode (rel x y).val

end TopologyByExample.Forcing
