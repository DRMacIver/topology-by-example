/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Flips
public import TopologyByExample.Forcing.Cardinals.AlephOne

/-!
# Additional actions on stage labels

The ordinary stages use a translation on a finite support product.
At other stages we may prescribe a different action on the labels
provided that sufficiently high changes still fix each individual label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

/-- A family of actions of the group of finite changes, indexed by their stages. -/
structure LocalAction (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) : Prop where
  mem : Y ∈ V
  func : ∀ β ∈ dom Y, ∀ g ∈ finSubsetsIn V (aleph1In V),
    ZFSet.IsFunc (aleph1In V) (aleph1In V) (apply (apply Y β) g)
  top : ∀ β ∈ dom Y, ∀ g ∈ finSubsetsIn V (aleph1In V), apply (apply (apply Y β) g) ∅ = ∅
  id : ∀ β ∈ dom Y, ∀ i ∈ aleph1In V, apply (apply (apply Y β) ∅) i = i
  mul : ∀ β ∈ dom Y, ∀ g ∈ finSubsetsIn V (aleph1In V),
    ∀ h ∈ finSubsetsIn V (aleph1In V), ∀ i ∈ aleph1In V,
      apply (apply (apply Y β) g) (apply (apply (apply Y β) h) i) =
        apply (apply (apply Y β) (add g h)) i

/-- A common bound on the heights needed to fix a label in a local action. -/
@[expose] def BoundedAt (V : Set ZFSet.{u}) [TransitiveModel V] (Y C b : ZFSet.{u}) : Prop :=
  ∀ β ∈ dom Y, ∀ i ∈ aleph1In V, apply b i ∈ aleph1In V ∧
    ∀ δ ∈ apply C β, apply b i ∈ δ → apply (apply (apply Y β) {δ}) i = i

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem outside_empty (β : ZFSet.{u}) : β ∉ dom ∅ :=
  dom_empty.symm ▸ ZFSet.notMem_empty β

theorem LocalAction.empty : LocalAction V ∅ :=
  ⟨empty_mem V, fun β h ↦ (outside_empty β h).elim, fun β h ↦ (outside_empty β h).elim,
    fun β h ↦ (outside_empty β h).elim, fun β h ↦ (outside_empty β h).elim⟩

theorem boundedAt_empty (C b : ZFSet.{u}) : BoundedAt V ∅ C b :=
  fun β h ↦ (outside_empty β h).elim

end TopologyByExample.Forcing.Orbit
