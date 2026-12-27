/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.ProperIteration.Guarded
public import TopologyByExample.Forcing.RandomTrees.Iterand
public import TopologyByExample.Forcing.RandomTrees.Proper

/-!
# Properties of the iterand for all good ideals

The iterand is defined with the ordinal `ω₁` of the ground model. If a preceding extension has the
same `ω₁`, then the iterand is the poset for all good ideals of that extension, and otherwise it is
a poset with one condition. In both cases it is totally proper and satisfies the isomorphism
condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel ProperIteration RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The iterand is totally proper. -/
theorem totallyProper_idealOrderPoset (w : ZFSet.{u}) : TotallyProper V (idealOrderPoset V w) :=
  .guarded fun _ ↦ totallyProper_idealPoset

/-- The iterand satisfies the isomorphism condition. -/
theorem isPicIn_idealOrderPoset (w : ZFSet.{u}) : IsPicIn V (idealOrderPoset V w) :=
  .guarded fun _ ↦ isPicIn_idealPoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The iterand is the poset for all good ideals, or a poset with one condition if `ω₁` is not
preserved. -/
theorem supplies_idealOrderPoset :
    Supplies (idealSpec M hκ ho) fun N Q ↦
      Q = idealOrderPoset N.carrier (aleph1In M.carrier) :=
  (idealIterand M).supplies_spec hκ ho fun _ _ _ _ _ ↦ rfl

/-- **The iterand.** In each preceding extension with the same `ω₁` the iterand is the poset for all
good ideals of that extension. -/
theorem supplies_ideal : Supplies (idealSpec M hκ ho) fun N Q ↦
    aleph1In N.carrier = aleph1In M.carrier → Q = idealPoset N.carrier :=
  (supplies_idealOrderPoset hκ ho).mono fun _ _ h h1 ↦ by rw [h, ← h1, idealOrderPoset_aleph1]

/-- The iterand satisfies the isomorphism condition in every preceding extension. -/
theorem supplies_ideal_isPicIn :
    Supplies (idealSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (supplies_idealOrderPoset hκ ho).mono fun _ _ h ↦ h ▸ isPicIn_idealOrderPoset _

/-- The iterand is totally proper in every preceding extension. -/
theorem supplies_ideal_totallyProper :
    Supplies (idealSpec M hκ ho) fun N Q ↦ TotallyProper N.carrier Q :=
  (supplies_idealOrderPoset hκ ho).mono fun _ _ h ↦ h ▸ totallyProper_idealOrderPoset _

/-- The iterand is row preserving in every preceding extension. -/
theorem supplies_ideal_rowPreserving :
    Supplies (idealSpec M hκ ho) fun N Q ↦ RowPreserving N.carrier Q :=
  (supplies_ideal_totallyProper hκ ho).mono fun _ _ h ↦ h.rowPreserving

end TopologyByExample.Forcing.RandomTrees
