/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.GermTables

/-!
# Tables of germ labels at a successor stage

The local computation at a guide is expressed by a table on names in open
graph form. Different graph presentations of the same name are allowed.
Only graphs of actual element names need to appear in the table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

/-- The entry at a guide and an open graph code. -/
def LabelAt (Z k F y : ZFSet.{u}) := ZFSet.pair (ZFSet.pair k F) y ∈ Z

/-- A table represents germs at a guide, respecting equality and principal values. -/
structure LabelLaw {V : CTM.{u}} (Q : ForcingPoset V.carrier)
    (T T' U Z k : ZFSet.{u}) : Prop where
  /-- Every graph has an output variable. -/
  total : ∀ (a : Q.ElementName T) F, a.Realizes F → ∃ y ∈ T', LabelAt Z k F y
  /-- Equality of labels is exactly equality below a guide condition. -/
  eq : ∀ (a b : Q.ElementName T) F H, a.Realizes F → b.Realizes H →
    ∀ y ∈ T', LabelAt Z k F y → ∀ z ∈ T', LabelAt Z k H z →
      (y = z ↔ ∃ p ∈ U, ∀ x : Q.Generics, p ∈ x.val → a.eval x = b.eval x)
  /-- Constant names keep their value. -/
  fixed : ∀ (a : Q.ElementName T) F, a.Realizes F →
    ∀ y ∈ T', LabelAt Z k F y → ∀ t, (∀ x : Q.Generics, a.eval x = t) → y = t

end TopologyByExample.Forcing.CaptureIteration
