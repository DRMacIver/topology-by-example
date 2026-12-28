/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.Forcing.ProperIteration.Guarded
public import TopologyByExample.Forcing.TreePoset.Iterand
import TopologyByExample.Forcing.TreePoset.Generic

/-!
# The tree poset as an iterand

The poset of countable trees with promises destroys all Souslin trees and is totally proper. We
record these facts for the iterand of a countable support iteration. The iterand is defined with
the ordinal `ω₁` of the ground model. If a preceding extension has a larger `ω₁`, then the iterand
is a poset with one condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel TreePoset RowHitting

/-- The poset of countable trees with promises is totally proper. -/
theorem totallyProper_treePoset {V : Set ZFSet.{u}} [TransitiveModel V] :
    TotallyProper V (treePoset V) := by
  intro θ hθ hr h1 _ N hN hP _ T hT hTN
  obtain ⟨r, h0, hrN, hD, q, hq⟩ := exists_total_master ⟨hθ, hr, h1, hN⟩ hP hT hTN
  refine ⟨q, h0 ▸ hq 0, fun D hDN hs hd ↦ ?_⟩
  obtain ⟨n, hn⟩ := hD D hDN hs hd
  exact ⟨r n, hn, (hrN n).1, hq n⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The iterand is the tree poset, or a poset with one condition if `ω₁` is not preserved. -/
theorem supplies_treePoset :
    Supplies (iterSpec M hκ ho) fun N Q ↦ Q = orderPoset N.carrier (aleph1In M.carrier) :=
  (iterand M).supplies_spec hκ ho fun _ _ _ _ _ ↦ rfl

/-- The iterand is totally proper. -/
theorem totallyProper_orderPoset {V : Set ZFSet.{u}} [TransitiveModel V] (w : ZFSet.{u}) :
    TotallyProper V (orderPoset V w) := .guarded fun _ ↦ totallyProper_treePoset

/-- The iterand is row preserving, for every set of indices. -/
theorem _root_.TopologyByExample.Forcing.IndexedRows.rowPreserving_orderPoset
    {V : Set ZFSet.{u}} [TransitiveModel V] (w : ZFSet.{u}) :
    IndexedRows.RowPreserving V (orderPoset V w) :=
  IndexedRows.rowPreserving_of_totallyProper (totallyProper_orderPoset w)

/-- The iterand is row preserving. -/
theorem rowPreserving_orderPoset {V : Set ZFSet.{u}} [TransitiveModel V] (w : ZFSet.{u}) :
    RowPreserving V (orderPoset V w) :=
  .of_indexed (IndexedRows.rowPreserving_orderPoset w)

/-- The iterand satisfies the isomorphism condition. -/
theorem isPicIn_orderPoset {V : Set ZFSet.{u}} [TransitiveModel V] (w : ZFSet.{u}) :
    IsPicIn V (orderPoset V w) := .guarded fun _ ↦ isPicIn_treePoset

/-- The iterand is totally proper in every preceding extension. -/
theorem supplies_treePoset_totallyProper :
    Supplies (iterSpec M hκ ho) fun N Q ↦ TotallyProper N.carrier Q :=
  (supplies_treePoset hκ ho).mono fun _ _ h ↦ h ▸ totallyProper_orderPoset _

/-- The iterand satisfies the isomorphism condition in every preceding extension. -/
theorem supplies_treePoset_isPicIn :
    Supplies (iterSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (supplies_treePoset hκ ho).mono fun _ _ h ↦ h ▸ isPicIn_orderPoset _

/-- The iterand is row preserving in every preceding extension. -/
theorem supplies_treePoset_rowPreserving :
    Supplies (iterSpec M hκ ho) fun N Q ↦ RowPreserving N.carrier Q :=
  (supplies_treePoset hκ ho).mono fun _ _ h ↦ h ▸ rowPreserving_orderPoset _

/-- The iterand destroys the Souslin trees of each preceding extension with the same `ω₁`. -/
theorem supplies_treePoset_destroys : Supplies (iterSpec M hκ ho) fun N Q ↦
    aleph1In N.carrier = aleph1In M.carrier → DestroysSouslinTrees N Q :=
  (supplies_treePoset hκ ho).mono fun N _ h h1 ↦ by
    rw [h, ← h1, orderPoset_aleph1]
    exact destroysSouslinTrees N

end TopologyByExample.Forcing.ProperIteration
